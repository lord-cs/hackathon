SELECT 
    Category,
    SUM(CAST([Quantity-in-stock] AS INT)) * 100.0 / SUM(SUM(CAST([Quantity-in-stock] AS INT))) OVER () AS StockPercentage
FROM dataofbanggood
GROUP BY Category
ORDER BY StockPercentage DESC;
