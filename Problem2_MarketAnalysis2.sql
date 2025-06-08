# Write your MySQL query statement below
with cte as (
select  order_date, seller_id ,
dense_rank() over(partition by seller_id order by order_date) as rnk,
i.item_brand
from Orders o 
left join items i on o.item_id=i.item_id
order by seller_id, order_date)

select 
u.user_id as seller_id,
case when c.item_brand = u.favorite_brand then 'yes' else 'no' end as 2nd_item_fav_brand
from users u 
left join cte c on c.seller_id=u.user_id and c.rnk = 2
