# TASK 4: Advanced SQL Queries, CTEs & Window Functions
# Project: SaaS Management System
# Database: saas_management
# MySQL Version: 8.0
USE saas_management;

-- =====================================================
-- QUERY 1: CTE WITH AGGREGATION
-- Business Question:
-- Find the total number of tasks and completed tasks
-- in each project.
-- Concepts: CTE, COUNT(), SUM(), CASE, GROUP BY
-- =====================================================
WITH ProjectTaskSummary AS
(
    SELECT
        project_id,
        COUNT(*) AS total_tasks,
        SUM(CASE WHEN status = 'done' THEN 1 ELSE 0 END)
        AS completed_tasks
    FROM tasks
    GROUP BY project_id
)
SELECT
    p.project_name,
    pts.total_tasks,
    pts.completed_tasks
FROM ProjectTaskSummary pts
INNER JOIN projects p
ON pts.project_id = p.project_id
ORDER BY p.project_id;


-- Expected Output:
-- Website Development  | 3 | 1
-- Mobile Application   | 2 | 0
-- Billing System       | 2 | 1
-- Employee Portal      | 1 | 1


-- =====================================================
-- QUERY 2: MULTIPLE-STEP CTE
-- Business Question:
-- Identify tenants having more than one project
-- and calculate their total number of tasks.
-- Concepts: Multiple CTEs, JOIN, GROUP BY, HAVING
-- =====================================================

WITH TenantProjectCount AS
(
    SELECT
        tenant_id,
        COUNT(*) AS total_projects
    FROM projects
    GROUP BY tenant_id
),
TenantTaskCount AS
(
    SELECT
        p.tenant_id,
        COUNT(t.task_id) AS total_tasks
    FROM projects p
    LEFT JOIN tasks t
    ON p.project_id = t.project_id
    GROUP BY p.tenant_id
)
SELECT
    tn.tenant_name,
    tpc.total_projects,
    ttc.total_tasks
FROM tenants tn
INNER JOIN TenantProjectCount tpc
ON tn.tenant_id = tpc.tenant_id
INNER JOIN TenantTaskCount ttc
ON tn.tenant_id = ttc.tenant_id
WHERE tpc.total_projects > 1;


-- Expected Output:
-- Tech Solutions | 2 | 5


-- =====================================================
-- QUERY 3: RECURSIVE CTE
-- Business Question:
-- Display the hierarchical structure of the SaaS
-- system, showing tenants, their projects and tasks.
-- Concepts: Recursive CTE, WITH RECURSIVE, UNION ALL
-- =====================================================

WITH RECURSIVE nodes AS
(
    SELECT
        CONCAT('T-', tenant_id) AS node_key,
        NULL AS parent_key,
        tenant_name AS node_name,
        'Tenant' AS node_type
    FROM tenants

    UNION ALL

    SELECT
        CONCAT('P-', project_id),
        CONCAT('T-', tenant_id),
        project_name,
        'Project'
    FROM projects

    UNION ALL

    SELECT
        CONCAT('K-', task_id),
        CONCAT('P-', project_id),
        task_title,
        'Task'
    FROM tasks
),
project_hierarchy AS
(
    SELECT
        node_key,
        parent_key,
        node_name,
        node_type,
        0 AS hierarchy_level,
        CAST(node_name AS CHAR(1000)) AS hierarchy_path
    FROM nodes
    WHERE parent_key IS NULL

    UNION ALL

    SELECT
        n.node_key,
        n.parent_key,
        n.node_name,
        n.node_type,
        ph.hierarchy_level + 1,
        CAST(CONCAT(ph.hierarchy_path, ' -> ', n.node_name)
        AS CHAR(1000))
    FROM nodes n
    INNER JOIN project_hierarchy ph
    ON n.parent_key = ph.node_key
)
SELECT
    node_name,
    node_type,
    hierarchy_level,
    hierarchy_path
FROM project_hierarchy
ORDER BY hierarchy_path;


-- Expected Output:
-- Hierarchical records showing:
-- Tenant -> Project -> Task
-- Total records: 18
-- 3 tenants + 4 projects + 8 tasks


-- =====================================================
-- QUERY 4: ROW_NUMBER()
-- Business Question:
-- Assign a unique sequential number to every task
-- within each project based on task ID.
-- Concepts: ROW_NUMBER(), PARTITION BY, ORDER BY
-- =====================================================

