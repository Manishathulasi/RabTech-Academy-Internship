
-- TASK 5: Query Analysis Before Indexing

USE saas_management;

-- Display existing indexes
SHOW INDEX FROM benchmark_orders;

-- Query 1: Search using tenant_id
EXPLAIN ANALYZE
SELECT order_id, tenant_id, order_status, order_amount
FROM benchmark_orders
WHERE tenant_id = 25;

-- Query 2: Search using tenant_id and order_status
EXPLAIN ANALYZE
SELECT order_id, tenant_id, order_status, order_amount
FROM benchmark_orders
WHERE tenant_id = 25
AND order_status = 'PENDING';

-- Query 3: Search pending orders
EXPLAIN ANALYZE
SELECT order_id, tenant_id, order_status, order_amount
FROM benchmark_orders
WHERE order_status = 'PENDING'
AND tenant_id = 25;
