
USE AdventureWorks2022;
GO

-- 1. Top 10 Products by Price
SELECT TOP 10 *
FROM Production.Product
ORDER BY ListPrice DESC;
GO

-- 2. Sales Greater Than 3000
SELECT
    p.Name AS ProductName,
    sod.LineTotal AS Sales
FROM Production.Product AS p
JOIN Sales.SalesOrderDetail AS sod
    ON p.ProductID = sod.ProductID
WHERE sod.LineTotal > 3000
ORDER BY sod.LineTotal DESC;
GO

-- 3. Products With Price Greater Than 3000
SELECT Name, ListPrice
FROM Production.Product
WHERE ListPrice > 3000
ORDER BY ListPrice DESC;
GO

-- 4. Sales Statistics Per Product
SELECT
    ProductID,
    SUM(LineTotal) AS TotalSales,
    COUNT(*) AS NumberOfSales,
    AVG(LineTotal) AS AverageSale
FROM Sales.SalesOrderDetail
GROUP BY ProductID
ORDER BY TotalSales DESC;
GO

-- 5. Product Names And Total Sales
SELECT
    p.Name AS ProductName,
    SUM(sod.LineTotal) AS TotalSales
FROM Production.Product AS p
JOIN Sales.SalesOrderDetail AS sod
    ON p.ProductID = sod.ProductID
GROUP BY p.ProductID, p.Name
ORDER BY TotalSales DESC;
GO

-- 6. Monthly Sales Analysis
SELECT
    YEAR(OrderDate) AS SalesYear,
    MONTH(OrderDate) AS SalesMonth,
    SUM(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY SalesYear, SalesMonth;
GO

-- 7. Sales Category
SELECT
    ProductID,
    SUM(LineTotal) AS TotalSales,
    CASE
        WHEN SUM(LineTotal) >= 100000 THEN 'High'
        WHEN SUM(LineTotal) >= 50000 THEN 'Medium'
        ELSE 'Low'
    END AS SalesCategory
FROM Sales.SalesOrderDetail
GROUP BY ProductID;
GO

-- 8. Rank Products By Sales
SELECT
    ProductID,
    TotalSales,
    RANK() OVER (ORDER BY TotalSales DESC) AS SalesRank
FROM (
    SELECT
        ProductID,
        SUM(LineTotal) AS TotalSales
    FROM Sales.SalesOrderDetail
    GROUP BY ProductID
) AS ProductSales;
GO
