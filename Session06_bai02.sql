CREATE DATABASE session06_bai02;
USE session06_bai02;
CREATE TABLE customers (
    customer_id INT,
    full_name VARCHAR(255),
    city VARCHAR(255)
);

CREATE TABLE orders (
    order_id INT,
    customer_id INT,
    order_date DATE,
    status ENUM ('pending','completed','cancelled'),
    total_amount DECIMAL(10,2)
);
INSERT INTO customers VALUES
(101, 'Dang Thanh Binh', 'Ha Noi'),
(102, 'Nguyen Van A', 'Ho Chi Minh'),
(103, 'Tran Thi B', 'Thai Binh'),
(104, 'Nguyen Van C', 'Ha Noi'),
(105, 'Hoang Thi Lo', 'Da Nang');
INSERT INTO orders VALUES
(1, 101, '2025-10-10', 'completed', 2500000.00),
(2, 101, '2025-11-01', 'completed', 1500000.00),
(3, 102, '2025-04-01', 'cancelled', 800000.00),
(4, 103, '2025-01-12', 'pending', 1200000.00),
(5, 104, '2025-07-04', 'completed', 3000000.00),
(6, 105, '2025-09-06', 'completed', 1800000.00);
-- Hien thi tong tien ma moi khach hang da chi tieu
SELECT
    c.customer_id,
    c.full_name,
    SUM(o.total_amount) AS tong_chi_tieu
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.status = 'completed'
GROUP BY c.customer_id, c.full_name;

-- Hien thi gia tri don hang cao nhat cua tung khach
SELECT
    c.customer_id,
    c.full_name,
    MAX(o.total_amount) AS don_hang_cao_nhat
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name;

-- Sap xep danh sach khach hang theo tong tien giam dan
SELECT
    c.customer_id,
    c.full_name,
    SUM(o.total_amount) AS tong_chi_tieu
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.status = 'completed'
GROUP BY c.customer_id, c.full_name
ORDER BY tong_chi_tieu DESC;
