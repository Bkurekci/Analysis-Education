SELECT
    OrderID,
    o.CustomerID,
    Country,
    Sales,
    SUM(Sales) OVER (PARTITION BY Country) AS CountrySales,
    SUM(Sales) OVER () AS TotalSales
FROM Sales.Orders AS o
INNER JOIN Sales.Customers AS c
ON o.CustomerID = c.CustomerID
ORDER BY c.Country, o.OrderID DESC
