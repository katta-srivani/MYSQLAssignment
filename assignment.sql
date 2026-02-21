-- Create the ecommerce database
CREATE DATABASE ecommerce;

-- Use the ecommerce database
USE ecommerce;

-- Create customers table
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    address VARCHAR(255)
);

-- Create products table
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    description TEXT
);
-- Create orders table
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);
--INsert into customers
INSERT INTO customers (name, email, address) VALUES
('John Doe', 'john@example.com', 'Chennai'),
('Jane Smith', 'jane@example.com', 'Mumbai'),
('Robert Brown', 'robert@example.com', 'Delhi');
--Insert into products
INSERT INTO products (name, price, description) VALUES
('Product A', 120.00, 'High quality product A'),
('Product B', 80.00, 'Standard product B'),
('Product C', 50.00, 'Affordable product C'),
('Product D', 200.00, 'Premium product D');
--Insert into orders
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, CURDATE() - INTERVAL 10 DAY, 200.00),
(2, CURDATE() - INTERVAL 40 DAY, 120.00),
(1, CURDATE() - INTERVAL 5 DAY, 150.00),
(3, CURDATE() - INTERVAL 2 DAY, 300.00);



1)-- Get customers who placed orders in the last 30 days
SELECT DISTINCT c.*
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= CURDATE() - INTERVAL 30 DAY;

2)-- Calculate total order amount per customer
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id;

3)-- Update price of Product C
UPDATE products
SET price = 45.00
WHERE name = 'Product C';

4)---- Add discount column
ALTER TABLE products
ADD discount DECIMAL(5,2) DEFAULT 0.00;

5)-- Get top 3 highest priced products
SELECT *
FROM products
ORDER BY price DESC
LIMIT 3;

6)-- Get customers who ordered Product A
SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A';

7)-- Retrieve customer name and order date
SELECT c.name, o.order_date
FROM customers c
JOIN orders o ON c.id = o.customer_id;

8)-- Get orders greater than 150
SELECT *
FROM orders
WHERE total_amount > 150.00;

9)-- Create order_items table for normalization
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

10)-- Get average order total
SELECT AVG(total_amount) AS average_order_value
FROM orders;