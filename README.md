# Tata 1mg --- Healthcare E-Commerce Data Analysis Using MySQL

A SQL portfolio project exploring simulated healthcare e-commerce data
through order performance, city-wise order distribution, express
delivery performance, and regional year-over-year sales analysis.

> **Dataset notice:** This project uses simulated data for educational
> purposes. It is not affiliated with, endorsed by, or representative of
> the actual Tata 1mg business. The source database file identifies the
> dataset as simulated and credits its original teaching source,
> `@analyticswithayushi`.

------------------------------------------------------------------------

## Project Overview

This project uses MySQL 8.0+ to explore a healthcare e-commerce database
and answer practical business questions. The analysis focuses on four
areas:

1.  **Order Performance Analysis** --- order volume, delivered orders,
    delivered order value, and average order value for October 2026.
2.  **City-wise Order Analysis** --- order volume and each city's
    percentage contribution to total orders.
3.  **Express Delivery Performance Analysis** --- express delivery
    duration and the percentage of express orders taking more than 60
    minutes, grouped by city.
4.  **Year-over-Year Sales Analysis** --- regional sales comparison for
    the Fever & Cold product category across September--October 2025 and
    September--October 2026.

The repository includes the database setup script, the analysis queries,
an ER/database diagram, and screenshots of the SQL work and query
outputs.

## Project Preview

Add your project overview screenshot here after uploading it to the
`images/` folder.

![Project overview](images/project-overview.png)

## Repository Contents

  -----------------------------------------------------------------------
  File or folder                      Description
  ----------------------------------- -----------------------------------
  `tata1mg_db.sql`                    Database creation script, table
                                      definitions, constraints,
                                      relationships, and simulated data
                                      inserts.

  `analysis.sql`                      The four SQL analysis sections,
                                      with business questions and
                                      explanatory comments.

  `images/`                           Project screenshots, query-result
                                      screenshots, database diagram, and
                                      setup evidence.

  `README.md`                         Project documentation and
                                      instructions.
  -----------------------------------------------------------------------

## Database Information

  Item                Details
  ------------------- ------------------------------------
  Database name       `tata1mg_db`
  SQL platform        MySQL 8.0+
  Character set       `utf8mb4`
  Storage engine      InnoDB
  Dataset type        Simulated
  Dataset period      01 January 2025 -- 31 October 2026
  Analysis language   SQL

### Database Tables

The database contains nine related tables.

  -----------------------------------------------------------------------
  Table                   Purpose                 Important relationships
  ----------------------- ----------------------- -----------------------
  `cities`                City, state, region,    Parent of `customers`
                          and express-service     and `phlebotomists`.
                          availability.           

  `customers`             Customer details, age   References `cities`;
                          group, city, signup     parent of `orders`,
                          date, and acquisition   `lab_bookings`, and
                          channel.                `consultations`.

  `products`              Product name, category, Parent of `order_items`
                          brand type,             through the purchased
                          composition, MRP,       product and optional
                          selling price, and      substituted-from
                          prescription            product.
                          requirement.            

  `orders`                Order date, customer,   References `customers`;
                          delivery type, delivery parent of
                          timestamp, status,      `order_items`.
                          payment mode, and order 
                          value.                  

  `order_items`           Products included in    References `orders` and
                          orders, quantity, unit  `products`.
                          price, item status, and 
                          substitution            
                          information.            

  `lab_tests`             Diagnostic test name,   Parent of
                          category, and price.    `lab_bookings`.

  `phlebotomists`         Phlebotomist details,   References `cities`;
                          assigned city, and      parent of
                          joining date.           `lab_bookings`.

  `lab_bookings`          Customer test bookings, References `customers`,
                          assigned phlebotomist,  `lab_tests`, and
                          booking date,           `phlebotomists`.
                          collection status, and  
                          amount.                 

  `consultations`         Customer consultations, References `customers`.
                          specialty, date, mode,  
                          fee, and status.        
  -----------------------------------------------------------------------

### Database Relationship Diagram

