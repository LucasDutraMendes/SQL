-- Run against an isolated AdventureWorks2017 OLTP sample.
SET NOCOUNT ON;
IF DB_NAME() <> N'AdventureWorks2017'
    THROW 50000, 'Wrong database: use a disposable AdventureWorks2017 copy.', 1;
IF OBJECT_ID(N'Sales.SalesOrderHeader', N'U') IS NULL
    THROW 50001, 'Expected SalesOrderHeader table is missing.', 1;
IF NOT EXISTS (SELECT 1 FROM Sales.SalesOrderHeader)
    THROW 50002, 'Sample has no sales orders.', 1;
IF EXISTS (
 SELECT 1 FROM Sales.SalesOrderHeader AS h
 LEFT JOIN Sales.Customer AS c ON c.CustomerID = h.CustomerID
 WHERE c.CustomerID IS NULL
)
    THROW 50003, 'A sales order has no matching customer.', 1;
SELECT COUNT_BIG(*) AS sample_sales_orders FROM Sales.SalesOrderHeader;
