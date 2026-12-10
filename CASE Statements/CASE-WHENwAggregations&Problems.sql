--Find the Average scores of customers and treat NULLs as 0
--Additionally provide details such CustomerID and LastName
SELECT
	CustomerID,
	COALESCE(LastName, 'Unknown') LastNames,
	Score,
	AVG(Score) OVER() AvgScoresNonClean,
	CASE
			WHEN Score IS NULL THEN 0
			ELSE Score
	END CleanScores,
	AVG(CASE
			WHEN Score IS NULL THEN 0
			ELSE Score
		END ) OVER() AverageScores
FROM Sales.Customers

--Count how many times each customer has made an order with sales greater than 30.

SELECT
	CustomerID,
	SUM(
		CASE
			WHEN Sales > 30 THEN 1
			ELSE 0
		END) AS TotalHighSales,
	COUNT(Sales) TotalSales
FROM Sales.Orders
GROUP BY CustomerID
ORDER BY CustomerID

SELECT
	CustomerID,
	SUM(Sales)
FROM Sales.Orders
GROUP BY CustomerID

Select *
FROM Sales.Orders o
INNER JOIN Sales.Products p
ON o.ProductID = p.ProductID

SELECT
    p.Product,
	SUM(Quantity) TotalUnits,
	SUM(CASE
			WHEN OrderStatus = 'Delivered' THEN Quantity
			ELSE 0
		END) DeliveredUnits,
	SUM(CASE
			WHEN OrderStatus = 'Shipped' THEN Quantity
			Else 0
		END) OnTheWayUnits
FROM Sales.Orders o
INNER JOIN Sales.Products p
ON o.ProductID = p.ProductID
GROUP BY p.Product
