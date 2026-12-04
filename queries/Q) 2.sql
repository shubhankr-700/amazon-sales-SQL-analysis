-- 2) What are the top 10 category by units sold?

use amazon;

SELECT 
    category, SUM(qty) AS Total_unit_sold
FROM
    amazon_sales
    WHERE
    status <> 'Cancelled'
GROUP BY category
ORDER BY Total_unit_sold DESC
LIMIT 10;