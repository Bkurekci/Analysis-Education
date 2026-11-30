SELECT
    c.CustomerID,
    c.FirstName,
    COALESCE(SUM(Sales), 0) AS TotalSales,
    COUNT(o.CustomerID) AS TotalOrders
FROM Sales.Customers AS c
LEFT JOIN Sales.Orders AS o
ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.FirstName
ORDER BY TotalSales DESC

SELECT * FROM Sales.Orders
SELECT * FROM Sales.Customers

SELECT
    o.OrderID,
    COALESCE(c.LastName, c.FirstName) AS CustomerName,
    COALESCE(NULLIF(TRIM(o.BillAddress), ''), o.ShipAddress, 'Unknown') AS InvoiceAddress,
    DATALENGTH(NULLIF(TRIM(o.ShipAddress), '')) AS leng,
    NULLIF(TRIM(o.ShipAddress), '')
FROM Sales.Orders AS o
LEFT JOIN Sales.Customers AS c
ON o.CustomerID = c.CustomerID
ORDER BY o.OrderID