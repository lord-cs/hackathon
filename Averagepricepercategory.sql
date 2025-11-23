SELECT Category,
       AVG(CAST(Price AS FLOAT)) AS AveragePrice
FROM dataofbanggood
GROUP BY Category;
