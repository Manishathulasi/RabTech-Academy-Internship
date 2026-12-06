
-- TASK 6: Production Database Capstone
-- Migration 002: Create Analytics Tables
-- Migration Type: UP

USE saas_management;

-- Create sample orders table for analytics
CREATE TABLE IF NOT EXISTS capstone_orders (
    order_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    tenant_id INT NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    order_amount DECIMAL(12,2) NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_order_amount
    CHECK (order_amount >= 0),

    CONSTRAINT chk_order_status
    CHECK (
        order_status IN (
            'PENDING',
            'COMPLETED',
            'CANCELLED'
        )
    ),

    INDEX idx_order_tenant (tenant_id),
    INDEX idx_order_date (created_at)
) ENGINE=InnoDB;

-- Create summary table (materialized-view equivalent)
CREATE TABLE IF NOT EXISTS daily_sales_summary (
    summary_date DATE NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    total_orders INT NOT NULL DEFAULT 0,
    total_revenue DECIMAL(14,2) NOT NULL DEFAULT 0,

    PRIMARY KEY (summary_date, order_status)
) ENGINE=InnoDB;

-- Insert sample records
INSERT INTO capstone_orders
(tenant_id, customer_name, order_amount, order_status)
VALUES
(1, 'Customer A', 2500.00, 'COMPLETED'),
(1, 'Customer B', 1500.00, 'PENDING'),
(2, 'Customer C', 3500.00, 'COMPLETED'),
(2, 'Customer D', 2000.00, 'CANCELLED'),
(3, 'Customer E', 4500.00, 'COMPLETED');

-- Verify migration
SELECT * FROM capstone_orders;
SELECT * FROM daily_sales_summary;
