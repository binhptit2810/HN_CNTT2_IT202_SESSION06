CREATE DATABASE session06_bai03;
USE session06_bai03;
CREATE TABLE orders (
    order_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2)
);

INSERT INTO orders VALUES
(1, '2025-10-10', 5000000),
(2, '2025-10-10', 6000000),
(3, '2025-10-11', 3000000),
(4, '2025-10-11', 8000000),
(5, '2025-10-12', 15000000),
(6, '2025-10-12', 2000000);

-- Tinh tong doanh thu theo tung ngay
SELECT
    order_date,
    SUM(total_amount) AS tong_doanh_thu
FROM orders
GROUP BY order_date;

-- Tinh so luong don hang theo tung ngay
SELECT
    order_date,
    COUNT(order_id) AS so_don_hang
FROM orders
GROUP BY order_date;

-- Chi hien thi cac ngay co doanh thu > 10.000.000
SELECT
    order_date,
    SUM(total_amount) AS tong_doanh_thu
FROM orders
GROUP BY order_date
HAVING SUM(total_amount) > 10000000;