Add your ER diagram or database schema screenshot using this exact
filename:

![Database relationship diagram](images/database-schema.png)

### Important Data Model Notes

The original database script documents the following assumptions:

-   Order city is derived through the customer: `orders` → `customers` →
    `cities`.
-   Lab booking city is derived through the phlebotomist: `lab_bookings`
    → `phlebotomists` → `cities`.
-   `orders.order_value` represents the value of fulfilled items only.
    The database notes define order revenue using orders with
    `order_status = 'Delivered'`.
-   Lab revenue is associated with `collection_status = 'Collected'`.
-   Consultation revenue is associated with
    `consult_status = 'Completed'`.
-   `order_items.substituted_from_product_id` is nullable and is used
    when a customer accepts a cheaper generic product in place of a
    branded product.

## Analysis and Business Questions

### 1. Order Performance Analysis

**Objective:** Review order activity and order value for October 2026.

**Business questions:**

1.  How many orders were placed in October 2026?
2.  How many orders were successfully delivered in October 2026?
3.  What was the total order value of delivered orders in October 2026?
4.  What was the average order value during October 2026, according to
    the query?

**SQL concepts:** `SELECT`, `WHERE`, `COUNT()`, `SUM()`, `ROUND()`,
`YEAR()`, and `MONTH()`.

**Screenshot:** `images/01-order-performance.png`

![Order performance analysis](images/01-order-performance.png)

### 2. City-wise Order Analysis

**Objective:** Compare order volume across cities and calculate each
city's share of total orders.

**Business questions:**

1.  Which cities have the highest number of orders?
2.  How many orders were placed by customers from each city?
3.  What percentage of total orders does each city contribute?
4.  Which ten cities have the highest order volume?

**SQL concepts:** `INNER JOIN`, `GROUP BY`, `COUNT()`, subqueries,
`ROUND()`, `CONCAT()`, `ORDER BY`, and `LIMIT`.

**Screenshot:** `images/02-city-wise-orders.png`

![City-wise order analysis](images/02-city-wise-orders.png)

### 3. Express Delivery Performance Analysis

**Objective:** Evaluate express delivery duration and identify cities
with a higher share of deliveries taking more than 60 minutes.

**Business questions:**

1.  How many express delivery orders are recorded for each city?
2.  How many minutes were taken between order placement and delivery?
3.  What percentage of express orders took more than 60 minutes?
4.  How do cities compare by the percentage of late express orders?

**SQL concepts:** Common Table Expressions (CTEs), `TIMESTAMPDIFF()`,
joins, `COUNT()`, `SUM()` with a Boolean condition, `ROUND()`, and
`GROUP BY`.

**Screenshot:** `images/03-express-delivery.png`

![Express delivery analysis](images/03-express-delivery.png)

### 4. Year-over-Year Sales Analysis

**Objective:** Compare regional sales for the Fever & Cold product
category across September--October 2025 and September--October 2026.

**Business questions:**

1.  What were the regional sales for the Fever & Cold category during
    September--October 2025?
2.  What were the regional sales for the same category during
    September--October 2026?
3.  What was the year-over-year percentage change in sales for each
    region?
4.  Which regions had the highest year-over-year sales growth?

**SQL concepts:** Multiple CTEs, joins across related tables, filtering
by product category and status, `SUM()`, `GROUP BY`, `ROUND()`,
`CONCAT()`, and percentage calculations.

**Screenshot:** `images/04-yoy-sales.png`

![Year-over-year sales analysis](images/04-yoy-sales.png)

