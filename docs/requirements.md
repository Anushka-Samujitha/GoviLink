# GoviLink

## Smart Agricultural Planning, Harvest Management
## and Food Waste Reduction System

### Project Information

- Project Name: GoviLink
- Version: 1.0
- Developer: Anushka Samujitha
- Project Type: Full-Stack Web Application
- Target Country: Sri Lanka
- Development Status: In Development

## 1. Introduction

GoviLink is a web-based agricultural management system
designed to support Sri Lankan farmers throughout the
agricultural process, from cultivation planning to
harvest distribution and surplus management.

The system connects farmers directly with buyers,
food processing factories and transport providers.

It aims to improve farmers' income, reduce food waste,
increase market price transparency and support better
agricultural decision-making.

## 2. Problem Statement

Sri Lankan farmers face several challenges when
planning, harvesting and selling agricultural products.

The main problems addressed by this project are:

- Lack of reliable market information.
- Limited direct access to buyers.
- High dependency on intermediaries.
- Unfair selling prices.
- Overproduction of agricultural products.
- Lack of proper cultivation planning.
- High transportation costs.
- Post-harvest food waste.
- Difficulty finding buyers for surplus harvests.
- Limited connections with food processing factories.

These challenges can reduce farmers' income and
increase the final prices paid by consumers.

## 3. Project Objectives

### 3.1 Main Objective

To develop a smart agricultural management system
that supports farmers from cultivation planning to
final harvest utilization while reducing food waste,
improving farmers' income and ensuring transparent
market prices.

### 3.2 Specific Objectives

- To help farmers select suitable crops for cultivation.
- To support cultivation quantity and planting date decisions.
- To identify agricultural supply and demand gaps.
- To connect farmers directly with buyers.
- To reduce unnecessary intermediary costs.
- To enable advance harvest reservations.
- To provide transparent market price comparisons.
- To calculate recommended selling prices.
- To connect farmers with transport providers.
- To reduce post-harvest food waste.
- To connect surplus harvests with food processing factories.
- To support data-driven agricultural decision-making.

## 4. Project Scope

### 4.1 In Scope

The first version of GoviLink will include
six main modules.

#### Module 01 - User and Farmer Management

- User registration and authentication
- Role-based access control
- Farmer profile management
- User profile management

#### Module 02 - Smart Cultivation and Harvest Management

- Rule-based crop recommendation
- Supply and demand analysis
- Cultivation quantity estimation
- Cultivation calendar
- Harvest registration
- Expected harvest tracking
- Production cost management
- Harvest status management

#### Module 03 - Direct Marketplace

- Product listings
- Product search and filtering
- Direct farmer-to-buyer ordering
- Order management
- Stock management
- Transport provider matching

#### Module 04 - Pre-Order Management

- Upcoming harvest listings
- Advance harvest reservations
- Pre-order confirmation
- Pre-order cancellation
- Available quantity tracking

#### Module 05 - Market Price Comparison

- Market price management
- Market price comparison
- Recommended selling price calculation
- Transportation cost comparison
- Net return estimation

#### Module 06 - Food Waste Reduction and Factory Matching

- Unsold harvest identification
- Urgent sale notifications
- Discount recommendations
- Surplus harvest management
- Food processing factory matching
- Donation and compost records
- Food waste reports

### 4.2 Out of Scope

The following features are planned for future versions.

- AI-based crop recommendations
- Machine learning demand prediction
- AI-based price forecasting
- IoT-based storage monitoring
- Real-time GPS delivery tracking
- Online payment gateway integration
- Native mobile applications
- Automated crop quality detection
- Voice-based interaction

### 4.3 Project Limitations

- The initial version will use rule-based algorithms.
- Market prices will be entered manually by administrators.
- Demand analysis will depend on available system data.
- Sample data will be used for initial testing.
- Recommendations will not guarantee future market prices.
- The initial system will be developed as a web application.

## 5. System Actors

### 5.1 Farmer

- Register and manage a farmer profile.
- View crop recommendations.
- Plan cultivation activities.
- Manage harvest information.
- Publish agricultural products.
- Manage orders and pre-orders.
- Compare market prices.
- Find transport providers.
- Manage surplus harvests.

### 5.2 Buyer

- Register and manage a buyer profile.
- Browse available agricultural products.
- Search and filter products.
- Submit product requirements.
- Place orders and pre-orders.
- View order history.
- Track order status.