SELECT
    p.project_name,
    t.task_title,
    t.status,
    ROW_NUMBER() OVER
    (
        PARTITION BY t.project_id
        ORDER BY t.task_id
    ) AS task_number
FROM tasks t
INNER JOIN projects p
ON t.project_id = p.project_id;


-- Expected Output:
-- Each project's tasks receive sequential numbers.
-- Website Development: 1, 2, 3
-- Mobile Application:  1, 2
-- Billing System:      1, 2
-- Employee Portal:     1


-- =====================================================
-- QUERY 5: RANK()
-- Business Question:
-- Rank projects according to their total number
-- of tasks assigned.
-- Concepts: RANK(), GROUP BY, CTE
-- =====================================================

WITH ProjectCounts AS
(
    SELECT
        p.project_id,
        p.project_name,
        COUNT(t.task_id) AS total_tasks
    FROM projects p
    LEFT JOIN tasks t
    ON p.project_id = t.project_id
    GROUP BY p.project_id, p.project_name
)
SELECT
    project_name,
    total_tasks,
    RANK() OVER
    (
        ORDER BY total_tasks DESC
    ) AS project_rank
FROM ProjectCounts;


-- Expected Output:
-- Website Development | 3 | 1
-- Mobile Application  | 2 | 2
-- Billing System      | 2 | 2
-- Employee Portal     | 1 | 4


-- =====================================================
-- QUERY 6: DENSE_RANK()
-- Business Question:
-- Rank users according to the number of tasks
-- assigned to them.
-- Concepts: DENSE_RANK(), LEFT JOIN, GROUP BY
-- =====================================================

WITH UserTaskCount AS
(
    SELECT
        u.user_id,
        u.user_name,
        COUNT(t.task_id) AS total_tasks
    FROM users u
    LEFT JOIN tasks t
    ON u.user_id = t.assigned_to
    GROUP BY u.user_id, u.user_name
)
SELECT
    user_name,
    total_tasks,
    DENSE_RANK() OVER
    (
        ORDER BY total_tasks DESC
    ) AS user_rank
FROM UserTaskCount;


-- Expected Output:
-- Arun    | 3 | 1
-- Priya   | 2 | 2
-- Karthik | 1 | 3
-- Divya   | 1 | 3
-- Rahul   | 1 | 3
-- Sneha   | 0 | 4


-- =====================================================
-- QUERY 7: LAG()
-- Business Question:
-- Compare each task's due date with the previous
-- task's due date within the same project.
-- Concepts: LAG(), PARTITION BY, ORDER BY
-- =====================================================

SELECT
    p.project_name,
    t.task_title,
    t.due_date,
    LAG(t.due_date) OVER
    (
        PARTITION BY t.project_id
        ORDER BY t.task_id
    ) AS previous_task_due_date
FROM tasks t
INNER JOIN projects p
ON t.project_id = p.project_id;


-- Expected Output:
-- First task in each project has NULL as previous date.
-- Remaining tasks display the previous task's due date.


-- =====================================================
-- QUERY 8: LEAD()
-- Business Question:
-- Identify the next task's due date within each
-- project to help track upcoming deadlines.
-- Concepts: LEAD(), PARTITION BY, ORDER BY
-- =====================================================

SELECT
    p.project_name,
    t.task_title,
    t.due_date,
    LEAD(t.due_date) OVER
    (
        PARTITION BY t.project_id
        ORDER BY t.task_id
    ) AS next_task_due_date
FROM tasks t
INNER JOIN projects p
ON t.project_id = p.project_id;


-- Expected Output:
-- Last task in each project has NULL as next date.
-- Other tasks display the next task's due date.


-- =====================================================
-- QUERY 9: RUNNING TOTAL
-- Business Question:
-- Calculate the cumulative number of tasks
-- within each project.
-- Concepts: SUM() OVER(), PARTITION BY,
-- ORDER BY, ROWS BETWEEN
-- =====================================================

