
-- TASK 5: Creating Database Indexes

USE saas_management;

-- 1. B-tree Index
CREATE INDEX idx_orders_tenant
ON benchmark_orders(tenant_id);

-- 2. Composite Index
CREATE INDEX idx_orders_tenant_status
ON benchmark_orders(tenant_id, order_status);

-- 3. Conditional Index using Generated Column
-- MySQL does not directly support PostgreSQL-style partial indexes.

ALTER TABLE benchmark_orders
ADD COLUMN pending_tenant_id INT
GENERATED ALWAYS AS (
    CASE
        WHEN order_status = 'PENDING'
        THEN tenant_id
        ELSE NULL
    END
) STORED;

CREATE INDEX idx_orders_pending_tenant
ON benchmark_orders(pending_tenant_id);

-- Display created indexes
SHOW INDEX FROM benchmark_orders;

-- Update table statistics
ANALYZE TABLE benchmark_orders;
