'''
https://leetcode.com/problems/market-analysis-ii/description/
'''

WITH CTE AS (
    SELECT seller_id, item_id, RANK() OVER(PARTITION BY seller_id ORDER BY order_date) AS rnk 
    from Orders
),
ACTE AS (
    SELECT CTE.seller_id, Items.item_brand 
    FROM CTE
    JOIN Items ON CTE.item_id = Items.item_id 
    WHERE rnk = 2
)
SELECT Users.user_id AS seller_id, IF(Users.favorite_brand = ACTE.item_brand, 'yes', 'no') AS 2nd_item_fav_brand
FROM Users
LEFT JOIN ACTE ON Users.user_id = ACTE.seller_id