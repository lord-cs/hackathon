SELECT Category,
       AVG(CAST(Rating AS FLOAT)) AS [Average Rating]
FROM dataofbanggood
GROUP BY Category;
