
-- TASK 6: Refresh Analytical Summary
-- Materialized View Equivalent

USE saas_management;

-- Refresh stored analytical results
CALL sp_refresh_daily_sales_summary();

-- Display daily sales information
SELECT
    summary_date,
    order_status,
    total_orders,
    total_revenue
FROM daily_sales_summary
ORDER BY summary_date DESC, order_status;

-- Compare with live source data
SELECT
    DATE(created_at) AS summary_date,
    order_status,
    COUNT(*) AS total_orders,
    SUM(order_amount) AS total_revenue
FROM capstone_orders
GROUP BY DATE(created_at), order_status
ORDER BY summary_date DESC, order_status;
