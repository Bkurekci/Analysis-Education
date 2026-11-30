SELECT
	CustomerID,
	FirstName + ' ' + COALESCE(LastName, '') AS [Full Name],
	Score
FROM Sales.Customers
WHERE Score IS NULL

SELECT *
FROM Sales.Customers
WHERE Score IS NOT NULL

SELECT 
	c.*,
	o.OrderID,
	o.CustomerID
FROM Sales.Customers AS c
LEFT JOIN Sales.Orders AS o
ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL