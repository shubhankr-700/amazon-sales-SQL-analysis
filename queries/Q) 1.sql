-- 1) Which State generated the highest total revenue? (Top 5)

USE amazon;
SELECT 
    ship_state, SUM(Amount) AS Total_Revenue
FROM
    amazon_sales
WHERE
    status <> 'Cancelled'
GROUP BY ship_state
ORDER BY Total_Revenue DESC
LIMIT 5;