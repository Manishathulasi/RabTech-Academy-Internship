
-- TASK 6: Production Database Capstone
-- Migration 001: Create Audit Logs Table
-- Database: saas_management
-- Migration Type: UP

USE saas_management;

CREATE TABLE IF NOT EXISTS audit_logs (
    audit_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id BIGINT NOT NULL,
    old_data JSON,
    new_data JSON,
    changed_by VARCHAR(100) NOT NULL DEFAULT 'SYSTEM',
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_operation_type
    CHECK (
        operation_type IN ('INSERT', 'UPDATE', 'DELETE')
    ),

    INDEX idx_audit_table (table_name),
    INDEX idx_audit_changed_at (changed_at)
) ENGINE=InnoDB;

-- Verify migration
DESCRIBE audit_logs;