### 5.3 Factory Owner

- Register and manage a factory profile.
- Publish raw material requirements.
- Specify required quantities and quality.
- View matching surplus harvests.
- Purchase suitable agricultural products.
- Manage factory purchase orders.

### 5.4 Transport Provider

- Register and manage a transport profile.
- Add vehicle information.
- Specify vehicle capacity.
- Update transportation charges.
- Manage service availability.
- Respond to transportation requests.

### 5.5 Administrator

- Manage user accounts.
- Manage crop categories.
- Maintain crop recommendation data.
- Update market prices.
- Monitor product listings.
- Monitor orders and pre-orders.
- Monitor food waste records.
- View system statistics and reports.

## 6. Functional Requirements

### 6.1 User and Farmer Management

| ID | Requirement |
|---|---|
| FR-001 | The system shall allow users to register. |
| FR-002 | The system shall allow users to log in and log out. |
| FR-003 | The system shall provide role-based access. |
| FR-004 | Users shall be able to update their profiles. |
| FR-005 | Farmers shall be able to manage farm details. |
| FR-006 | Administrators shall be able to manage user accounts. |

### 6.2 Smart Cultivation and Harvest Management

| ID | Requirement |
|---|---|
| FR-007 | Farmers shall be able to enter land and soil details. |
| FR-008 | The system shall recommend suitable crops using predefined rules. |
| FR-009 | The system shall calculate supply and demand gaps. |
| FR-010 | The system shall estimate suitable cultivation quantities. |
| FR-011 | The system shall provide a cultivation calendar. |
| FR-012 | Farmers shall be able to register new cultivations. |
| FR-013 | Farmers shall be able to update cultivation details. |
| FR-014 | Farmers shall be able to record expected harvest quantities. |
| FR-015 | Farmers shall be able to record actual harvest quantities. |
| FR-016 | Farmers shall be able to manage production costs. |
| FR-017 | The system shall track harvest status. |

### 6.3 Direct Marketplace and Transportation

| ID | Requirement |
|---|---|
| FR-018 | Farmers shall be able to publish harvest listings. |
| FR-019 | Farmers shall be able to update their listings. |
| FR-020 | Buyers shall be able to browse available products. |
| FR-021 | Buyers shall be able to search and filter products. |
| FR-022 | Buyers shall be able to place orders. |
| FR-023 | Farmers shall be able to accept or reject orders. |
| FR-024 | The system shall update available stock. |
| FR-025 | Users shall be able to view their order history. |
| FR-026 | Buyers shall be able to publish product requirements. |
| FR-027 | Transport providers shall be able to register vehicles. |
| FR-028 | Transport providers shall be able to update charges and availability. |
| FR-029 | The system shall match suitable transport providers. |
| FR-030 | Farmers shall be able to request transportation. |
| FR-031 | Transport providers shall be able to accept or reject requests. |

### 6.4 Pre-Order Management

| ID | Requirement |
|---|---|
| FR-032 | Farmers shall be able to publish upcoming harvests. |
| FR-033 | Buyers shall be able to reserve upcoming harvests. |
| FR-034 | Farmers shall be able to confirm or reject pre-orders. |
| FR-035 | Buyers shall be able to cancel eligible pre-orders. |
| FR-036 | The system shall calculate remaining pre-order quantities. |
| FR-037 | The system shall prevent excessive reservations. |
| FR-038 | The system shall notify buyers of harvest quantity changes. |

### 6.5 Market Price Comparison

| ID | Requirement |
|---|---|
| FR-039 | Administrators shall be able to update market prices. |
| FR-040 | The system shall display market prices with dates and sources. |
| FR-041 | Farmers shall be able to compare market prices. |
| FR-042 | The system shall calculate recommended selling prices. |
| FR-043 | The system shall calculate transportation costs. |
| FR-044 | The system shall estimate net returns. |
| FR-045 | The system shall recommend markets based on estimated net returns. |

### 6.6 Food Waste Reduction and Factory Matching

