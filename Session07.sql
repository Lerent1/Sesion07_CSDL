DROP database session07;
CREATE database session07;
USE session07;

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE order_items (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0)
);

INSERT INTO customers (name, email) VALUES
('Nguyen Van An', 'an@gmail.com'),
('Tran Thi Binh', 'binh@gmail.com'),
('Le Van Cuong', 'cuong@gmail.com'),
('Pham Thi Dao', 'dao@gmail.com'),
('Hoang Van Em', 'em@gmail.com'),
('Do Thi Giang', 'giang@gmail.com'),
('Vu Van Hung', 'hung@gmail.com');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2024-06-01', 1500000),
(1, '2024-06-15', 2300000),
(2, '2024-07-01', 980000),
(3, '2024-07-05', 1200000),
(4, '2024-07-10', 560000),
(2, '2024-07-12', 1750000),
(5, '2024-07-20', 890000);

INSERT INTO products (name, price) VALUES
('iPhone 15', 25000000),
('Samsung Galaxy S23', 22000000),
('MacBook Air M2', 28000000),
('Dell XPS 13', 27000000),
('iPad Pro', 21000000),
('AirPods Pro', 6000000),
('Apple Watch', 12000000);

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),
(1, 3, 1),
(2, 2, 1),
(2, 5, 2),
(3, 1, 1),
(3, 6, 3),
(4, 4, 1);

-- Bai 01
SELECT * FROM customers WHERE id IN (SELECT customer_id FROM orders);

-- Bai 02
SELECT * FROM products WHERE id IN (SELECT product_id FROM order_items);

-- Bai03
SELECT * FROM orders WHERE total_amount > (
    SELECT AVG(total_amount)
    FROM orders
);

-- Bai04
SELECT name AS customer_name, (SELECT COUNT(*)FROM orders WHERE orders.customer_id = customers.id) AS total_orders
FROM customers;

-- Bai05
SELECT * FROM customers WHERE id IN (
    SELECT customer_id FROM orders GROUP BY customer_id
    HAVING SUM(total_amount) = (SELECT MAX(total_spent) FROM (SELECT SUM(total_amount) AS total_spent FROM orders GROUP BY customer_id) AS temp)
);

-- Bai06
SELECT customer_id FROM orders GROUP BY customer_id HAVING SUM(total_amount) > (
    SELECT AVG(total_spent) FROM (
        SELECT SUM(total_amount) AS total_spent
        FROM orders
        GROUP BY customer_id
    ) AS total
);