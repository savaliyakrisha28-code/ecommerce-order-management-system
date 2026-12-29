-- =========================================================
-- E-Commerce Order Management System
-- =========================================================

CREATE DATABASE IF NOT EXISTS ecommerce_management;
USE ecommerce_management;

-- Drop tables in child-to-parent order so the script can be rerun.
DROP TABLE IF EXISTS Shipping;
DROP TABLE IF EXISTS Payments;
DROP TABLE IF EXISTS Order_Items;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Categories;

CREATE TABLE Categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    name VARCHAR(150),
    category_id INT,
    price DECIMAL(10,2),
    stock_quantity INT,
    added_date DATE,
        FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(120),
    email VARCHAR(150) UNIQUE,
    phone_number VARCHAR(20) UNIQUE,
    address VARCHAR(255),
    registration_date DATE
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(12,2),
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    subtotal DECIMAL(12,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT UNIQUE,
    payment_date DATE,
    payment_method VARCHAR(30),
    payment_status VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

CREATE TABLE Shipping (
    shipping_id INT PRIMARY KEY,
    order_id INT UNIQUE,
    shipping_date DATE,
    delivery_date DATE,
    shipping_status VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- 2. SAMPLE DATA 

INSERT INTO Categories (category_id, category_name) 
VALUES
(1, 'Electronics'),
 (2, 'Fashion'), 
 (3, 'Home & Kitchen'), 
 (4, 'Books'),
 (5, 'Sports'),
 (6, 'Beauty'),
(7, 'Accessories'),
 (8, 'Stationery');

INSERT INTO Products (product_id, name, category_id, price, stock_quantity, added_date)
 VALUES
(1, 'Laptop', 1, 65000.00, 20, '2025-01-10'),
(2, 'Smartphone', 1, 25000.00, 35, '2025-02-15'),
(3, 'T-Shirt', 2, 799.00, 100, '2025-03-01'),
(4, 'Mixer Grinder', 3, 3200.00, 18, '2025-04-12'),
(5, 'SQL Basics Book', 4, 550.00, 60, '2025-05-20'),
(6, 'Cricket Bat', 5, 1800.00, 25, '2025-06-05'),
(7, 'Face Cream', 6, 450.00, 80, '2025-07-14'),
(8, 'Headphones', 1, 1500.00, 50, '2025-08-22');

INSERT INTO Customers (customer_id, name, email, phone_number, address, registration_date) 
VALUES
(1, 'Aarav Shah', 'aarav@example.com', '9876500001', 'Ahmedabad, Gujarat', '2021-05-10'),
(2, 'Diya Patel', 'diya@example.com', '9876500002', 'Surat, Gujarat', '2022-07-18'),
(3, 'Rohan Mehta', 'rohan@example.com', '9876500003', 'Rajkot, Gujarat', '2023-02-22'),
(4, 'Meera Joshi', 'meera@example.com', '9876500004', 'Junagadh, Gujarat', '2024-01-12'),
(5, 'Kabir Desai', 'kabir@example.com', '9876500005', 'Vadodara, Gujarat', '2024-06-30'),
(6, 'Anaya Trivedi', 'anaya@example.com', '9876500006', 'Mumbai, Maharashtra', '2025-03-08'),
(7, 'Vivaan Dave', 'vivaan@example.com', '9876500007', 'Pune, Maharashtra', '2025-09-17'),
(8, 'Ira Shah', NULL, '9876500008', 'Gandhinagar, Gujarat', '2026-02-05');

INSERT INTO Orders (order_id, customer_id, order_date, total_amount, status) 
VALUES
(1, 1, '2025-01-15', 65000.00, 'Delivered'),
(2, 2, '2025-04-20', 25799.00, 'Shipped'),
(3, 3, '2025-08-05', 3200.00, 'Pending'),
(4, 1, '2025-10-11', 1800.00, 'Delivered'),
(5, 4, '2026-01-09', 550.00, 'Cancelled'),
(6, 5, '2026-03-15', 25000.00, 'Delivered'),
(7, 6, '2026-06-21', 4794.00, 'Shipped'),
(8, 7, '2026-09-02', 1500.00, 'Pending');

INSERT INTO Order_Items (order_item_id, order_id, product_id, quantity, subtotal)
 VALUES
(1, 1, 1, 1, 65000.00),
(2, 2, 2, 1, 25000.00),
(3, 2, 3, 1, 799.00),
(4, 3, 4, 1, 3200.00),
(5, 4, 6, 1, 1800.00),
(6, 5, 5, 1, 550.00),
(7, 6, 2, 1, 25000.00),
(8, 7, 3, 6, 4794.00);

INSERT INTO Payments (payment_id, order_id, payment_date, payment_method, payment_status) 
VALUES
(1, 1, '2025-01-15', 'Credit Card', 'Paid'),
(2, 2, '2025-04-20', 'UPI', 'Paid'),
(3, 3, '2025-08-05', 'PayPal', 'Paid'),
(4, 4, '2025-10-11', 'UPI', 'Paid'),
(5, 5, '2026-01-09', 'Credit Card', 'Failed'),
(6, 6, '2026-03-15', 'UPI', 'Paid'),
(7, 7, '2026-06-21', 'PayPal', 'Pending'),
(8, 8, NULL, 'Credit Card', 'Pending');

INSERT INTO Shipping (shipping_id, order_id, shipping_date, delivery_date, shipping_status)
 VALUES
(1, 1, '2025-01-16', '2025-01-19', 'Delivered'),
(2, 2, '2025-04-21', NULL, 'In Transit'),
(3, 4, '2025-10-12', '2025-10-15', 'Delivered'),
(4, 5, NULL, NULL, 'Dispatched'),
(5, 6, '2026-03-16', '2026-03-20', 'Delivered'),
(6, 7, '2026-06-22', NULL, 'In Transit'),
(7, 8, NULL, NULL, 'Dispatched'),
(8, 3, NULL, NULL, 'Dispatched');


-- 3. CRUD OPERATIONS

-- INSERT INTO Products (name, category_id, price, stock_quantity, added_date)
-- VALUES ('Wireless Mouse', 1, 899.00, 40, CURDATE());

-- Read
-- SELECT * FROM Products;


-- UPDATE Products p
-- JOIN Order_Items oi ON oi.product_id = p.product_id
-- SET p.stock_quantity = GREATEST(p.stock_quantity - oi.quantity, 0)
-- WHERE oi.order_id = 2;

-- DELETE FROM Orders
-- WHERE status = 'Cancelled'
-- AND order_date < DATE_SUB(CURDATE(), INTERVAL 30 DAY);

-- 4. WHERE, HAVING, LIMIT
-- Orders from the last 6 months

SELECT *
FROM Orders
WHERE order_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
ORDER BY order_date DESC;

-- Top 5 highest-priced products

SELECT product_id, name, price
FROM Products
ORDER BY price DESC
LIMIT 5;

-- Customers who have placed more than 3 orders

SELECT c.customer_id, c.name, COUNT(o.order_id) AS order_count
FROM Customers c
JOIN Orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id) > 3;

-- 5. AND, OR, NOT

SELECT o.*
FROM Orders o
JOIN Payments p ON p.order_id = o.order_id
WHERE o.status = 'Pending' AND p.payment_status = 'Paid';

SELECT *
FROM Products
WHERE NOT (stock_quantity > 0);

SELECT *
FROM Customers
WHERE registration_date >= '2023-01-01'
   OR customer_id IN (
       SELECT customer_id
       FROM Orders
       GROUP BY customer_id
       HAVING SUM(total_amount) > 10000
   );

-- 6. ORDER BY, GROUP BY

SELECT product_id, name, price
FROM Products
ORDER BY price DESC;

SELECT c.customer_id, c.name, COUNT(o.order_id) AS number_of_orders
FROM Customers c
LEFT JOIN Orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY number_of_orders DESC;

SELECT cat.category_id, cat.category_name,
       COALESCE(SUM(oi.subtotal), 0) AS total_revenue
FROM Categories cat
LEFT JOIN Products p ON p.category_id = cat.category_id
LEFT JOIN Order_Items oi ON oi.product_id = p.product_id
GROUP BY cat.category_id, cat.category_name
ORDER BY total_revenue DESC;

-- 7. AGGREGATE FUNCTIONS: SUM, AVG, MAX, MIN, COUNT

SELECT SUM(total_amount) AS total_order_revenue FROM Orders
WHERE status <> 'Cancelled';

SELECT p.product_id, p.name, SUM(oi.quantity) AS units_purchased
FROM Products p
JOIN Order_Items oi ON oi.product_id = p.product_id
GROUP BY p.product_id, p.name
ORDER BY units_purchased DESC
LIMIT 1;

SELECT AVG(total_amount) AS average_order_value FROM Orders
WHERE status <> 'Cancelled';

SELECT MAX(price) AS highest_price, MIN(price) AS lowest_price,
       COUNT(*) AS product_count
FROM Products;

-- 8. TABLE RELATIONSHIPS

SELECT o.order_id, c.name AS customer_name, p.name AS product_name,
       oi.quantity, oi.subtotal
FROM Orders o
JOIN Customers c ON c.customer_id = o.customer_id
JOIN Order_Items oi ON oi.order_id = o.order_id
JOIN Products p ON p.product_id = oi.product_id;

-- 9. JOINS
-- INNER JOIN: products with category names

SELECT p.product_id, p.name AS product_name, c.category_name
FROM Products p
INNER JOIN Categories c ON c.category_id = p.category_id;

-- LEFT JOIN: all orders with customer details

SELECT o.order_id, o.order_date, o.status, c.customer_id, c.name, c.email
FROM Orders o
LEFT JOIN Customers c ON c.customer_id = o.customer_id;

-- RIGHT JOIN: orders that do not have a completed shipment record

SELECT o.order_id, o.status, s.shipping_status
FROM Shipping s
RIGHT JOIN Orders o ON o.order_id = s.order_id
WHERE s.shipping_id IS NULL OR s.shipping_status <> 'Delivered';

SELECT c.customer_id, c.name AS customer_name, o.order_id
FROM Customers c
LEFT JOIN Orders o ON o.customer_id = c.customer_id
UNION
SELECT c.customer_id, c.name AS customer_name, o.order_id
FROM Customers c
RIGHT JOIN Orders o ON o.customer_id = c.customer_id;

-- Customers who have never placed an order

SELECT c.customer_id, c.name
FROM Customers c
LEFT JOIN Orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- 10. SUBQUERIES

SELECT *
FROM Orders
WHERE customer_id IN (
    SELECT customer_id
    FROM Customers
    WHERE registration_date >= '2023-01-01'
);

-- Customer who has spent the most

SELECT c.customer_id, c.name, SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o ON o.customer_id = c.customer_id
WHERE o.status <> 'Cancelled'
GROUP BY c.customer_id, c.name
HAVING SUM(o.total_amount) = (
    SELECT MAX(customer_total)
    FROM (
        SELECT SUM(total_amount) AS customer_total
        FROM Orders
        WHERE status <> 'Cancelled'
        GROUP BY customer_id
    ) AS spending
);

-- Products that have never been ordered

SELECT *
FROM Products
WHERE product_id NOT IN (SELECT product_id FROM Order_Items);

-- 11. DATE AND TIME FUNCTIONS

SELECT MONTH(order_date) AS order_month, COUNT(*) AS order_count
FROM Orders
GROUP BY MONTH(order_date)
ORDER BY order_month;

SELECT shipping_id, order_id,
       DATEDIFF(delivery_date, shipping_date) AS delivery_days
FROM Shipping
WHERE shipping_date IS NOT NULL AND delivery_date IS NOT NULL;

SELECT order_id, DATE_FORMAT(order_date, '%d-%m-%Y') AS formatted_order_date
FROM Orders;

-- 12. STRING MANIPULATION FUNCTIONS

SELECT product_id, UPPER(name) AS product_name_uppercase
FROM Products;

SELECT customer_id, TRIM(name) AS trimmed_customer_name
FROM Customers;

SELECT customer_id, COALESCE(NULLIF(TRIM(email), ''), 'Not Provided') AS email
FROM Customers;

-- 13. WINDOW FUNCTIONS

SELECT customer_id, customer_name, total_spent,
       RANK() OVER (ORDER BY total_spent DESC) AS spending_rank
FROM (
    SELECT c.customer_id, c.name AS customer_name,
           COALESCE(SUM(CASE WHEN o.status <> 'Cancelled'
                             THEN o.total_amount ELSE 0 END), 0) AS total_spent
    FROM Customers c
    LEFT JOIN Orders o ON o.customer_id = c.customer_id
    GROUP BY c.customer_id, c.name
) AS customer_spending;

-- Cumulative monthly revenue

SELECT order_month, monthly_revenue,
       SUM(monthly_revenue) OVER (ORDER BY order_month) AS cumulative_revenue
FROM (
    SELECT DATE_FORMAT(order_date, '%Y-%m') AS order_month,
           SUM(total_amount) AS monthly_revenue
    FROM Orders
    WHERE status <> 'Cancelled'
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
) AS monthly_sales
ORDER BY order_month;

-- Running total of orders by date

SELECT order_id, order_date, total_amount,
       SUM(total_amount) OVER (
           ORDER BY order_date, order_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS running_order_total
FROM Orders;

-- 14. CASE EXPRESSIONS

SELECT c.customer_id, c.name,
       COALESCE(SUM(CASE WHEN o.status <> 'Cancelled'
                         THEN o.total_amount ELSE 0 END), 0) AS total_spent,
       CASE
           WHEN COALESCE(SUM(CASE WHEN o.status <> 'Cancelled'
                                  THEN o.total_amount ELSE 0 END), 0) > 50000
               THEN 'Gold'
           WHEN COALESCE(SUM(CASE WHEN o.status <> 'Cancelled'
                                  THEN o.total_amount ELSE 0 END), 0)
                BETWEEN 20000 AND 50000
               THEN 'Silver'
           ELSE 'Bronze'
       END AS loyalty_status
FROM Customers c
LEFT JOIN Orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name;

-- Product popularity based on total units sold

SELECT p.product_id, p.name,
       COALESCE(SUM(oi.quantity), 0) AS units_sold,
       CASE
           WHEN COALESCE(SUM(oi.quantity), 0) > 500 THEN 'Best Seller'
           WHEN COALESCE(SUM(oi.quantity), 0) BETWEEN 200 AND 500 THEN 'Popular'
           ELSE 'Regular'
       END AS product_category
FROM Products p
LEFT JOIN Order_Items oi ON oi.product_id = p.product_id
GROUP BY p.product_id, p.name;

-- 15. EXTRA SALES REPORT

SELECT p.name AS product_name, SUM(oi.quantity) AS units_sold,
       SUM(oi.subtotal) AS sales_revenue
FROM Order_Items oi
JOIN Products p ON p.product_id = oi.product_id
JOIN Orders o ON o.order_id = oi.order_id
WHERE o.status <> 'Cancelled'
GROUP BY p.product_id, p.name
ORDER BY sales_revenue DESC;

-- End of E-Commerce Order Management System
