-- 5) Top 5 Category wise sales in West Bengal

USE amazon;
 
SELECT 
    category, SUM(amount) AS Total_Sales_in_West_Bengal
FROM
    amazon_sales
WHERE
    ship_state = 'WEST BENGAL'
        AND status <> 'Cancelled'
GROUP BY category
ORDER BY Total_Sales_in_West_Bengal DESC
LIMIT 5;