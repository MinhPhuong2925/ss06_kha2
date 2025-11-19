CREATE TABLE customer (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15)
);


CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customer(customer_id),
    total_amount DECIMAL(10,2),
    order_date DATE
);


INSERT INTO customer (full_name, email, phone) VALUES
('Nguyễn Văn A', 'a@example.com', '090111222'),
('Trần Thị B', 'b@example.com', '090333444');

INSERT INTO orders (customer_id, total_amount, order_date) VALUES
(1, 150000.00, '2025-10-01'),
(1, 200000.00, '2025-10-15'),
(2, 50000.00, '2025-11-05');

-- Phần 1: Tạo View v_order_summary

CREATE VIEW v_order_summary AS
SELECT
    c.full_name,
    o.total_amount,
    o.order_date
FROM
    orders o
JOIN
    customer c ON o.customer_id = c.customer_id;


-- Phần 2: Xem Dữ Liệu từ View

SELECT * FROM v_order_summary;


-- Phần 3: Cập nhật Tổng tiền qua View
CREATE OR REPLACE VIEW v_order_summary_updatable AS
SELECT
    o.order_id,
    c.full_name,
    o.total_amount,
    o.order_date
FROM
    orders o
JOIN
    customer c ON o.customer_id = c.customer_id;
UPDATE v_order_summary_updatable
SET total_amount = 175000.00
WHERE order_id = 1;

SELECT * FROM v_order_summary_updatable WHERE order_id = 1;


-- Phần 4: Tạo View Thống kê Doanh thu Hàng tháng
CREATE VIEW v_monthly_sales AS
SELECT
    DATE_TRUNC('month', order_date)::DATE AS sales_month, -- Cắt ngày về đầu tháng
    SUM(total_amount) AS total_revenue
FROM
    orders
GROUP BY
    sales_month
ORDER BY
    sales_month;

SELECT * FROM v_monthly_sales;


-- Phần 5: Thử DROP VIEW và so sánh
DROP VIEW v_order_summary;

CREATE MATERIALIZED VIEW mv_order_summary AS
SELECT full_name, total_amount, order_date FROM orders o JOIN customer c ON o.customer_id = c.customer_id;

DROP MATERIALIZED VIEW mv_order_summary;