/*Business Context
A video platform stores engagement metrics (views and likes) for creator uploads. 
The recommendation team wants to surface breakout videos that have meaningful reach and an unusually high like-to-view engagement rate.*/

-- Write your query for: 774. Videos With High Like To View Ratio | @YouTube
with videos_ratio as(
    select video_id, 
    creator_name, 
    views,
    (likes * 100.0 / views) as like_rate_pct
    from videos
    where views >=1000
)

select video_id,
creator_name,
views,
round(like_rate_pct, 2) as like_rate_pct
from videos_ratio where like_rate_pct >= 5
order by like_rate_pct desc, video_id
