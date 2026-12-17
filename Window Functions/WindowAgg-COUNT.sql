--1. Overall Analysis
--Find the total number of orders 
--Additionally provide details such order id, order date
SELECT
	OrderID,
	OrderDate,
	COUNT(*) OVER() AS TotalOrders
FROM Sales.Orders

--2. Category Analysis
--Find the total orders for each customers
SELECT
	OrderID,
	OrderDate,
	CustomerID,
	COUNT(*) OVER(PARTITION BY CustomerID) AS TotalOrdersByCustomers
FROM Sales.Orders

--3. Quality Check: Identify NULLs
--Find the total number of customers
--Find the total number of scores for the customers
--Additionally provide all customer's details

SELECT
	CustomerID,
	FirstName + ' ' + COALESCE(LastName, '') AS CustomerNames,
	Country,
	Score,
	COUNT(CustomerID) OVER() AS TotalCustomers,
	COUNT(Score) OVER() AS TotalScores
FROM Sales.Customers

--4. Quality Check: Identify Duplicates
--Check whether the table 'orders' contains any duplicate rows
SELECT
	OrderID,
	COUNT(*) OVER(PARTITION BY OrderID) AS CheckPK
FROM Sales.Orders

--We can check the possible primary key columns with COUNT function and detect the primary key
SELECT *
FROM (
SELECT
	OrderID,
	COUNT(*) OVER(PARTITION BY OrderID) AS CheckPK
FROM Sales.OrdersArchive
)t WHERE CheckPK > 1