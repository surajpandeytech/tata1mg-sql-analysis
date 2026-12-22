-- ============================================================
-- TATA 1MG | HEALTHCARE E-COMMERCE DATA ANALYSIS
-- SQL Analysis Project | MySQL 8.0+
-- Dataset: Simulated data for educational purposes
-- Analysis period in source database: 01-Jan-2025 to 31-Oct-2026
-- ============================================================


-- ============================================================
-- PART 1: ORDER PERFORMANCE ANALYSIS
-- ============================================================

-- Business Questions:
-- Q1. How many orders were placed in October 2026?
-- Q2. How many orders were successfully delivered in October 2026?
-- Q3. What was the total revenue generated from delivered orders in October 2026?
-- Q4. What was the average order value during October 2026?

SELECT * FROM orders;

SELECT COUNT(*) AS total_orders FROM orders
WHERE YEAR(order_datetime) = 2026 
AND MONTH(order_datetime) = 10;

SELECT COUNT(order_id) AS delivered_orders
FROM orders
WHERE order_status = 'Delivered'
AND YEAR(order_datetime) = 2026 
AND MONTH(order_datetime) = 10;

SELECT SUM(order_value) AS total_delivered_order_value
FROM orders
WHERE order_status = 'Delivered'
AND YEAR(order_datetime) = 2026 
AND MONTH(order_datetime) = 10;

SELECT ROUND(SUM(order_value)/COUNT(order_id),2) AS avg_revenue
FROM orders
WHERE YEAR(order_datetime) = 2026 AND MONTH(order_datetime) = 10;


-- ============================================================
-- PART 2: CITY-WISE ORDER ANALYSIS
-- ============================================================

-- Business Questions:
-- Q1. Which cities have the highest number of orders?
-- Q2. How many orders were placed from each city?
-- Q3. What percentage of total orders does each city contribute?
-- Q4. What are the top 10 cities based on total order volume?

SELECT * FROM customers;
SELECT * FROM cities;
SELECT * FROM orders;

SELECT cities.city_name,
COUNT(orders.order_id) AS total_orders,
CONCAT(ROUND((COUNT(orders.order_id) / (SELECT COUNT(order_id) FROM orders))*100,2),'%') AS pct_total
FROM cities JOIN customers
ON cities.city_id = customers.city_id
JOIN orders
ON customers.customer_id = orders.customer_id
GROUP BY cities.city_name
ORDER BY total_orders DESC LIMIT 10;


-- ============================================================
-- PART 3: EXPRESS DELIVERY PERFORMANCE ANALYSIS
-- ============================================================

-- Business Questions:
-- Q1. How many express delivery orders were placed in each city?
-- Q2. How much time was taken to deliver each express order?
-- Q3. What percentage of express orders took more than 60 minutes?
-- Q4. Which cities have the highest percentage of late express deliveries?

WITH cte1 AS (SELECT cities.city_name,
TIMESTAMPDIFF(minute, orders.order_datetime, orders.delivered_datetime) AS min_taken
FROM cities JOIN customers
USING(city_id)
JOIN orders
USING(customer_id)
WHERE orders.delivery_type = "Express")

SELECT city_name, 
COUNT(min_taken) AS express_orders,
ROUND((SUM(min_taken > 60)/COUNT(min_taken)) * 100, 2) AS percent_of_late_express_orders FROM cte1
GROUP BY city_name
ORDER BY percent_of_late_express_orders DESC;


-- ============================================================
-- PART 4: YEAR-OVER-YEAR SALES ANALYSIS
-- ============================================================

-- Business Questions:
-- Q1. What were the total sales of the Fever & Cold category
--     across different regions during September–October 2025?
-- Q2. What were the total sales of the Fever & Cold category
--     across different regions during September–October 2026?
-- Q3. What was the year-over-year percentage change in sales
--     for each region?
-- Q4. Which regions experienced the highest year-over-year sales growth?

WITH cte2 AS (SELECT cities.region,
orders.order_datetime,
order_items.quantity*order_items.unit_price AS sales
FROM cities JOIN customers
USING(city_id)
JOIN orders
USING(customer_id)
JOIN order_items
USING(order_id)
JOIN products
USING(product_id)
WHERE products.category = "Fever & Cold"
AND order_items.item_status = "fulfilled"
AND orders.order_status = "Delivered"),

cte2025 AS (SELECT region, SUM(sales) sales_25
FROM cte2 WHERE order_datetime >= "2025-09-01" AND order_datetime <= "2025-10-31"
GROUP BY region),

cte2026 AS (SELECT region, SUM(sales) sales_26
FROM cte2 WHERE order_datetime >= "2026-09-01" AND order_datetime <= "2026-10-31"
GROUP BY region)

SELECT cte2025.region, cte2025.sales_25, cte2026.sales_26,
CONCAT(ROUND(((cte2026.sales_26-cte2025.sales_25)/cte2025.sales_25)*100,2),"%") AS yoy
FROM cte2025 JOIN cte2026
USING(region)
ORDER BY yoy DESC;
