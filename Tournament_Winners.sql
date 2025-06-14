WITH cte AS (
  SELECT first_player AS player_id, first_score AS score FROM Matches
  UNION ALL
  SELECT second_player AS player_id, second_score AS score FROM Matches
),
cte2 AS (
    SELECT  p.player_id,  p.group_id, COALESCE(SUM(c.score), 0) AS total_score FROM Players p
    LEFT JOIN cte c ON p.player_id = c.player_id
    GROUP BY p.player_id, p.group_id
),
cte3 AS (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY group_id ORDER BY total_score DESC, player_id ASC
        ) AS rnk
  FROM cte2
)
SELECT group_id, player_id
FROM cte3
WHERE rnk = 1;