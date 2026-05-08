-- PART 1: Database Design
-- 1. Create Database named online_store
CREATE DATABASE online_store;
USE online_store;

-- 2. Create the Tables with Attributes
-- Customers table

CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100)
);

-- Products table
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL -- 10000000000.20
);

-- Orders table
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- PART 3: Insert Data
-- 1. Insert at least 5 customers
INSERT INTO Customers (name, email) VALUES 
('Ahmed Ali', 'ahmed@email.com'),
('Sara Mansour', 'sara@email.com'),
('John Doe', 'john@email.com'),
('Mona Zaki', 'mona@email.com'),
('Omar Hassan', 'omar@email.com');


-- 2. Insert at least 10 products
INSERT INTO Products (product_name, price) VALUES 
('Laptop', 15000.00),
('Smartphone', 8000.00),
('Headphones', 500.00),
('Wireless Mouse', 250.00),
('Keyboard', 450.00),
('Monitor', 3000.00),
('USB Drive', 150.00),
('External Hard Drive', 1200.00),
('Tablet', 5000.00),
('Printer', 2500.00);


select * from Customers;
select * from Products;


-- 3. Insert at least 10 orders
INSERT INTO Orders (customer_id, product_id, order_date) VALUES 
(1, 1, '2026-04-01'),
(1, 3, '2026-04-02'),
(2, 2, '2026-04-05'),
(3, 1, '2026-04-07'),
(3, 5, '2026-04-08'),
(4, 9, '2026-04-10'),
(2, 10, '2026-04-12'),
(5, 2, '2026-04-15'),
(1, 4, '2026-04-18'),
(3, 8, '2026-04-19');


select * from Products;

-- PART 4: Filtering & Sorting
-- 1. List all customers who made orders (using JOIN)
select name from Customers;

SELECT  c.name, c.email 
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id;

-- 2. Show products that were never ordered (using LEFT JOIN)
SELECT p.product_name , o.order_id
FROM Products p
LEFT JOIN Orders o ON p.product_id = o.product_id
WHERE o.order_id IS NULL;

-- 3. Display the most expensive product
SELECT product_name, price 
FROM Products 
ORDER BY price DESC 
LIMIT 1;

-- 4. Count total number of orders
SELECT sum(price)AS total_orders FROM Products;