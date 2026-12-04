-- 3) What are the top 05 product category 
-- by Revenue in terms of percentage?

use amazon;
 
SELECT 
    category,
    ROUND(SUM(amount) / (SELECT 
                    SUM(amount)
                FROM
                    amazon_sales) * 100,
            2) AS Revenue_Percentage
FROM
    amazon_sales
GROUP BY category
ORDER BY Revenue_Percentage DESC
LIMIT 5;