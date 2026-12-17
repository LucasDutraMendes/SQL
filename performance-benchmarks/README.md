# Recorded query performance observations

Source: [Module 11](../AdventureWorks2017/11_Query_Performance/module_11.sql). These are observations recorded during the original exercises, not fresh benchmarks.

| Exercise | Scenario | Logical reads | CPU | Elapsed |
|---|---|---:|---:|---:|
| 1 | Orders for customer 11000 | 11 | 0 ms | 16 ms |
| 3 | Orders dated from 2013-01-01 | 689 | 31 ms | 100 ms |
| 5 | Covering query comparison | 2 | 0 ms | 4 ms |

Only compare queries returning equivalent results. Cache, data volume, indexes and server configuration affect execution times. Reproduce with actual execution plans and STATISTICS IO/TIME on a freshly restored database.
