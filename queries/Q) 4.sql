-- 4) Cancelled orders by Top 5 category

USE amazon;

SELECT 
    category, COUNT(*) AS Total_Cancelled_Orders
FROM
    amazon_sales
WHERE
    status = 'Cancelled'
GROUP BY category
ORDER BY Total_Cancelled_Orders DESC
LIMIT 5;