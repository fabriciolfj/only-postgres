with plays_cte as (
    select s.title, s.duration  from streaming.plays p
                                         join streaming.songs s  on p.song_id = s.id
    where p.play_start_time::DATE between '2024-09-15' and '2024-09-16'
    and p.play_duration  = s.duration
    )
select title, count(*) as play_count from plays_cte
group by title
order by play_count desc