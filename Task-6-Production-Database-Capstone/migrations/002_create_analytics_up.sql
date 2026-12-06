
-- TASK 6: Migration 002
-- Migration Type: DOWN
-- Rollback Analytics Tables

USE saas_management;

DROP TABLE IF EXISTS daily_sales_summary;
DROP TABLE IF EXISTS capstone_orders;
