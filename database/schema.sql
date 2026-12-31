-- GoviLink | MySQL 8.0.16+ | Diagram 08
-- Run the entire file. Existing tables and rows are left in place.
-- IF NOT EXISTS does not update old definitions. Use migrations for later changes.
-- Use kilograms, acres and LKR. Keep application timestamps in UTC.
CREATE DATABASE IF NOT EXISTS govilink_db
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE govilink_db;
SET NAMES utf8mb4;

-- 01. One account per email. Only the backend may grant the ADMIN role.
CREATE TABLE IF NOT EXISTS users (
  user_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(150) NOT NULL,
  email VARCHAR(254) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  `role` VARCHAR(24) NOT NULL,
  phone VARCHAR(24),
  district VARCHAR(80) NOT NULL,
  account_status VARCHAR(16) NOT NULL DEFAULT 'ACTIVE',
  CHECK (`role` IN ('FARMER','BUYER','FACTORY_OWNER','TRANSPORT_PROVIDER','ADMIN')),
  CHECK (account_status IN ('ACTIVE','SUSPENDED','CLOSED')),
  CHECK (CHAR_LENGTH(TRIM(full_name)) > 0)
) ENGINE=InnoDB;

-- 02. A farmer may manage several farms.
CREATE TABLE IF NOT EXISTS farms (
  farm_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  farmer_id BIGINT NOT NULL,
  farm_name VARCHAR(150) NOT NULL,
  district VARCHAR(80) NOT NULL,
  area_acres DECIMAL(10,3) NOT NULL,
  soil_type VARCHAR(80) NOT NULL,
  water_level VARCHAR(40) NOT NULL,
  FOREIGN KEY (farmer_id) REFERENCES users(user_id),
  CHECK (area_acres > 0)
) ENGINE=InnoDB;

-- 03. Alert thresholds are specific to each crop.
CREATE TABLE IF NOT EXISTS crops (
  crop_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  crop_name VARCHAR(120) NOT NULL UNIQUE,
  urgent_days INT NOT NULL,
  warning_days INT NOT NULL,
  CHECK (urgent_days >= 0 AND warning_days >= urgent_days)
) ENGINE=InnoDB;

-- 04. Use reviewed local data for recommendations.
CREATE TABLE IF NOT EXISTS crop_rules (
  rule_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  crop_id BIGINT NOT NULL,
  district VARCHAR(80) NOT NULL,
  soil_type VARCHAR(80) NOT NULL,
  water_level VARCHAR(40) NOT NULL,
  planting_month INT NOT NULL,
  days_to_harvest INT NOT NULL,
  yield_kg_per_acre DECIMAL(12,3) NOT NULL,
  FOREIGN KEY (crop_id) REFERENCES crops(crop_id),
  UNIQUE (crop_id,district,soil_type,water_level,planting_month),
  CHECK (planting_month BETWEEN 1 AND 12),
  CHECK (days_to_harvest > 0 AND yield_kg_per_acre > 0)
) ENGINE=InnoDB;

-- 05. The backend checks planted area against the farm's available area.
CREATE TABLE IF NOT EXISTS cultivations (
  cultivation_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  farm_id BIGINT NOT NULL,
  crop_id BIGINT NOT NULL,
  planted_area_acres DECIMAL(10,3) NOT NULL,
  planting_date DATE NOT NULL,
  status VARCHAR(16) NOT NULL DEFAULT 'PLANNED',
  FOREIGN KEY (farm_id) REFERENCES farms(farm_id),
  FOREIGN KEY (crop_id) REFERENCES crops(crop_id),
  CHECK (planted_area_acres > 0),
  CHECK (status IN ('PLANNED','GROWING','READY','COMPLETED','CANCELLED'))
) ENGINE=InnoDB;

-- 06. One cultivation may produce multiple batches. NULL means not yet harvested.
-- Compare expected_date with the parent planting_date in the backend.
CREATE TABLE IF NOT EXISTS harvests (
  harvest_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  cultivation_id BIGINT NOT NULL,
  expected_date DATE NOT NULL,
  expected_kg DECIMAL(12,3) NOT NULL,
  harvested_date DATE,
  actual_kg DECIMAL(12,3),
  grade VARCHAR(40),
  use_by_date DATE,
  food_safety_status VARCHAR(16) NOT NULL DEFAULT 'UNVERIFIED',
  FOREIGN KEY (cultivation_id) REFERENCES cultivations(cultivation_id),
  CHECK (expected_kg >= 0 AND (actual_kg IS NULL OR actual_kg >= 0)),
  CHECK ((actual_kg IS NULL AND harvested_date IS NULL) OR
         (actual_kg IS NOT NULL AND harvested_date IS NOT NULL)),
  CHECK (use_by_date IS NULL OR harvested_date IS NULL OR use_by_date >= harvested_date),
  CHECK (food_safety_status IN ('UNVERIFIED','SAFE','UNSAFE'))
) ENGINE=InnoDB;

