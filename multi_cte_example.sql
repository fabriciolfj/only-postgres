explain with plays_cte as materialized (
	select
		s.title,
		s.duration,
		p.play_duration,
		p.user_id
	from streaming.plays p
	join streaming.songs s on p.song_id = s.id
	where p.play_start_time::DATE between '2024-09-15' and '2024-09-16'
	 and p.play_duration < (s.duration /2)
),
user_play_counts as (
	select
		title,
		duration,
		count(distinct user_id) as user_count,
		min(play_duration) 		as min_play_duration,
		count(*) 				as total_play_count
	from plays_cte
	 group by title, duration
)
select title, duration, min_play_duration, total_play_count
from user_play_counts
where user_count >= 3
order by min_play_duration asc
    limit 3;