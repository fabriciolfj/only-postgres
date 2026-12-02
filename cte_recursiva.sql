with recursive play_sequence as (
    select  id,
            user_id,
            song_id,
            play_start_time,
            play_duration,
            played_after
    from plays p
    where id = 5

    union all

    select p.id,
           p.user_id,
           p.song_id,
           p.play_start_time,
           p.play_duration,
           p.played_after
    from plays p
             join play_sequence ps on p.played_after = ps.id
)
select user_id, song_id, play_start_time, play_duration as duration, played_after
from play_sequence
order by play_start_time;

