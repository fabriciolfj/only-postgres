with updated_play as (
update streaming.plays
set play_duration = 200
where id = 30
    returning song_id, play_duration
)
select
    s.title,
    s.duration,
    case when up.play_duration = s.duration
             then 'Moved up the rank'
         else 'rank not changed'
        end as rank_change_status
from updated_play up
         join streaming.songs s on s.id = up.song_id;