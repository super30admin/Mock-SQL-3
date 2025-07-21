# Write your MySQL query statement below
with users_fav_brand as 
(
    select 
        u.user_id
        , i.item_id as fav_brand_id
    from 
        Users u left join Items i on u.favorite_brand = i.item_brand
)
, ranked_orders as
(
    select
        seller_id
        , item_id
        , order_date
        , rank() over(partition by seller_id order by order_date) as rnk
    from 
        Orders
)
, second_orders as
(
    select
        seller_id
        , item_id
    from 
        ranked_orders
    where rnk = 2
)
, combinations_match as 
(
select 
    u.user_id
    , u.fav_brand_id
    , s.item_id
from
    users_fav_brand u left join second_orders s on u.user_id = s.seller_id
where u.fav_brand_id = s.item_id
)
select 
    u.user_id as seller_id
    , coalesce(case when c.fav_brand_id = c.item_id then 'yes' else null end, 'no') as 2nd_item_fav_brand
from 
    Users u left join combinations_match c on u.user_id = c.user_id