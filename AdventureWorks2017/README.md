# AdventureWorks2017

This section contains SQL exercises, projects, and business-oriented challenges developed using the **AdventureWorks2017** sample database for Microsoft SQL Server.

The learning path is structured progressively, starting with SQL fundamentals and advancing toward real-world Data Engineering scenarios.

---

# Prerequisites

This repository uses the **AdventureWorks2017** sample database provided by Microsoft.

Before running the SQL scripts, download and restore the database in SQL Server.

**Official Microsoft Documentation**

https://learn.microsoft.com/sql/samples/adventureworks-install-configure

**Official Download Repository**

https://github.com/microsoft/sql-server-samples

**Database File**

`AdventureWorks2017.bak`

---

## Running the scripts

1. Restore the official AdventureWorks2017 backup to a disposable SQL Server database.
2. Open the selected module in SSMS and select the restored database (not master).
3. Run one exercise at a time. For files containing `GO`, use an SSMS/sqlcmd-compatible client.
4. Modules 08–12 create or modify database objects. Review all statements before running them; use a fresh restored database for repeatable baseline measurements. Module 09 includes transaction demonstrations; intentional post-drop errors and committed changes are marked for manual execution.
5. Use actual execution plans and `SET STATISTICS IO, TIME ON` for performance comparisons. Results vary by environment and existing indexes.

# Modules

| Module | Description |
|---------|-------------|
| **01 - SQL Fundamentals** | Core SQL syntax including SELECT, FROM, WHERE, ORDER BY, TOP, DISTINCT, LIKE, BETWEEN, IN, and NULL filtering. |
| **02 - SQL Functions** | Common SQL Server functions including LEN, LEFT, RIGHT, SUBSTRING, UPPER, LOWER, CHARINDEX, ROUND, CEILING, FLOOR, ABS, GETDATE, YEAR, MONTH, DAY, DATEADD, DATEDIFF, EOMONTH, DATEFROMPARTS, CAST, CONVERT, ISNULL, and COALESCE. |
| **03 - SQL JOINs** | Combining data from multiple tables using INNER, LEFT, RIGHT, FULL, CROSS, and SELF JOIN. |
| **04 - Grouping and Aggregation** | Data aggregation using GROUP BY, HAVING, aggregate functions, and conditional logic with CASE. |
| **05 - Subqueries** | Scalar, correlated, and nested subqueries using IN, EXISTS, ANY, and ALL. |
| **06 - Common Table Expressions (CTEs)** | Organizing complex queries using Common Table Expressions, including recursive CTEs. |
| **07 - Window Functions** | Analytical functions such as ROW_NUMBER, RANK, DENSE_RANK, LAG, LEAD, and window aggregates. |
| **08 - Views** | Creating and managing reusable database views. |
| **09 - Stored Procedures** | Developing reusable stored procedures with parameters and execution logic. |
| **10 - Indexes** | Clustered and nonclustered indexes, execution plans, and indexing strategies. |
| **11 - Query Performance** | Query optimization, SARGability, execution plans, statistics, and performance tuning. |
| **12 - SQL Challenges** | Business-oriented SQL problems that integrate concepts from multiple modules and simulate real-world analytical scenarios. |

---

# Learning Goals

- Build strong SQL fundamentals.
- Write clean, readable, and maintainable SQL code.
- Develop analytical thinking through real business scenarios.
- Learn SQL Server best practices.
- Prepare for Data Engineering technical interviews.

---

# Technologies

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- AdventureWorks2017 Sample Database
