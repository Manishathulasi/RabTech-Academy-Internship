
# TASK 5: Query Index Tuning, Execution Plans & ACID Transactions

## 1. Objective

The objective of this task is to analyze slow database queries, optimize query performance using different indexes, compare execution plans, and implement safe ACID transactions.

## 2. Environment

- Database: saas_management
- DBMS: MySQL 8.0
- Storage Engine: InnoDB
- Benchmark Records: 50,000
- Analysis Tool: EXPLAIN ANALYZE

## 3. Dataset Generation

A benchmark_orders table was created with 50,000 simulated records.

The table contains:
- Order ID
- Tenant ID
- Customer ID
- Order Status
- Order Amount
- Created Date

## 4. Query Analysis Before Indexing

EXPLAIN ANALYZE was used to inspect query execution plans before creating indexes.

Three queries were tested:
1. Searching orders using tenant_id.
2. Searching orders using tenant_id and order_status.
3. Searching pending orders for a tenant.

### Before Indexing Results

Paste the actual EXPLAIN ANALYZE outputs here.

## 5. Indexing Techniques

### B-tree Index

Created an index on tenant_id to improve searches based on tenant information.

### Composite Index

Created a composite index on tenant_id and order_status to optimize queries using both columns.

### Conditional Index

MySQL does not directly support PostgreSQL-style partial indexes.

A generated column named pending_tenant_id was created to demonstrate conditional indexing for pending orders.

## 6. Query Analysis After Indexing

The same queries were executed again using EXPLAIN ANALYZE.

### After Indexing Results

Paste the actual EXPLAIN ANALYZE outputs here.

## 7. Performance Comparison

| Query | Before Indexing | After Indexing |
|---|---|---|
| Tenant Search | Add actual time | Add actual time |
| Tenant and Status Search | Add actual time | Add actual time |
| Pending Orders Search | Add actual time | Add actual time |

The actual execution times and access paths are recorded from MySQL.

## 8. ACID Transactions

Transactions were implemented using START TRANSACTION, COMMIT, and ROLLBACK.

### Atomicity
All operations in a transaction succeed together or are rolled back.

### Consistency
CHECK constraints prevent negative inventory stock.

### Isolation
SELECT FOR UPDATE locks inventory rows during concurrent updates.

### Durability
Committed changes are permanently saved.

## 9. Results

B-tree and composite indexes were created to improve database query performance.

Generated-column indexing was used to demonstrate conditional indexing in MySQL.

ACID transaction scripts demonstrated safe inventory updates, commit, rollback, and row locking.

## 10. Conclusion

This task demonstrates database query optimization using execution plans and indexes. It also demonstrates how ACID transactions maintain database consistency and reliability during concurrent operations.
