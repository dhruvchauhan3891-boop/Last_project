-- --------------------------------------------------------------------
-- 1. DATABASE SETUP (DDL)
-- --------------------------------------------------------------------

-- Drop database if it exists to ensure a clean run
DROP DATABASE IF EXISTS ecommerce_db;
CREATE DATABASE ecommerce_db;
USE ecommerce_db;

-- 1. Categories Table
CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

-- 2. Products Table
CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    category_id INT,
    price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    added_date DATE NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

-- 3. Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    phone_number VARCHAR(15),
    address TEXT,
    registration_date DATE NOT NULL
);

-- 4. Orders Table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATETIME NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    status ENUM('Pending', 'Shipped', 'Delivered', 'Cancelled') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- 5. Order_Items Table
CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    subtotal DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    UNIQUE (order_id, product_id)
);

-- 6. Payments Table
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT UNIQUE,
    payment_date DATETIME NOT NULL,
    payment_method ENUM('Credit Card', 'PayPal', 'UPI') NOT NULL,
    payment_status ENUM('Paid', 'Pending', 'Failed') NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- 7. Shipping Table
CREATE TABLE Shipping (
    shipping_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT UNIQUE,
    shipping_date DATE,
    delivery_date DATE,
    shipping_status ENUM('Dispatched', 'In Transit', 'Delivered') NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- --------------------------------------------------------------------
-- 2. SAMPLE DATA INSERTION (DML)
-- --------------------------------------------------------------------

INSERT INTO Categories (category_name) VALUES
('Electronics'), ('Books'), ('Apparel'), ('Home Goods');

INSERT INTO Products (name, category_id, price, stock_quantity, added_date) VALUES
('Laptop Pro X', 1, 99999.00, 15, '2024-01-10'),
('Wireless Mouse', 1, 1250.00, 500, '2024-03-01'),
('4K Monitor 27"', 1, 25500.00, 5, '2024-05-15'),
('SQL Mastery Guide', 2, 850.50, 200, '2023-11-20'),
('Fantasy Novel Vol 1', 2, 499.00, 150, '2024-06-01'),
('Cotton T-Shirt', 3, 799.00, 800, '2024-02-05'),
('Denim Jeans Slim', 3, 2999.00, 50, '2024-04-12'),
('Smart Coffee Maker', 4, 4500.00, 30, '2024-01-25'),
('Luxury Bed Sheet Set', 4, 7500.00, 20, '2024-03-20'),
('Desk Organizer', 4, 300.00, 100, '2024-08-01');

INSERT INTO Customers (name, email, phone_number, address, registration_date) VALUES
(' Alice Smith ', 'alice.s@example.com', '9876543210', '101 Oak St', '2021-05-01'),
('Bob Johnson', 'bob.j@example.com', '9988776655', '202 Pine Ave', '2022-09-15'),
('Charlie Brown', NULL, '9001122334', '303 Elm Blvd', '2023-01-05'),
('Diana Prince', 'diana.p@example.com', '9123456789', '404 Cedar Dr', '2023-10-20'),
('Eve Adams', 'eve.a@example.com', '9555444333', '505 Birch Ln', '2022-01-01');

INSERT INTO Orders (customer_id, order_date, total_amount, status) VALUES
(1, '2024-01-15 10:00:00', 112499.00, 'Delivered'),
(1, '2024-07-20 14:30:00', 1349.50, 'Delivered'),
(1, '2024-08-05 09:15:00', 799.00, 'Delivered'),
(1, '2024-09-25 11:45:00', 25500.00, 'Pending'),
(2, '2024-03-10 16:00:00', 4500.00, 'Delivered'),
(3, '2024-04-01 12:00:00', 2999.00, 'Delivered'),
(4, '2024-06-10 18:30:00', 1298.00, 'Delivered'),
(4, '2024-07-05 17:00:00', 799.00, 'Delivered'),
(4, '2024-08-15 13:00:00', 499.00, 'Delivered'),
(4, '2024-09-01 10:00:00', 7500.00, 'Pending'),
(2, '2024-02-14 11:00:00', 400.00, 'Cancelled');

INSERT INTO Order_Items (order_id, product_id, quantity, subtotal) VALUES
(1, 1, 1, 99999.00),
(1, 2, 10, 12500.00),
(2, 5, 1, 499.00),
(2, 4, 1, 850.50),
(3, 6, 1, 799.00),
(4, 3, 1, 25500.00),
(5, 8, 1, 4500.00),
(6, 7, 1, 2999.00),
(7, 6, 1, 799.00),
(7, 5, 1, 499.00),
(8, 6, 1, 799.00),
(9, 5, 1, 499.00),
(10, 9, 1, 7500.00),
(11, 6, 1, 799.00);

INSERT INTO Payments (order_id, payment_date, payment_method, payment_status) VALUES
(1, '2024-01-15 10:05:00', 'Credit Card', 'Paid'),
(2, '2024-07-20 14:35:00', 'UPI', 'Paid'),
(3, '2024-08-05 09:20:00', 'PayPal', 'Paid'),
(4, '2024-09-25 11:50:00', 'Credit Card', 'Paid'),
(5, '2024-03-10 16:05:00', 'UPI', 'Paid'),
(6, '2024-04-01 12:05:00', 'Credit Card', 'Paid'),
(7, '2024-06-10 18:35:00', 'PayPal', 'Paid'),
(8, '2024-07-05 17:05:00', 'UPI', 'Paid'),
(9, '2024-08-15 13:05:00', 'Credit Card', 'Paid'),
(10, '2024-09-01 10:05:00', 'UPI', 'Pending'),
(11, '2024-02-14 11:05:00', 'Credit Card', 'Failed');

INSERT INTO Shipping (order_id, shipping_date, delivery_date, shipping_status) VALUES
(1, '2024-01-16', '2024-01-20', 'Delivered'),
(2, '2024-07-21', '2024-07-24', 'Delivered'),
(3, '2024-08-06', '2024-08-08', 'Delivered'),
(5, '2024-03-11', '2024-03-15', 'Delivered'),
(6, '2024-04-02', '2024-04-03', 'Delivered'),
(7, '2024-06-11', '2024-06-16', 'Delivered'),
(8, '2024-07-06', '2024-07-10', 'Delivered'),
(9, '2024-08-16', '2024-08-17', 'Delivered'),
(11, '2024-02-15', NULL, 'Dispatched');

-- --------------------------------------------------------------------
-- 3. IMPLEMENT CRUD OPERATIONS (Task 1)
-- --------------------------------------------------------------------

-- Insert new products, customers, and orders (CREATE)
-- New Product:
INSERT INTO Products (name, category_id, price, stock_quantity, added_date)
VALUES ('New Product SKU-A', 1, 500.00, 20, CURDATE());

-- New Customer:
INSERT INTO Customers (name, email, registration_date)
VALUES ('Zoe Taylor', 'zoe.t@example.com', CURDATE());

-- Update stock when an order is placed (UPDATE)

UPDATE Products
SET stock_quantity = stock_quantity - 2
WHERE product_id = 7;

-- Delete orders that were cancelled more than 30 days ago (DELETE)
-- Order 11 was cancelled on '2024-02-14', which is > 30 days ago.
SET SQL_SAFE_UPDATES = 0;

DELETE FROM Orders
WHERE order_id IN (
  SELECT order_id
  FROM (
    SELECT order_id
    FROM Orders
    WHERE status = 'Cancelled'
      AND order_date < DATE_SUB(CURDATE(), INTERVAL 30 DAY)
  ) AS t
);

SET SQL_SAFE_UPDATES = 1;

-- --------------------------------------------------------------------
-- 4. SQL CLAUSES & OPERATORS (Tasks 2, 3)
-- --------------------------------------------------------------------

-- Task 2: Find all orders placed in the last 6 months. (WHERE)
SELECT * FROM Orders WHERE order_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

-- Task 2: Get the top 5 highest-priced products. (LIMIT)
SELECT name, price FROM Products ORDER BY price DESC LIMIT 5;

-- Task 2: Find customers who have placed more than 3 orders. (HAVING)
SELECT c.name, COUNT(o.order_id) AS total_orders
FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id
HAVING total_orders > 3;

-- Task 3: Get all orders where status = 'Pending' AND payment_status = 'Paid'. (AND)
SELECT o.order_id, o.order_date, p.payment_status
FROM Orders o JOIN Payments p ON o.order_id = p.order_id
WHERE o.status = 'Pending' AND p.payment_status = 'Paid';

-- Task 3: Find all products that are NOT out of stock. (NOT)
SELECT name, stock_quantity FROM Products WHERE NOT stock_quantity = 0;

-- Task 3: Retrieve customers who registered after 2022 OR have made purchases above ₹10,000. (OR)
SELECT c.name, c.registration_date, SUM(o.total_amount) AS total_spent
FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id
HAVING c.registration_date > '2022-12-31' OR SUM(o.total_amount) > 10000;

-- --------------------------------------------------------------------
-- 5. SORTING & GROUPING DATA (Task 4)
-- --------------------------------------------------------------------

-- Task 4: List all products sorted by price in descending order. (ORDER BY)
SELECT name, price FROM Products ORDER BY price DESC;

-- Task 4: Display the number of orders placed by each customer. (GROUP BY)
SELECT c.name AS customer_name, COUNT(o.order_id) AS number_of_orders
FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id
ORDER BY number_of_orders DESC;

-- --------------------------------------------------------------------
-- 6. AGGREGATE FUNCTIONS (Task 5)
-- --------------------------------------------------------------------

-- Task 5: Find the total revenue generated by the store. (SUM)
SELECT SUM(total_amount) AS total_store_revenue
FROM Orders WHERE status != 'Cancelled';

-- Task 5: Identify the most purchased product. (SUM, MAX, GROUP BY)
SELECT p.name AS most_purchased_product, SUM(oi.quantity) AS total_units_sold
FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_id
ORDER BY total_units_sold DESC
LIMIT 1;

-- Task 5: Calculate the average order value. (AVG)
SELECT AVG(total_amount) AS average_order_value FROM Orders WHERE status != 'Cancelled';

-- --------------------------------------------------------------------
-- 7. IMPLEMENT JOINS (Task 7)
-- --------------------------------------------------------------------

-- Retrieve a list of products along with their category names using INNER JOIN.
SELECT p.name AS product_name, c.category_name
FROM Products p
INNER JOIN Categories c ON p.category_id = c.category_id;

-- Get all orders with customer details using LEFT JOIN.
SELECT o.order_id, o.order_date, c.name AS customer_name, c.email
FROM Orders o
LEFT JOIN Customers c ON o.customer_id = c.customer_id;

-- Find orders that haven't been shipped using RIGHT JOIN. (Orders 4, 10)
SELECT o.order_id, o.status, s.shipping_status
FROM Shipping s
RIGHT JOIN Orders o ON s.order_id = o.order_id
WHERE s.shipping_id IS NULL;

-- Show customers who have never placed an order using FULL OUTER JOIN (simulated with UNION in MySQL). (Customer 5)
SELECT c.name
FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id WHERE o.order_id IS NULL
UNION
SELECT c.name
FROM Customers c RIGHT JOIN Orders o ON c.customer_id = o.customer_id WHERE c.customer_id IS NULL;

-- --------------------------------------------------------------------
-- 8. USE SUBQUERIES (Task 8)
-- --------------------------------------------------------------------

-- Find orders placed by customers who registered after 2022. (Customer 3, 4 orders)
SELECT *
FROM Orders
WHERE customer_id IN (
    SELECT customer_id
    FROM Customers
    WHERE registration_date > '2022-12-31'
);

-- Identify the customer who has spent the most.
SELECT name, total_spent
FROM (
    SELECT c.name, SUM(o.total_amount) AS total_spent
    FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id
    WHERE o.status != 'Cancelled'
    GROUP BY c.customer_id
    ORDER BY total_spent DESC
    LIMIT 1
) AS top_spender;

-- Get products that have never been ordered. (Product 10)
SELECT name
FROM Products
WHERE product_id NOT IN (
    SELECT DISTINCT product_id
    FROM Order_Items
);

-- --------------------------------------------------------------------
-- 9. IMPLEMENT DATE & TIME FUNCTIONS (Task 9)
-- --------------------------------------------------------------------

-- Extract the month from order_date to count orders per month.
SELECT
    MONTH(order_date) AS order_month,
    COUNT(order_id) AS total_orders
FROM Orders
GROUP BY order_month
ORDER BY order_month;

-- Calculate the delivery time by finding the difference between shipping_date and delivery_date.
SELECT
    order_id,
    shipping_date,
    delivery_date,
    DATEDIFF(delivery_date, shipping_date) AS delivery_days
FROM Shipping
WHERE delivery_date IS NOT NULL;

-- Format order_date as DD-MM-YYYY.
SELECT
    order_id,
    DATE_FORMAT(order_date, '%d-%m-%Y') AS formatted_order_date
FROM Orders;

-- --------------------------------------------------------------------
-- 10. USE STRING MANIPULATION FUNCTIONS (Task 10)
-- --------------------------------------------------------------------

-- Convert all product names to uppercase.
SELECT
    product_id,
    UPPER(name) AS uppercase_name
FROM Products;

-- Trim whitespace from customer names. (Customer 1)
SELECT
    customer_id,
    TRIM(name) AS trimmed_name
FROM Customers;

-- Replace missing email values with "Not Provided". (Customer 3)
SELECT
    customer_id,
    name,
    COALESCE(email, 'Not Provided') AS email_status
FROM Customers;

-- --------------------------------------------------------------------
-- 11. IMPLEMENT WINDOW FUNCTIONS (Task 11)
-- --------------------------------------------------------------------

-- Rank customers based on total spending.
SELECT
    c.name,
    SUM(o.total_amount) AS total_spending,
    RANK() OVER (ORDER BY SUM(o.total_amount) DESC) AS spending_rank
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.status != 'Cancelled'
GROUP BY c.customer_id, c.name
ORDER BY spending_rank;

-- Show the cumulative total revenue per month.
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS order_month,
    SUM(total_amount) AS monthly_revenue,
    SUM(SUM(total_amount)) OVER (ORDER BY DATE_FORMAT(order_date, '%Y-%m')) AS cumulative_revenue
FROM Orders
WHERE status != 'Cancelled'
GROUP BY order_month
ORDER BY order_month;

-- Display the running total of orders placed.
SELECT
    order_id,
    order_date,
    total_amount,
    SUM(total_amount) OVER (ORDER BY order_date ROWS UNBOUNDED PRECEDING) AS running_total_orders
FROM Orders
WHERE status != 'Cancelled'
ORDER BY order_date;

-- --------------------------------------------------------------------
-- 12. APPLY SQL CASE EXPRESSIONS (Task 12)
-- --------------------------------------------------------------------

-- Assign a Loyalty_Status to customers based on total spending.
SELECT
    c.name,
    SUM(o.total_amount) AS total_spent,
    CASE
        WHEN SUM(o.total_amount) >= 50000 THEN 'Gold' -- Customer 1
        WHEN SUM(o.total_amount) >= 20000 THEN 'Silver'
        ELSE 'Bronze' -- Customers 2, 3, 4, 5
    END AS Loyalty_Status
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.status != 'Cancelled' OR o.status IS NULL
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC;

-- Categorize products: Best Seller (>500 units), Popular (200-500 units), Regular (otherwise).
SELECT
    p.name,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    CASE
        WHEN SUM(oi.quantity) > 500 THEN 'Best Seller'
        WHEN SUM(oi.quantity) BETWEEN 200 AND 500 THEN 'Popular'
        ELSE 'Regular'
    END AS Product_Category
FROM Products p
LEFT JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.name
ORDER BY total_units_sold DESC;

-- --------------------------------------------------------------------
-- END OF SCRIPT
-- --------------------------------------------------------------------