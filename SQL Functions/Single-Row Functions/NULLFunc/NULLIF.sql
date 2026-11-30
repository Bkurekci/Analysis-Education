SELECT
	OrderID,
	Sales,
	Quantity,
	NULLIF(Quantity, 0) AS [Zero Sit. Flag],
	Sales / NULLIF(Quantity, 0) AS [Sales Price]
FROM Sales.Orders