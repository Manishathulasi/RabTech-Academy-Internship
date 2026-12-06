
-- TASK 6: Stored Procedures
-- Database: saas_management

USE saas_management;

DELIMITER $$

-- Procedure 1: Create a new order
CREATE PROCEDURE sp_create_order(
    IN p_tenant_id INT,
    IN p_customer_name VARCHAR(100),
    IN p_order_amount DECIMAL(12,2),
    IN p_order_status VARCHAR(20),
    OUT p_order_id BIGINT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    INSERT INTO capstone_orders
    (
        tenant_id,
        customer_name,
        order_amount,
        order_status
    )
    VALUES
    (
        p_tenant_id,
        p_customer_name,
        p_order_amount,
        p_order_status
    );

    SET p_order_id = LAST_INSERT_ID();

    COMMIT;
END$$

-- Procedure 2: Refresh daily sales summary
CREATE PROCEDURE sp_refresh_daily_sales_summary()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    DELETE FROM daily_sales_summary;

    INSERT INTO daily_sales_summary
    (
        summary_date,
        order_status,
        total_orders,
        total_revenue
    )
    SELECT
        DATE(created_at),
        order_status,
        COUNT(*),
        SUM(order_amount)
    FROM capstone_orders
    GROUP BY DATE(created_at), order_status;

    COMMIT;
END$$

-- Procedure 3: Get tenant sales summary
CREATE PROCEDURE sp_get_tenant_sales_summary(
    IN p_tenant_id INT
)
BEGIN
    SELECT
        tenant_id,
        COUNT(*) AS total_orders,
        SUM(order_amount) AS total_revenue,
        AVG(order_amount) AS average_order_value
    FROM capstone_orders
    WHERE tenant_id = p_tenant_id
    GROUP BY tenant_id;
END$$

DELIMITER ;

-- Test procedures

CALL sp_refresh_daily_sales_summary();

CALL sp_get_tenant_sales_summary(1);

-- Check summary table
SELECT * FROM daily_sales_summary;
