--Find the total sales across all orders
--And the total sales for each product
--Additionally provide details such order id, order date
SELECT
	OrderID,
	OrderDate,
	Sales,
	SUM(Sales) OVER() AS TotalSales,
	SUM(Sales) OVER(PARTITION BY ProductID) AS TotalSalesByProduct
FROM Sales.Orders

--Find the percentage contribution of each product's sales to the total sales

SELECT
	OrderID,
	ProductID,
	Sales,
	SUM(Sales) OVER() AS TotalSales,
	ROUND(CAST(SUM(Sales) OVER(PARTITION BY ProductID) AS FLOAT) / SUM(Sales) OVER() * 100, 2) AS PercentageOfTotal
FROM Sales.Orders