-- 07. Record costs once. Do not count distribution costs as production costs.
CREATE TABLE IF NOT EXISTS production_costs (
  cost_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  cultivation_id BIGINT NOT NULL,
  category VARCHAR(80) NOT NULL,
  amount_lkr DECIMAL(15,2) NOT NULL,
  incurred_on DATE NOT NULL,
  FOREIGN KEY (cultivation_id) REFERENCES cultivations(cultivation_id),
  CHECK (amount_lkr >= 0)
) ENGINE=InnoDB;

-- 08. At most one listing per harvest. Apply only farmer-approved discounts.
CREATE TABLE IF NOT EXISTS listings (
  listing_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  harvest_id BIGINT NOT NULL UNIQUE,
  price_per_kg DECIMAL(12,2) NOT NULL,
  discount_percent DECIMAL(5,2) NOT NULL DEFAULT 0,
  discount_approved_at DATETIME,
  status VARCHAR(16) NOT NULL DEFAULT 'DRAFT',
  FOREIGN KEY (harvest_id) REFERENCES harvests(harvest_id),
  CHECK (price_per_kg > 0),
  CHECK (discount_percent >= 0 AND discount_percent < 100),
  CHECK (discount_percent = 0 OR discount_approved_at IS NOT NULL),
  CHECK (status IN ('DRAFT','UPCOMING','AVAILABLE','PAUSED','CLOSED'))
) ENGINE=InnoDB;

-- 09. Both buyers and factories publish requirements here.
CREATE TABLE IF NOT EXISTS demands (
  demand_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  requester_id BIGINT NOT NULL,
  crop_id BIGINT NOT NULL,
  quantity_kg DECIMAL(12,3) NOT NULL,
  required_date DATE NOT NULL,
  district VARCHAR(80) NOT NULL,
  accepted_grade VARCHAR(40),
  offer_per_kg DECIMAL(12,2),
  status VARCHAR(16) NOT NULL DEFAULT 'OPEN',
  FOREIGN KEY (requester_id) REFERENCES users(user_id),
  FOREIGN KEY (crop_id) REFERENCES crops(crop_id),
  CHECK (quantity_kg > 0),
  CHECK (offer_per_kg IS NULL OR offer_per_kg > 0),
  CHECK (status IN ('OPEN','FULFILLED','CANCELLED','EXPIRED')),
  INDEX ix_demand_match (crop_id,district,status,required_date)
) ENGINE=InnoDB;

-- 10. Preserve the original order ID and type through fulfilment.
CREATE TABLE IF NOT EXISTS orders (
  order_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  buyer_id BIGINT NOT NULL,
  order_type VARCHAR(16) NOT NULL,
  status VARCHAR(16) NOT NULL DEFAULT 'PENDING',
  placed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  confirmed_at DATETIME,
  FOREIGN KEY (buyer_id) REFERENCES users(user_id),
  CHECK (order_type IN ('DIRECT','PRE_ORDER')),
  CHECK (status IN ('PENDING','CONFIRMED','REJECTED','CANCELLED','COMPLETED')),
  CHECK (status NOT IN ('CONFIRMED','COMPLETED') OR confirmed_at IS NOT NULL),
  CHECK (confirmed_at IS NULL OR confirmed_at >= placed_at)
) ENGINE=InnoDB;

-- 11. Save the agreed unit price even if the listing changes later.
-- Insert at least one item per order in the same transaction, all from one farmer.
-- Lock the harvest rows before confirming. CONFIRMED reserves, COMPLETED sells.
CREATE TABLE IF NOT EXISTS order_items (
  item_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  order_id BIGINT NOT NULL,
  listing_id BIGINT NOT NULL,
  quantity_kg DECIMAL(12,3) NOT NULL,
  unit_price_lkr DECIMAL(12,2) NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (listing_id) REFERENCES listings(listing_id),
  UNIQUE (order_id,listing_id),
  CHECK (quantity_kg > 0 AND unit_price_lkr > 0)
) ENGINE=InnoDB;

