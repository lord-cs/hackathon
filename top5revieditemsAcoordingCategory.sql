SELECT Category, Title, Reviews
FROM (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY Category ORDER BY Reviews DESC) AS rn
    FROM dataofbanggood
) AS t
WHERE rn <= 5
ORDER BY Category, Reviews DESC;
