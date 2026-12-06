
-- TASK 5: Data Generation
-- Project: SaaS Management System
-- Database: saas_management
-- Generate 50,000 simulated records

USE saas_management;

DROP TABLE IF EXISTS benchmark_orders;

CREATE TABLE benchmark_orders (
    order_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    tenant_id INT NOT NULL,
    customer_id INT NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    order_amount DECIMAL(10,2) NOT NULL,
    created_at DATETIME NOT NULL
) ENGINE=InnoDB;

SET SESSION cte_max_recursion_depth = 60000;

INSERT INTO benchmark_orders
(tenant_id, customer_id, order_status, order_amount, created_at)
WITH RECURSIVE numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM numbers
    WHERE n < 50000
)
SELECT
    MOD(n, 100) + 1,
    MOD(n * 17, 10000) + 1,
    CASE
        WHEN MOD(n, 5) = 0 THEN 'PENDING'
        WHEN MOD(n, 5) = 1 THEN 'SHIPPED'
        WHEN MOD(n, 5) = 2 THEN 'DELIVERED'
        WHEN MOD(n, 5) = 3 THEN 'CANCELLED'
        ELSE 'PROCESSING'
    END,
    MOD(n * 37, 50000) / 100.0 + 10.00,
    DATE_ADD('2025-01-01', INTERVAL MOD(n, 700) DAY)
FROM numbers;

-- Verify total records
SELECT COUNT(*) AS total_records
FROM benchmark_orders;
