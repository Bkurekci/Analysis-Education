SELECT 
	*,
	CASE
		WHEN score > 500 THEN 'High'
		WHEN score <= 500 AND score > 0 THEN 'Medium'
		ELSE 'Low'
	END AS Scores
FROM Customers