| ID | Requirement |
|---|---|
| FR-046 | The system shall identify unsold harvests. |
| FR-047 | The system shall generate urgent sale notifications. |
| FR-048 | The system shall recommend discounts for surplus harvests. |
| FR-049 | Factory owners shall be able to publish raw material requirements. |
| FR-050 | The system shall match surplus harvests with suitable factories. |
| FR-051 | Farmers shall be able to view matching factories. |
| FR-052 | Factory owners shall be able to place purchase orders. |
| FR-053 | Farmers shall be able to record donated harvest quantities. |
| FR-054 | Farmers shall be able to record composted harvest quantities. |
| FR-055 | Farmers shall be able to record wasted harvest quantities. |
| FR-056 | The system shall calculate food waste percentages. |
| FR-057 | The system shall generate waste reduction reports. |
| FR-058 | Administrators shall be able to view system statistics. |

## 7. Non-Functional Requirements

### 7.1 Performance

| ID | Requirement |
|---|---|
| NFR-001 | Main pages should load within three seconds under normal test conditions. |
| NFR-002 | Product search results should appear within three seconds under normal test conditions. |
| NFR-003 | The system should support at least 50 concurrent users during load testing. |

### 7.2 Security

| ID | Requirement |
|---|---|
| NFR-004 | User passwords shall be securely hashed. |
| NFR-005 | The system shall enforce role-based authorization. |
| NFR-006 | The system shall validate all user inputs on the server. |
| NFR-007 | Users shall only access their own private records unless authorized. |
| NFR-008 | Database credentials shall not be stored in the public repository. |

### 7.3 Usability

| ID | Requirement |
|---|---|
| NFR-009 | The system shall provide simple and consistent navigation. |
| NFR-010 | The interface shall support desktop and mobile screen sizes. |
| NFR-011 | The system shall display understandable error messages. |
| NFR-012 | The system shall support Sinhala, Tamil and English text input. |

### 7.4 Reliability

| ID | Requirement |
|---|---|
| NFR-013 | Failed transactions shall not leave incomplete database records. |
| NFR-014 | Concurrent orders shall not cause negative stock quantities. |
| NFR-015 | The system shall handle unexpected errors gracefully. |

### 7.5 Maintainability

| ID | Requirement |
|---|---|
| NFR-016 | The backend shall follow a layered architecture. |
| NFR-017 | The source code shall follow consistent naming conventions. |
| NFR-018 | The project shall include setup and API documentation. |
| NFR-019 | Git shall be used for version control. |

### 7.6 Compatibility and Scalability

| ID | Requirement |
|---|---|
| NFR-020 | The system shall support Chrome, Edge and Firefox. |
| NFR-021 | The database shall use UTF-8 Unicode character encoding. |
| NFR-022 | The architecture shall allow future AI and IoT integration. |

## 8. Business Rules

### 8.1 User Management Rules

| ID | Business Rule |
|---|---|
| BR-001 | Each registered user must have a unique email address. |
| BR-002 | Each user must have an assigned role. |
| BR-003 | Only authorized administrators can assign administrator privileges. |
| BR-004 | Users must log in before performing protected operations. |

### 8.2 Cultivation and Harvest Rules

| ID | Business Rule |
|---|---|
| BR-005 | Cultivation land size must be greater than zero. |
| BR-006 | The expected harvest date must be after the planting date. |
| BR-007 | Harvest quantities cannot be negative. |
| BR-008 | Production costs cannot be negative. |
| BR-009 | Farmers can manage only their own cultivation and harvest records. |
| BR-010 | Crop recommendations must consider available cultivation and demand data. |

### 8.3 Marketplace and Order Rules

| ID | Business Rule |
|---|---|
| BR-011 | Product selling prices must be greater than zero. |
| BR-012 | Order quantities must be greater than zero. |
| BR-013 | Order quantities must not exceed available stock. |
| BR-014 | Stock must be reserved when an order is confirmed. |
| BR-015 | Cancelled reservations must restore available stock. |
| BR-016 | Completed orders cannot be cancelled. |

### 8.4 Pre-Order Rules

| ID | Business Rule |
|---|---|
| BR-017 | Pre-orders must be associated with an upcoming harvest. |
| BR-018 | New confirmed reservations must not exceed the remaining expected harvest quantity. |
| BR-019 | Farmers must confirm or reject pre-order requests. |
| BR-020 | Buyers must be notified when a harvest shortage affects their reservations. |

### 8.5 Market Price Rules

