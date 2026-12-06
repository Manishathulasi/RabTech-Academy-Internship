
-- TASK 6: Migration 001
-- Migration Type: DOWN
-- Rollback: Remove Audit Logs Table

USE saas_management;

DROP TABLE IF EXISTS audit_logs;
