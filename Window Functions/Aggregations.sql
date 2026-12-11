--Aggregation functions - they return only a single value
--COUNT() - calculates the total number of rows
--SUM() - the total number of values in a spesific column
--AVG() - the average of the values in a specific column
--MAX() - finds the highest(value) number in a spesific column
--MIN() - finds the lowest nummber(value) in a spesific column

SELECT --since there is very little data, we can't see any difference
	order_id,
	COUNT(*) AS [Order Count],
	SUM(sales) AS [Total Sales],
	AVG(sales) AS [Average],
	MAX(sales) AS [Highest Sale],
	MIN(sales) AS [Lowest Sale]
FROM orders
GROUP BY order_id

--analyze the scores in customers table
SELECT --we can see more meaningful results in this table
	country,
	COUNT(*) AS [Customer count],
	SUM(score) AS [Total Score],
	AVG(score) AS [Average],
	MAX(score) AS [Highest Score],
	MIN(score) AS [Lowest Score]
FROM customers
GROUP BY country