# Task 4: Advanced SQL Queries, CTEs & Window Functions

## Project Overview

This task focuses on writing advanced analytical SQL queries to solve business intelligence problems using Common Table Expressions (CTEs), Window Functions, Joins, Subqueries, and Aggregations.

The queries are implemented using the existing **SaaS Management System** database created in Task 3.

## Technologies Used

- Database: MySQL 8.0
- Query Language: SQL
- Environment: MySQL Command Line Client
- Version Control: GitHub

## Database Information

**Database Name:** `saas_management`

The database contains the following tables:

| Table Name | Description |
|---|---|
| tenants | Stores tenant information |
| users | Stores user details |
| user_profiles | Stores user profile information |
| roles | Stores available user roles |
| user_roles | Manages user-role relationships |
| projects | Stores project details |
| tasks | Stores project task information |
| subscriptions | Stores tenant subscription details |

## SQL Concepts Implemented

### 1. Common Table Expressions (CTEs)

- WITH clause
- Multiple CTEs
- Recursive CTEs
- Multi-step analytical queries

### 2. Window Functions

- ROW_NUMBER() – Assigns sequential numbers to records.
- RANK() – Assigns rankings with gaps for tied values.
- DENSE_RANK() – Assigns rankings without gaps.
- LAG() – Retrieves values from the previous row.
- LEAD() – Retrieves values from the next row.
- Running Totals – Calculates cumulative values using OVER() and PARTITION BY.

### 3. Joins

- INNER JOIN
- LEFT JOIN
- FULL OUTER JOIN equivalent using LEFT JOIN, RIGHT JOIN, and UNION.

**Note:** MySQL 8.0 does not directly support FULL OUTER JOIN. Therefore, its equivalent is implemented using UNION.

### 4. Subqueries and Aggregations

- Nested subqueries
- COUNT()
- SUM()
- AVG()
- GROUP BY
- HAVING
- CASE statements

## Implemented Business Intelligence Queries

The project includes 14 analytical SQL queries:

| Query | Business Question | Concept |
|---|---|---|
| 1 | Find total and completed tasks in each project. | CTE and Aggregation |
| 2 | Identify tenants having more than one project. | Multiple CTEs |
| 3 | Display tenant-project-task hierarchy. | Recursive CTE |
| 4 | Assign sequential numbers to tasks within each project. | ROW_NUMBER() |
| 5 | Rank projects based on total tasks. | RANK() |
| 6 | Rank users based on assigned tasks. | DENSE_RANK() |
| 7 | Compare task due dates with previous tasks. | LAG() |
| 8 | Identify upcoming task due dates. | LEAD() |
| 9 | Calculate cumulative tasks within projects. | Running Total |
| 10 | Display task, user, project, and tenant details. | INNER JOIN |
| 11 | Identify all users, including those without assigned tasks. | LEFT JOIN |
| 12 | Display matching and unmatched projects and tasks. | FULL OUTER JOIN Equivalent |
| 13 | Find projects having more tasks than the average. | Subquery and Aggregation |
| 14 | Analyze subscription amounts and project counts by tenant. | Multi-table JOIN and Aggregation |

## Execution Instructions

1. Open MySQL 8.0 Command Line Client.
2. Select the database:

```sql
USE saas_management;
```

3. Execute the queries from the `queries.sql` file.
4. Verify the output of each query.
5. Compare the results with the expected outputs documented in the SQL script.

## Expected Outcomes

- Perform advanced data analysis using SQL.
- Understand and implement CTEs and recursive queries.
- Apply window functions for ranking and analytical operations.
- Retrieve information using different types of joins.
- Analyze project performance and employee task allocation.
- Generate useful business insights from relational database records.

## Project Structure

```text
Advanced_SQL_Task/
│
├── queries.sql
└── README.md
```
## Conclusion

This task demonstrates the practical implementation of advanced SQL concepts using a SaaS Management System database. The analytical queries help retrieve meaningful business insights related to tenant management, project performance, task allocation, and subscription analysis.

The implementation improves understanding of advanced SQL operations and their applications in real-world business intelligence systems.