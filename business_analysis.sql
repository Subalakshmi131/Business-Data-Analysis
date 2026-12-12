-- BUSINESS DATA ANALYSIS USING SQL
-- Project: Business Sales Analysis

CREATE DATABASE IF NOT EXISTS business_analysis;
USE business_analysis;

-- 1. CREATE CUSTOMERS TABLE

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    email VARCHAR(100)
);

-- 2. CREATE PRODUCTS TABLE

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock_quantity INT
);

-- 3. CREATE ORDERS TABLE

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
-- INSERT CUSTOMER DATA

INSERT INTO Customers VALUES
(1, 'Arun Kumar', 'Coimbatore', 'arun@gmail.com'),
(2, 'Priya', 'Chennai', 'priya@gmail.com'),
(3, 'Rahul', 'Madurai', 'rahul@gmail.com'),
(4, 'Divya', 'Salem', 'divya@gmail.com'),
(5, 'Karthik', 'Coimbatore', 'karthik@gmail.com');

-- INSERT PRODUCT DATA

INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 45000, 10),
(102, 'Smartphone', 'Electronics', 18000, 20),
(103, 'Headphones', 'Accessories', 1500, 50),
(104, 'Office Chair', 'Furniture', 5000, 15),
(105, 'Keyboard', 'Accessories', 1200, 30);

-- INSERT ORDER DATA

INSERT INTO Orders VALUES
(1001, 1, 101, 1, '2026-11-01', 45000),
(1002, 2, 102, 2, '2026-11-02', 36000),
(1003, 3, 103, 3, '2026-11-03', 4500),
(1004, 4, 104, 1, '2026-11-04', 5000),
(1005, 5, 105, 2, '2026-11-05', 2400),
(1006, 1, 102, 1, '2026-11-06', 18000),
(1007, 2, 103, 2, '2026-11-07', 3000),
(1008, 3, 101, 1, '2026-11-08', 45000);

-- SELECT AND WHERE

SELECT * FROM Customers;

SELECT * FROM Customers
WHERE city = 'Coimbatore';

SELECT * FROM Products
WHERE price > 5000;

SELECT * FROM Orders
WHERE total_amount > 10000;

-- ORDER BY

SELECT * FROM Products
ORDER BY price DESC;

SELECT * FROM Products
ORDER BY price ASC;

-- GROUP BY

SELECT city, COUNT(*) AS total_customers
FROM Customers
GROUP BY city;

SELECT product_id, SUM(total_amount) AS total_sales
FROM Orders
GROUP BY product_id;

-- AGGREGATE FUNCTIONS

SELECT SUM(total_amount) AS total_revenue
FROM Orders;

SELECT AVG(total_amount) AS average_order_value
FROM Orders;

SELECT COUNT(*) AS total_orders
FROM Orders;

SELECT MAX(total_amount) AS highest_order
FROM Orders;

SELECT MIN(total_amount) AS lowest_order
FROM Orders;

-- INNER JOIN

SELECT c.customer_name, p.product_name,
       o.quantity, o.total_amount, o.order_date
FROM Orders o
INNER JOIN Customers c
ON o.customer_id = c.customer_id
INNER JOIN Products p
ON o.product_id = p.product_id;

-- CUSTOMER PURCHASE DETAILS

SELECT c.customer_name,
       COUNT(o.order_id) AS total_orders,
       SUM(o.total_amount) AS total_spent
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

-- PRODUCT-WISE SALES

SELECT p.product_name,
       SUM(o.quantity) AS total_quantity_sold,
       SUM(o.total_amount) AS total_sales
FROM Products p
INNER JOIN Orders o
ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_sales DESC;

-- LEFT JOIN

SELECT c.customer_name, o.order_id, o.total_amount
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id;

-- BEST SELLING PRODUCT BY REVENUE

SELECT p.product_name,
       SUM(o.quantity) AS units_sold,
       SUM(o.total_amount) AS revenue
FROM Products p
JOIN Orders o
ON p.product_id = o.product_id
GROUP BY p.product_name
ORDER BY revenue DESC;

-- HIGHEST SPENDING CUSTOMER

SELECT c.customer_name,
       SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 1;

-- CITY-WISE REVENUE

SELECT c.city,
       SUM(o.total_amount) AS city_revenue
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY city_revenue DESC;

-- OVERALL BUSINESS PERFORMANCE

SELECT COUNT(*) AS total_orders,
       SUM(total_amount) AS total_revenue,
       AVG(total_amount) AS average_order_value,
       MAX(total_amount) AS highest_order
FROM Orders;