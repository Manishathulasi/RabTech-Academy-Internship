
-- TASK 6: Database Views
-- Project: SaaS Management System
-- Database: saas_management

USE saas_management;

-- View 1: Tenant-wise order summary
CREATE OR REPLACE VIEW vw_tenant_order_summary AS
SELECT
    tenant_id,
    COUNT(*) AS total_orders,
    SUM(order_amount) AS total_order_value,
    SUM(
        CASE WHEN order_status = 'COMPLETED'
        THEN order_amount ELSE 0 END
    ) AS completed_revenue,
    SUM(
        CASE WHEN order_status = 'PENDING'
        THEN 1 ELSE 0 END
    ) AS pending_orders
FROM capstone_orders
GROUP BY tenant_id;

-- View 2: Completed orders
CREATE OR REPLACE VIEW vw_completed_orders AS
SELECT
    order_id,
    tenant_id,
    customer_name,
    order_amount,
    created_at
FROM capstone_orders
WHERE order_status = 'COMPLETED';

-- View 3: Recent orders
CREATE OR REPLACE VIEW vw_recent_orders AS
SELECT
    order_id,
    tenant_id,
    customer_name,
    order_amount,
    order_status,
    created_at
FROM capstone_orders
WHERE created_at >= DATE_SUB(NOW(), INTERVAL 30 DAY);

-- Verify views
SELECT * FROM vw_tenant_order_summary;
SELECT * FROM vw_completed_orders;
SELECT * FROM vw_recent_orders;
