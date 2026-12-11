USE SalesDB
SELECT
	SUM(sales) AS [Total Sales]
FROM Sales.Orders

--Find the total sales for each product
SELECT
	ProductID,
	OrderID,
	OrderDate,
	SUM(Sales) AS [Total Sales per Product]
FROM Sales.Orders
GROUP BY ProductID

--Find the total sales for each product additionally provide details such order id, order date
SELECT
	ProductID,
	OrderID,
	OrderDate,
	SUM(Sales) AS [Total Sales per Product]
FROM Sales.Orders
GROUP BY 
	ProductID,
	OrderDate,
	OrderID
--The “Group by” clause might not be enough to provide exactly the level of detail we want from the table; that’s why we use window functions
SELECT
	ProductID,
	OrderID,
	OrderDate,
	SUM(Sales) OVER(PARTITION BY ProductID) [Total Sales per Product]
FROM Sales.Orders