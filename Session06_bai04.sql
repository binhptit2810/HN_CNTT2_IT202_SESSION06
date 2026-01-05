CREATE DATABASE session06_bai04;
USE session06_bai04;

CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(255),
    price DECIMAL(10,2)
);

CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT
);

INSERT INTO products VALUES
(1, 'Laptop Dell', 15000000),
(2, 'Chuot Logitech', 500000),
(3, 'Ban phim Co', 1200000),
(4, 'Man hinh LG', 4500000),
(5, 'Tai nghe Sony', 2500000);
INSERT INTO order_items VALUES
(101, 1, 1),
(102, 1, 2),
(103, 2, 5),
(104, 3, 3),
(105, 4, 2),
(106, 5, 1),
(107, 5, 2);

-- Hien thi moi san pham da ban duoc bao nhieu san pham
SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS tong_so_luong_ban
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name;


-- Tinh doanh thu cua tung san pham
SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity * p.price) AS doanh_thu
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name;
-- Chi hien thi cac san pham co doanh thu > 5.000.000
SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity * p.price) AS doanh_thu
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(oi.quantity * p.price) > 5000000;
