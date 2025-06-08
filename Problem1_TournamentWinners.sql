# Write your MySQL query statement below
with cte as
(select player_id,sum(score) as score
 from 
(select first_player as 'player_id',
first_score as 'score'
from Matches
union all 
select second_player as 'player_id',
second_score as 'score'
from Matches
 ) A
 group by player_id)

select group_id,player_id
from 
( select distinct p.group_id, c.player_id, 
score,
dense_rank() over (partition by p.group_id order by c.score desc, c. player_id ) as rnk
from players p
left join cte c on p.player_id=c.player_id) A
where rnk=1;