SELECT
    p.project_name,
    t.task_title,
    t.task_id,
    COUNT(*) OVER
    (
        PARTITION BY t.project_id
        ORDER BY t.task_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total
FROM tasks t
INNER JOIN projects p
ON t.project_id = p.project_id
ORDER BY t.project_id, t.task_id;


-- Expected Output:
-- Website Development: 1, 2, 3
-- Mobile Application:  1, 2
-- Billing System:      1, 2
-- Employee Portal:     1


-- =====================================================
-- QUERY 10: INNER JOIN WITH MULTIPLE TABLES
-- Business Question:
-- Display task details along with the assigned
-- user's name, project name and tenant name.
-- Concepts: INNER JOIN, Multi-table JOIN
-- =====================================================

SELECT
    t.task_id,
    t.task_title,
    u.user_name,
    p.project_name,
    tn.tenant_name,
    t.status
FROM tasks t
INNER JOIN users u
ON t.assigned_to = u.user_id
INNER JOIN projects p
ON t.project_id = p.project_id
INNER JOIN tenants tn
ON p.tenant_id = tn.tenant_id
ORDER BY t.task_id;


-- Expected Output:
-- 8 rows containing task, user, project and tenant details.


-- =====================================================
-- QUERY 11: LEFT JOIN
-- Business Question:
-- Find all users, including those who have
-- not been assigned any tasks.
-- Concepts: LEFT JOIN, COUNT(), GROUP BY
-- =====================================================

SELECT
    u.user_id,
    u.user_name,
    u.email,
    COUNT(t.task_id) AS assigned_tasks
FROM users u
LEFT JOIN tasks t
ON u.user_id = t.assigned_to
GROUP BY u.user_id, u.user_name, u.email
ORDER BY u.user_id;


-- Expected Output:
-- Arun    | 3
-- Priya   | 2
-- Karthik | 1
-- Divya   | 1
-- Rahul   | 1
-- Sneha   | 0


-- =====================================================
-- QUERY 12: FULL OUTER JOIN EQUIVALENT
-- Business Question:
-- Display all projects and their tasks, including
-- projects without tasks and tasks without projects.
-- Concepts: LEFT JOIN, RIGHT JOIN, UNION
--
-- Note:
-- MySQL does not directly support FULL OUTER JOIN.
-- UNION of LEFT JOIN and RIGHT JOIN provides
-- the equivalent result.
-- =====================================================

SELECT
    p.project_id,
    p.project_name,
    t.task_id,
    t.task_title
FROM projects p
LEFT JOIN tasks t
ON p.project_id = t.project_id

UNION

SELECT
    p.project_id,
    p.project_name,
    t.task_id,
    t.task_title
FROM projects p
RIGHT JOIN tasks t
ON p.project_id = t.project_id;


-- Expected Output:
-- 8 matching project-task records.
-- Unmatched projects or tasks would also be included.


-- =====================================================
-- QUERY 13: SUBQUERY
-- Business Question:
-- Find projects having more tasks than the
-- average number of tasks per project.
-- Concepts: Subquery, AVG(), COUNT(), GROUP BY,
-- HAVING
-- =====================================================

SELECT
    p.project_name,
    COUNT(t.task_id) AS total_tasks
FROM projects p
LEFT JOIN tasks t
ON p.project_id = t.project_id
GROUP BY p.project_id, p.project_name
HAVING COUNT(t.task_id) >
(
    SELECT AVG(task_count)
    FROM
    (
        SELECT COUNT(task_id) AS task_count
        FROM tasks
        GROUP BY project_id
    ) AS ProjectAverage
);


-- Expected Output:
-- Website Development | 3
-- Average tasks per project = 2


-- =====================================================
-- QUERY 14: BUSINESS INTELLIGENCE ANALYSIS
-- Business Question:
-- Analyze subscription revenue and project count
-- for each tenant.
-- Concepts: JOIN, LEFT JOIN, SUM(), COUNT(),
-- GROUP BY, Aggregation
-- =====================================================

SELECT
    tn.tenant_name,
    s.plan_name,
    s.status AS subscription_status,
    s.amount AS subscription_amount,
    COUNT(DISTINCT p.project_id) AS total_projects
FROM tenants tn
INNER JOIN subscriptions s
ON tn.tenant_id = s.tenant_id
LEFT JOIN projects p
ON tn.tenant_id = p.tenant_id
GROUP BY
    tn.tenant_id,
    tn.tenant_name,
    s.plan_name,
    s.status,
    s.amount
ORDER BY s.amount DESC;


-- Expected Output:
-- Tech Solutions | Premium  | active  | 9999.00 | 2
-- Smart Services | Standard | active  | 4999.00 | 1
-- Digital World  | Basic    | expired | 1999.00 | 1


-- =====================================================
-- END OF TASK 4
-- Advanced SQL Queries, CTEs & Window Functions
-- Total Queries: 14
-- =====================================================