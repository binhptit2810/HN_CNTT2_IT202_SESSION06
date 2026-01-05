CREATE DATABASE session06_bai06;
USE session06_bai06;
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
(5, 'Tai nghe Sony', 2500000),
(6, 'USB Kingston', 300000);

INSERT INTO order_items VALUES
(101, 1, 3),
(102, 1, 4),
(103, 1, 5),

(104, 2, 10),
(105, 2, 8),

(106, 3, 6),
(107, 3, 5),

(108, 4, 4),
(109, 4, 7),

(110, 5, 5),
(111, 5, 6),

(112, 6, 20);

-- TRUY VAN BAO CAO TONG HOP
SELECT
    p.product_name AS ten_san_pham,
    SUM(oi.quantity) AS tong_so_luong_ban,
    SUM(oi.quantity * p.price) AS tong_doanh_thu,
    AVG(p.price) AS gia_ban_trung_binh
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(oi.quantity) >= 10
ORDER BY tong_doanh_thu DESC
LIMIT 5;
