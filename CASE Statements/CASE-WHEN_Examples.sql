SELECT
	SUM(Sales) AS total,
	SalesStates
FROM(
SELECT
	OrderID,
	Sales,
	CASE
		WHEN Sales > 50 THEN 'HIGH'
		WHEN Sales > 20 THEN 'MEDIUM'
		ELSE 'LOW'
	END SalesStates
FROM Sales.Orders
)t
GROUP BY SalesStates
ORDER BY total DESC 


--Retrive employee details with gender displayed as full text

SELECT
	EmployeeID,
	FirstName + ' ' + COALESCE(LastName, '') AS [Employee Name],
	Gender,
	CASE
		WHEN Gender = 'M' THEN 'Male'
		WHEN Gender = 'F' THEN 'Female'
		ELSE 'Unknown'
	END AS Genders
FROM Sales.Employees

--Retrieve employee details with abbreviated county code 

SELECT
	CustomerID,
	FirstName + ' ' + COALESCE(LastName, '') AS [Customer Name],
	Country,
	CASE Country -- we can use the quick form 
		WHEN 'Germany' THEN 'DE'
		WHEN 'USA' THEN 'US'
		ELSE 'Unknown'
	END AS CountyCode
FROM Sales.Customers

SELECT DISTINCT Country --to see how many countries are in the data
FROM Sales.Customers