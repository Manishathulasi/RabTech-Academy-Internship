
-- TASK 5: Query Analysis After Indexing

USE saas_management;

-- Query 1: B-tree Index
EXPLAIN ANALYZE
SELECT order_id, tenant_id, order_status, order_amount
FROM benchmark_orders
WHERE tenant_id = 25;

-- Query 2: Composite Index
EXPLAIN ANALYZE
SELECT order_id, tenant_id, order_status, order_amount
FROM benchmark_orders
WHERE tenant_id = 25
AND order_status = 'PENDING';

-- Query 3: Conditional Index
EXPLAIN ANALYZE
SELECT order_id, tenant_id, order_status, order_amount
FROM benchmark_orders
WHERE pending_tenant_id = 25;
