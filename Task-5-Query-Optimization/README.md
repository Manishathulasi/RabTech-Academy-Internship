
# Task 5 - Query Index Tuning, Execution Plans & ACID Transactions

## Overview

This task focuses on database query optimization, indexing techniques, execution plan analysis, and ACID transactions using MySQL 8.0.

## Technologies Used

- MySQL 8.0
- SQL
- InnoDB Storage Engine
- EXPLAIN ANALYZE

## Files Included

1. data_generation.sql - Generates 50,000 simulated records.
2. before_indexing.sql - Analyzes queries before indexing.
3. indexing.sql - Creates B-tree, Composite, and conditional indexes.
4. after_indexing.sql - Analyzes queries after indexing.
5. transaction_scripts.sql - Implements ACID transactions.
6. optimization_report.md - Documents query optimization and results.

## Implementation

- Generated 50,000 benchmark records.
- Analyzed queries using EXPLAIN ANALYZE.
- Created B-tree indexes.
- Created Composite indexes.
- Demonstrated conditional indexing using a generated column.
- Compared query execution plans.
- Implemented COMMIT and ROLLBACK.
- Demonstrated row locking using SELECT FOR UPDATE.

## Expected Outcome

Improved query access paths, execution plan analysis, and safe database transactions.

## Database

saas_management

## Conclusion

The project demonstrates practical database performance optimization and transaction management using MySQL.
