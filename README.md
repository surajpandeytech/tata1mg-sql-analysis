# Tata 1mg | Healthcare E-Commerce Data Analysis

A MySQL project focused on analysing healthcare e-commerce data to understand order trends, city-wise performance, express delivery efficiency, and regional sales growth.

![Project Dashboard](images/project-overview.png)

## Project Overview

This project explores a simulated healthcare e-commerce database using SQL. The analysis focuses on four business areas: order performance, city-wise order distribution, express delivery performance, and regional sales growth.

The objective was to work with relational data, write SQL queries, combine multiple tables, and extract meaningful business insights.

## Database Information

| Detail | Description |
|---|---|
| Database | `tata1mg_db` |
| Database Tool | MySQL Workbench |
| SQL Version | MySQL 8.0+ |
| Number of Tables | 9 |
| Data Coverage | January 2025 to October 2026 |

### Database Schema

The database contains nine interconnected tables covering customers, orders, products, laboratory bookings, and consultations.

![Database Schema](images/database-schema.png)

### Tables

| Table | Purpose |
|---|---|
| `customers` | Customer details |
| `cities` | City and regional information |
| `orders` | Order details and delivery information |
| `order_items` | Products included in each order |
| `products` | Product names and categories |
| `lab_tests` | Available laboratory tests |
| `lab_bookings` | Laboratory booking records |
| `phlebotomists` | Phlebotomist details |
| `consultations` | Online consultation records |

## Business Analysis

### 1. Order Performance Analysis

Analysed order activity for October 2026 to understand the overall order volume and revenue performance.

**Business questions:**
- How many orders were placed during October 2026?
- How many of those orders were delivered?
- What was the total value of delivered orders?
- What was the average order value?

**Key results:**

| Metric | Result |
|---|---:|
| Total Orders | 1,800 |
| Delivered Orders | 1,658 |
| Delivered Order Value | 1,897,452.05 |
| Average Revenue | 1,129.70 |

![Order Performance](images/01-order-performance.png)

### 2. City-wise Order Analysis

Analysed order distribution across cities to identify locations contributing the highest number of orders.

**Business questions:**
- Which cities have the highest order volume?
- How much does each city contribute to total orders?
- Which cities are the major contributors?

**Top 5 Cities:**

| City | Total Orders | Contribution |
|---|---:|---:|
| Delhi | 5,022 | 16.74% |
| Bengaluru | 4,501 | 15.00% |
| Mumbai | 3,929 | 13.10% |
| Hyderabad | 2,451 | 8.17% |
| Pune | 2,105 | 7.02% |

![City-wise Analysis](images/02-city-wise-orders.png)

### 3. Express Delivery Analysis

Evaluated express delivery performance across cities by calculating the time taken between order placement and delivery.

Orders taking more than 60 minutes were considered late for this analysis.

**Business questions:**
- How many express orders were processed in each city?
- What percentage of express orders took more than 60 minutes?
- Which cities had a higher percentage of late express orders?

![Express Delivery Analysis](images/03-express-delivery.png)

### 4. Regional Sales Growth Analysis

Compared sales of Fever & Cold category products across regions for September and October in 2025 and 2026.

The analysis calculates regional sales and year-over-year growth to understand how sales changed between the two periods.

**Business questions:**
- Which regions generated the highest sales?
- How did regional sales change between 2025 and 2026?
- Which region recorded the highest year-over-year growth?

**Regional Sales Comparison:**

| Region | Sales 2025 | Sales 2026 | YoY Growth |
|---|---:|---:|---:|
| North | 37,465.87 | 75,648.30 | 101.91% |
| Central | 2,714.60 | 4,320.14 | 59.14% |
| West | 26,291.37 | 38,136.77 | 45.05% |
| South | 31,219.69 | 40,417.21 | 29.46% |
| East | 5,428.97 | 6,739.50 | 24.14% |

![Regional Sales Analysis](images/04-yoy-sales.png)

## SQL Skills Demonstrated

- Data retrieval and filtering
- Aggregate functions
- GROUP BY and ORDER BY
- INNER JOIN and USING
- Subqueries
- Common Table Expressions (CTEs)
- Date and time calculations
- TIMESTAMPDIFF
- Percentage calculations
- Year-over-year growth analysis

## Running the Project

1. Download or clone this repository.
2. Open MySQL Workbench.
3. Execute `tata1mg_db.sql` to create and populate the database.
4. Open `analysis.sql`.
5. Select the `tata1mg_db` database.
6. Execute the queries to explore the analysis.

## Dataset

The project uses a simulated healthcare e-commerce dataset covering 1 January 2025 to 31 October 2026.

The regional sales comparison uses order dates from September and October 2025 and the corresponding period in 2026.

**Dataset Source:** @analyticswithayushi

## Author

**Suraj Pandey**

[GitHub](https://github.com/surajpandeytech)
[Linkedin](https://www.linkedin.com/in/surajpandeytech)
