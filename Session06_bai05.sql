CREATE DATABASE session06_bai05;
USE session06_bai05;
CREATE TABLE customers (
    customer_id INT,
    full_name VARCHAR(255),
    city VARCHAR(255)
);
CREATE TABLE orders (
    order_id INT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2)
);
INSERT INTO customers VALUES
(101, 'Dang Thanh Binh', 'Ha Noi'),
(102, 'Nguyen Van A', 'Ho Chi Minh'),
(103, 'Tran Thi B', 'Thai Binh'),
(104, 'Nguyen Van C', 'Ha Noi'),
(105, 'Hoang Thi Lo', 'Da Nang');
INSERT INTO orders VALUES
(1, 101, '2025-01-10', 3000000),
(2, 101, '2025-02-15', 4000000),
(3, 101, '2025-03-20', 3500000),

(4, 102, '2025-01-05', 2000000),
(5, 102, '2025-02-10', 2500000),

(6, 103, '2025-01-12', 5000000),
(7, 103, '2025-02-18', 4000000),
(8, 103, '2025-03-25', 3000000),

(9, 104, '2025-01-08', 1500000),
(10,104, '2025-02-14', 1800000),
(11,104, '2025-03-30', 2000000),
(12,104, '2025-04-05', 2500000);

-- Tim khach hang VIP
SELECT
    c.customer_id,
    c.full_name,
    COUNT(o.order_id) AS tong_so_don_hang,
    SUM(o.total_amount) AS tong_tien_da_chi,
    AVG(o.total_amount) AS gia_tri_don_hang_trung_binh
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
HAVING 
    COUNT(o.order_id) >= 3
    AND SUM(o.total_amount) > 10000000
ORDER BY tong_tien_da_chi DESC;
