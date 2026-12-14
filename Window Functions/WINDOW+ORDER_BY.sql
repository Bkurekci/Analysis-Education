SELECT
	OrderID,
	ProductID,
	Sales,
	RANK() OVER(PARTITION BY ProductID ORDER BY Sales DESC) AS [Rank]
FROM Sales.Orders