-- 12. Reference markets
CREATE TABLE IF NOT EXISTS markets (
  market_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  market_name VARCHAR(150) NOT NULL,
  district VARCHAR(80) NOT NULL,
  UNIQUE (market_name,district)
) ENGINE=InnoDB;

-- 13. Keep price history by source, crop, grade, date and market.
CREATE TABLE IF NOT EXISTS market_prices (
  price_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  crop_id BIGINT NOT NULL,
  market_id BIGINT NOT NULL,
  price_date DATE NOT NULL,
  grade VARCHAR(40) NOT NULL,
  price_per_kg DECIMAL(12,2) NOT NULL,
  source VARCHAR(255) NOT NULL,
  FOREIGN KEY (crop_id) REFERENCES crops(crop_id),
  FOREIGN KEY (market_id) REFERENCES markets(market_id),
  UNIQUE (crop_id,market_id,price_date,grade,source),
  CHECK (price_per_kg > 0 AND CHAR_LENGTH(TRIM(source)) > 0)
) ENGINE=InnoDB;

-- 14. Transport providers may own multiple vehicles.
CREATE TABLE IF NOT EXISTS vehicles (
  vehicle_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  provider_id BIGINT NOT NULL,
  district VARCHAR(80) NOT NULL,
  capacity_kg DECIMAL(12,3) NOT NULL,
  rate_per_km DECIMAL(12,2) NOT NULL,
  availability VARCHAR(16) NOT NULL DEFAULT 'AVAILABLE',
  FOREIGN KEY (provider_id) REFERENCES users(user_id),
  CHECK (availability IN ('AVAILABLE','BUSY','UNAVAILABLE')),
  CHECK (capacity_kg > 0 AND rate_per_km >= 0)
) ENGINE=InnoDB;

-- 15. Each request is for one vehicle and one whole order.
CREATE TABLE IF NOT EXISTS transport_requests (
  request_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  order_id BIGINT NOT NULL,
  vehicle_id BIGINT NOT NULL,
  pickup_date DATE NOT NULL,
  destination VARCHAR(255) NOT NULL,
  distance_km DECIMAL(10,2) NOT NULL,
  quoted_cost_lkr DECIMAL(15,2) NOT NULL,
  status VARCHAR(16) NOT NULL DEFAULT 'PENDING',
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id),
  CHECK (distance_km > 0 AND quoted_cost_lkr >= 0),
  CHECK (status IN ('PENDING','ACCEPTED','REJECTED','CANCELLED','DELIVERED'))
) ENGINE=InnoDB;

-- 16. Sales belong in orders only. Check the available balance in a transaction.
-- Do not fulfil food orders or donations without verified eligibility.
CREATE TABLE IF NOT EXISTS harvest_outcomes (
  outcome_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  harvest_id BIGINT NOT NULL,
  outcome_type VARCHAR(16) NOT NULL,
  quantity_kg DECIMAL(12,3) NOT NULL,
  recorded_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (harvest_id) REFERENCES harvests(harvest_id),
  CHECK (outcome_type IN ('DONATION','COMPOST','WASTE')),
  CHECK (quantity_kg > 0)
) ENGINE=InnoDB;

-- 17. Read time stays NULL until the recipient reads the notification.
CREATE TABLE IF NOT EXISTS notifications (
  notification_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  recipient_id BIGINT NOT NULL,
  event_type VARCHAR(80) NOT NULL,
  message VARCHAR(1000) NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  read_at DATETIME,
  FOREIGN KEY (recipient_id) REFERENCES users(user_id),
  CHECK (read_at IS NULL OR read_at >= created_at),
  INDEX ix_inbox (recipient_id,read_at,created_at)
) ENGINE=InnoDB;

-- Expected on a fresh database: govilink_db | 17 | 19
SELECT DATABASE() AS active_database,
  (SELECT COUNT(*) FROM information_schema.tables
   WHERE table_schema = DATABASE() AND table_type = 'BASE TABLE') AS table_count,
  (SELECT COUNT(*) FROM information_schema.table_constraints
   WHERE constraint_schema = DATABASE() AND constraint_type = 'FOREIGN KEY') AS foreign_key_count;
