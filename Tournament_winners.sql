with master_table as 
(
    select 
        first_player as player
        , first_score as score
    from 
        Matches
    union all
    select 
        second_player as player
        , second_score as score
    from 
        Matches
)
, player_score_count as
(
    select 
        player
        , sum(score) as total_score
    from 
        master_table
    group by 1
)
, player_group_total as
(
select 
   pc.player as player_id
   , pc.total_score
   , p.group_id
from 
    player_score_count pc join Players p on pc.player = p.player_id
)
, player_group_ranking as
(
    select 
        player_id
        , group_id
        , row_number() over(partition by group_id order by total_score desc, player_id asc) as rownum
    from 
        player_group_total
)

select 
    player_id
    , group_id
from 
    player_group_ranking
where 
    rownum = 1