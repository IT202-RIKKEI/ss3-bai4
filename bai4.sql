USE dtb_ss3;

DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    order_date DATETIME,
    total_amount DECIMAL(18, 2),
    status VARCHAR(20), 
    is_deleted TINYINT(1) DEFAULT 0
) ENGINE=INNODB DEFAULT CHARSET=utf8mb4;

INSERT INTO orders (customer_name, order_date, total_amount, status) 
VALUES
('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'), 
('Trần Thị B', '2023-05-20', 300000, 'Canceled'), 
('Lê Văn C', '2024-01-05', 850000, 'Completed');

UPDATE orders
SET is_deleted = 1 
WHERE status = 'Canceled';

SELECT * FROM orders 
WHERE status = 'Completed' 
AND is_deleted = 0;