| ID | Business Rule |
|---|---|
| BR-021 | Market prices must include a market name, date and source. |
| BR-022 | Only administrators can manage reference market prices. |
| BR-023 | Recommended prices must consider relevant production and distribution costs. |
| BR-024 | Farmers must have control over their final selling prices. |

### 8.6 Transportation Rules

| ID | Business Rule |
|---|---|
| BR-025 | Vehicle capacity must be greater than zero. |
| BR-026 | Assigned harvest quantities must not exceed vehicle capacity. |
| BR-027 | Only available vehicles can accept new transportation requests. |

### 8.7 Food Waste Reduction Rules

| ID | Business Rule |
|---|---|
| BR-028 | Surplus quantities must exclude sold and reserved stock. |
| BR-029 | Factory matching must consider crop type, quantity, location and quality. |
| BR-030 | Farmers must approve recommended discounts before publication. |
| BR-031 | Unsafe food must not be sold or donated for human consumption. |
| BR-032 | Waste quantities must not exceed remaining harvest quantities. |
| BR-033 | Each harvest quantity must be counted only once in final distribution reports. |
| BR-034 | Urgent sale alerts must use crop-specific time thresholds. |

## 9. Business Calculations and Algorithms

### 9.1 Demand Gap Calculation

Demand Gap = Expected Demand - Expected Supply

- Positive value indicates a supply shortage.
- Negative value indicates oversupply.
- Zero indicates balanced demand and supply.

Demand and supply must be compared for the same
crop, region, measurement unit and time period.

### 9.2 Recommended Selling Price

Recommended Selling Price per kg =
Total Cost per kg + Expected Profit per kg

Relevant costs include:

- Cultivation costs
- Labour costs
- Packaging costs
- Transportation costs
- Other distribution expenses

Each expense must be counted only once.

### 9.3 Available Pre-Order Quantity

Available Pre-Order Quantity =
Maximum of zero or the difference between expected
harvest quantity and confirmed reservations.

### 9.4 Food Waste Percentage

Waste Percentage =
(Wasted Quantity / Total Harvest Quantity) × 100

The calculation requires a total harvest quantity
greater than zero.

### 9.5 Transportation Cost

Transportation Cost =
Distance in km × Rate per km

Additional charges must be included when applicable.

### 9.6 Net Return Calculation

Estimated Net Return =
Total Sales Revenue - Distribution Costs

### 9.7 Estimated Profit Calculation

Estimated Profit =
Total Sales Revenue - Total Production and
Distribution Costs

### 9.8 Factory Matching Algorithm

The system shall identify suitable factories using:

- Required crop type
- Available harvest quantity
- Required quantity
- Accepted quality
- Factory location
- Offered purchase price
- Required delivery date

Only eligible and food-safe harvests shall be
considered for food processing.

### 9.9 Crop Recommendation Algorithm

The initial recommendation system shall use
predefined agricultural rules based on:

- District
- Soil type
- Land size
- Water availability
- Cultivation season
- Expected market demand
- Expected market supply

Recommendations shall be presented as decision
support rather than guaranteed agricultural outcomes.

## 10. Technology Stack

| Technology | Purpose |
|---|---|
| HTML5 | Web page structure |
| CSS3 | User interface styling |
| JavaScript | Frontend functionality |
| Bootstrap 5 | Responsive web design |
| Chart.js | Data visualization |
| Java | Backend development |
| Spring Boot | Backend framework |
| Spring Security | Authentication and authorization |
| Spring Data JPA | Database operations |
| MySQL | Relational database |
| REST API | Frontend and backend communication |
| Maven | Dependency management |
| Git | Version control |
| GitHub | Source code hosting |
| Postman | API testing |
| Draw.io | System diagrams |
| VS Code | Frontend development |
| MySQL Workbench | Database management |

## 11. Future Enhancements

### 11.1 Artificial Intelligence

- AI-based crop recommendations
- Agricultural demand forecasting
- Market price prediction
- Harvest quality assessment assistance
- Food waste risk prediction

### 11.2 Internet of Things

- Smart agricultural storage monitoring
- Temperature and humidity monitoring
- Automated harvest weight measurement
- Environmental condition monitoring

### 11.3 Additional Features

- Android and iOS applications
- Real-time delivery tracking
- Online payment integration
- Sinhala and Tamil voice assistance
- SMS notifications
- Weather service integration
- Shared transportation management
- Cold storage booking
- Multilingual user interfaces

