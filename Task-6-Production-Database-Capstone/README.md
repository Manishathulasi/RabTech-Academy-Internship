
# Task 6: Production Database Migration & Backup Strategy Capstone

## Project Overview

This project demonstrates a production-oriented database architecture using MySQL 8.0.

It focuses on database migrations, views, stored procedures, automated audit logging, analytical summary tables, and database backup and recovery strategies.

## Technologies Used

- MySQL 8.0
- SQL
- Stored Procedures
- Database Triggers
- Database Views
- Shell Scripting
- mysqldump

## Database Information

- Database Name: saas_management
- Storage Engine: InnoDB
- Database Server: MySQL 8.0

## Project Structure

```text
Task-6-Production-Database-Capstone/
│
├── migrations/
│   ├── 001_create_audit_logs_up.sql
│   ├── 001_create_audit_logs_down.sql
│   ├── 002_create_analytics_up.sql
│   └── 002_create_analytics_down.sql
│
├── views/
│   ├── database_views.sql
│   └── refresh_analytics.sql
│
├── procedures/
│   └── stored_procedures.sql
│
├── triggers/
│   └── audit_triggers.sql
│
├── backup/
│   ├── backup.sh
│   ├── restore.sh
│   ├── .my.cnf.example
│   └── backups/
│
├── .gitignore
└── README.md
```

## 1. Database Migrations

Version-controlled migration scripts are used to manage database schema changes.

UP migrations apply changes to the database.

DOWN migrations reverse previously applied changes.

The migration scripts create audit logging and analytical summary tables.

## 2. Database Views

The following database views are implemented:

- vw_tenant_order_summary
- vw_completed_orders
- vw_recent_orders

These views simplify frequently used analytical queries and reporting operations.

## 3. Stored Procedures

The project implements the following stored procedures:

- sp_create_order
- sp_refresh_daily_sales_summary
- sp_get_tenant_sales_summary

These procedures support order creation, analytical summary refresh, and tenant-wise sales reporting.

## 4. Automated Audit Logging

Database triggers automatically record changes in the audit_logs table.

Three triggers are implemented:

- trg_orders_after_insert
- trg_orders_after_update
- trg_orders_after_delete

The audit table stores:
- Table name
- Operation type
- Record ID
- Old data
- New data
- Database user
- Change timestamp

## 5. Materialized View Implementation

MySQL 8.0 does not natively support materialized views.

Therefore, a daily_sales_summary table is implemented to store precomputed analytical results.

The stored procedure sp_refresh_daily_sales_summary() refreshes the summary table.

## 6. Database Backup Strategy

The backup.sh script uses mysqldump to create SQL database backups.

Backup features include:

- Timestamp-based backup filenames.
- Consistent InnoDB snapshots using --single-transaction.
- Stored procedure and trigger backups.
- Automatic backup directory creation.
- Backup retention management.

## 7. Database Restore Strategy

The restore.sh script restores a database from an existing SQL backup file.

Restoration steps:

1. Locate the required SQL backup.
2. Verify that the backup file exists.
3. Ensure MySQL is available.
4. Execute the restoration script.
5. Verify the restored database tables and records.

Restoration should first be tested in a separate recovery environment.

## 8. Automated Backup Scheduling

Linux cron can be used to schedule database backups.

Example daily backup schedule:

```bash
0 2 * * * /bin/bash /path/to/backup/backup.sh
```

This executes the backup script daily at 2:00 AM.

For Windows, Task Scheduler can be used to schedule the PowerShell backup script.

## 9. Execution Order

1. Execute migration 001 UP.
2. Execute migration 002 UP.
3. Execute database_views.sql.
4. Execute stored_procedures.sql.
5. Execute audit_triggers.sql.
6. Execute refresh_analytics.sql.
7. Test the backup script.
8. Test the restore script in a separate test database.

DOWN migrations should only be executed when intentionally rolling back database changes.

## 10. Expected Outcome

- Version-controlled database migrations.
- Reusable database views.
- Automated stored procedures.
- Database audit logging.
- Precomputed analytical summaries.
- Automated backup scripts.
- Database restoration and disaster recovery documentation.

## Conclusion

This project demonstrates practical database administration techniques using MySQL 8.0.

It provides a structured approach to database schema migration, auditing, analytical reporting, backup automation, and disaster recovery.
