SELECT
	OrderID,
	ProductID,
	CustomerID,
	OrderStatus,
	SUM(Sales) OVER(PARTITION BY OrderStatus) AS TotalSales
FROM Sales.Orders
WHERE ProductID IN (101, 102)

--Rank customers based on their total sales

SELECT
	CustomerID,
	SUM(Sales) AS TotalSales,
	RANK() OVER(ORDER BY SUM(Sales) DESC) AS Ranks
FROM Sales.Orders
GROUP BY CustomerID