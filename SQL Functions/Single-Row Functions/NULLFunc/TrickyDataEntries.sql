CREATE TABLE dummy (
	id INT NOT NULL,
	variable VARCHAR(10) NULL
)

INSERT INTO dummy(id, variable)
VALUES
	(1, 'A'),
	(2, ''),
	(3, NULL),
	(4, '  ');

SELECT
	id,
	variable,
	DATALENGTH(variable) AS DataLen,
	TRIM(variable) Policy1,
	DATALENGTH(TRIM(variable)) AS DataLen1, --best for the data cleaning
	NULLIF(TRIM(variable), '') Policy2,
	COALESCE(NULLIF(TRIM(variable), ''), 'Unknown') Policy3 --the best for the reports
FROM dummy
