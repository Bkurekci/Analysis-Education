SELECT
	OrderID,
	ProductID,
	OrderStatus,
	Sales,
	SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate 
	ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) TotalSales
FROM Sales.Orders

--Compact Frame
SELECT
	OrderID,
	ProductID,
	OrderStatus,
	Sales,
	SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate 
	ROWS 2 PRECEDING) AS TotalSales--ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) TotalSales

FROM Sales.Orders

--Default Frame
SELECT
	OrderID,
	ProductID,
	OrderStatus,
	Sales,
	SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate 
	ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) TotalSales
FROM Sales.Orders