## SQL Concepts Demonstrated

  -----------------------------------------------------------------------
  Concept                             How it is used
  ----------------------------------- -----------------------------------
  Filtering with `WHERE`              Selects orders, delivery types,
                                      product categories, and statuses
                                      relevant to each analysis.

  Aggregate functions                 `COUNT()` and `SUM()` calculate
                                      order counts and sales values.

  Date functions                      `YEAR()`, `MONTH()`, and
                                      `TIMESTAMPDIFF()` support
                                      date-based and delivery-time
                                      analysis.

  Joins                               Connects cities, customers, orders,
                                      order items, and products.

  Subqueries                          Calculates the total-order
                                      denominator for city contribution
                                      percentages.

  Common Table Expressions            Organises express delivery and
                                      year-over-year sales analysis into
                                      named query stages.

  Grouping and sorting                `GROUP BY` and `ORDER BY` aggregate
                                      and rank results.

  Conditional aggregation             A Boolean condition inside `SUM()`
                                      counts express orders taking more
                                      than 60 minutes.

  String and numeric functions        `CONCAT()` and `ROUND()` format
                                      percentage outputs.
  -----------------------------------------------------------------------

## How to Run the Project

### Prerequisites

-   MySQL Server 8.0 or later.
-   MySQL Workbench or another MySQL client.
-   The repository files downloaded or cloned to your computer.

### Step 1 --- Get the repository

Clone the repository:

``` bash
git clone <your-github-repository-url>
```

Alternatively, download the repository as a ZIP file and extract it.

### Step 2 --- Open the database script

1.  Open MySQL Workbench.
2.  Connect to your MySQL Server instance.
3.  Open `tata1mg_db.sql`.
4.  Review the script before execution.

**Important:** The database script begins with
`DROP DATABASE IF EXISTS tata1mg_db;`. Running it will drop an existing
database with that name and recreate it. Back up any database with the
same name before running the script.

### Step 3 --- Create and populate the database

Execute the database script in MySQL Workbench. It creates `tata1mg_db`,
defines the tables and relationships, and inserts the simulated data.

After execution, refresh the Schemas panel and confirm that `tata1mg_db`
is available.

### Step 4 --- Open the analysis file

1.  Open `analysis.sql` in MySQL Workbench.
2.  Select the `tata1mg_db` schema, or execute `USE tata1mg_db;` in a
    separate query tab if needed.
3.  Run each part separately.
4.  Review the result grid after each query.
5.  Capture screenshots of the query and its result.

### Step 5 --- Add screenshots to the repository

Save your screenshots in the `images/` folder using the exact filenames
listed below. GitHub will display the images in this README when the
filenames and folder paths match.

## Screenshot Checklist

Use these exact filenames to keep the README image links working.

  -----------------------------------------------------------------------
  Screenshot                          Save as
  ----------------------------------- -----------------------------------
  Project cover / overview            `images/project-overview.png`

  ER diagram / database schema        `images/database-schema.png`

  Database import or schema view      `images/database-setup.png`
  (optional)                          

  Part 1 --- Order performance        `images/01-order-performance.png`

  Part 2 --- City-wise orders         `images/02-city-wise-orders.png`

  Part 3 --- Express delivery         `images/03-express-delivery.png`

  Part 4 --- Year-over-year sales     `images/04-yoy-sales.png`
  -----------------------------------------------------------------------

## Repository File Links

-   [Database setup and simulated data ---
    `tata1mg_db.sql`](tata1mg_db.sql)
-   [SQL analysis queries --- `analysis.sql`](analysis.sql)
-   [Project screenshots --- `images/`](images/)

## Scope and Limitations

-   The dataset is simulated and intended for SQL learning and portfolio
    demonstration.
-   This repository is not affiliated with Tata 1mg.
-   The analysis file preserves the original query logic supplied for
    this project. The README describes what those queries calculate; it
    does not imply that the queries have been independently validated or
    optimised.
-   The four analysis sections cover orders, city-wise order
    distribution, express delivery, and Fever & Cold regional sales.
    Although the database also includes lab bookings and consultations,
    those areas are not analysed in the four current sections.

## Author

**\[Your Name\]**

-   GitHub: [Your GitHub Profile](your-github-profile-url)
-   LinkedIn: [Your LinkedIn Profile](your-linkedin-profile-url)

------------------------------------------------------------------------

If you use this project in your portfolio, please retain the
simulated-data and non-affiliation notice.
