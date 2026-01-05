CREATE DATABASE session06_bai01;
USE session06_bai01;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(255),
    city VARCHAR(255)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status ENUM ('pending','completed','cancelled'),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
INSERT INTO customers VALUES
(101, 'Dang Thanh Binh', 'Ha Noi'),
(102, 'Nguyen Van A', 'Ho Chi Minh'),
(103, 'Tran Thi B', 'Thai Binh'),
(104, 'Nguyen Van C', 'Ha Noi'),
(105, 'Hoang Thi Lo', 'Da Nang');

INSERT INTO orders VALUES
(1, 101, '2025-10-10', 'completed'),
(2, 102, '2025-04-01', 'cancelled'),
(3, 103, '2025-01-12', 'pending'),
(4, 104, '2025-07-04', 'pending'),
(5, 105, '2025-09-06', 'completed');

SELECT 
    o.order_id,
    o.order_date,
    o.status,
    c.full_name
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id;

SELECT 
    c.customer_id,
    c.full_name,
    COUNT(o.order_id) AS so_don_hang
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name;

SELECT 
    c.customer_id,
    c.full_name,
    COUNT(o.order_id) AS so_don_hang
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
HAVING COUNT(o.order_id) >= 1;
