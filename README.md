![SQL Server](https://img.shields.io/badge/SQL%20Server-T--SQL-red)
![Modules](https://img.shields.io/badge/Modules-12%2F12-blue)
![Database](https://img.shields.io/badge/Database-AdventureWorks2017-green)

# SQL Server Portfolio

Business-oriented T-SQL exercises developed using Microsoft's AdventureWorks2017 sample database, from relational querying to analytical SQL, reusable database objects and performance tuning.

## Learning roadmap

| Module | Topic | Status |
|---|---|---|
| 01 | [SQL Fundamentals](AdventureWorks2017/01_SQL_Fundamentals/) | Published |
| 02 | [SQL Functions](AdventureWorks2017/02_SQL_Functions/) | Published |
| 03 | [SQL JOINs](AdventureWorks2017/03_SQL_Joins/) | Published |
| 04 | [Grouping and Aggregation](AdventureWorks2017/04_Grouping_and_Aggregation/) | Published |
| 05 | [Subqueries](AdventureWorks2017/05_Subqueries/) | Published |
| 06 | [Common Table Expressions](AdventureWorks2017/06_CTEs/) | Published |
| 07 | [Window Functions](AdventureWorks2017/07_Window_Functions/) | Published |
| 08 | [Views](AdventureWorks2017/08_Views/) | Published |
| 09 | [Stored Procedures](AdventureWorks2017/09_Stored_Procedures/) | Published |
| 10 | [Indexes](AdventureWorks2017/10_Indexes/) | Published |
| 11 | [Query Performance](AdventureWorks2017/11_Query_Performance/) | Published |
| 12 | [SQL Challenges](AdventureWorks2017/12_SQL_Challenges/) | Published |

## Featured SQL challenges

- [Advanced customer sales performance report](AdventureWorks2017/12_SQL_Challenges/module_12.sql): CTEs, DENSE_RANK, conditional categorization and SARGable date filters.
- [Execution plan and query tuning](AdventureWorks2017/11_Query_Performance/module_11.sql): logical reads, index seeks/scans, key lookups and measured comparisons.
- [Reusable stored procedures](AdventureWorks2017/09_Stored_Procedures/module_09.sql): parameters, output values and transactions.

See [recorded performance observations](performance-benchmarks/README.md) and the [database setup and execution guide](AdventureWorks2017/README.md).

## Skills

T-SQL, SQL Server, relational data querying, aggregation, window functions, CTEs, views, stored procedures, indexes and query performance.

## Validation and scope

All 12 modules are published. These are learning exercises, not production migrations. The scripts that alter objects or data should be executed in a disposable AdventureWorks2017 database, preferably exercise by exercise. Recorded results are historical. Structural checks verify module organization and database selection. The SQL Server CI job restores a fresh official AdventureWorks2017 database for each module and reports execution failures. On 17 December 2026, all 12 modules completed against separate restored AdventureWorks2017 databases in SQL Server 2022. [Verified workflow run](https://github.com/LucasDutraMendes/SQL/actions/runs/50140095351). The recorded performance benchmarks remain historical; execution success does not independently validate each query's business semantics.

```bash
python -m unittest discover -s tests -p 'check_*.py' -v
# Optional with Docker: runs against an isolated, disposable SQL Server container
bash tests/run_sql_server.sh
```

Database source: [Microsoft AdventureWorks sample backups](https://learn.microsoft.com/en-us/sql/samples/adventureworks-install-configure). Refer to the originating distribution for its license terms; the backup is not copied into this repository.

## Author

Lucas Dutra Mendes
