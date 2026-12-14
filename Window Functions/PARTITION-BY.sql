SELECT
	OrderID,
	OrderDate,
	SUM(Sales) OVER() AS [Total Sales]
FROM Sales.Orders

SELECT * FROM Sales.Orders

--ProductID based query
SELECT
	OrderID,
	ProductID,
	OrderDate,
	SUM(Sales) OVER(PARTITION BY ProductID) AS [Total Sales]
FROM Sales.Orders

--Each combinations of product and order status

SELECT
	OrderID,
	ProductID,
	OrderStatus,
	SUM(Sales) OVER(PARTITION BY ProductID, OrderStatus) AS [Total Sales(Status)], --based on product and order stat
	SUM(Sales) OVER(PARTITION BY ProductID) AS [Total Sales(Product)]
FROM Sales.Orders