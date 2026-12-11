CREATE DATABASE business_analysis;
USE business_analysis;
SELECT*FROM customers;
SELECT*FROM sales;
-- Total Sales
SELECT SUM(quantity * price) AS total_sales
FROM sales;

-- Customer-wise Sales
SELECT customers.customer_name,
SUM(sales.quantity * sales.price) AS total_amount
FROM customers
JOIN sales
ON customers.customer_id = sales.customer_id
GROUP BY customers.customer_name;
-- Top-Selling Product
SELECT product_name,
SUM(quantity * price) AS total_sales
FROM sales
GROUP BY product_name
ORDER BY total_sales DESC;
-- Date-wise Sales
SELECT sale_date,
SUM(quantity * price) AS daily_sales
FROM sales
GROUP BY sale_date
ORDER BY sale_date;
-- City-wise Customer Count
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city;
-- Sales above 10000
SELECT *
FROM sales
WHERE price > 10000;
-- Sort Sales by Price
SELECT *
FROM sales
ORDER BY price DESC;
-- Customer and Product Details
SELECT customers.customer_name,
sales.product_name,
sales.price
FROM customers
INNER JOIN sales
ON customers.customer_id = sales.customer_id;
-- All Customers and Their Sales
SELECT customers.customer_name,
sales.product_name
FROM customers
LEFT JOIN sales
ON customers.customer_id = sales.customer_id;
-- Cities with more than one customer
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city
HAVING COUNT(*) > 1;
-- Unique Cities
SELECT DISTINCT city
FROM customers;
-- Highest Price
SELECT MAX(price) FROM sales;

-- Lowest Price
SELECT MIN(price) FROM sales;

-- Average Price
SELECT AVG(price) FROM sales;
-- Count Total Sales Records
SELECT COUNT(*) AS total_orders
FROM sales;
