SELECT song_id, SUM(play_duration) AS total_play_duration,
       RANK() OVER (ORDER BY SUM(play_duration) DESC) AS song_rank
FROM streaming.plays
GROUP BY song_id
ORDER BY song_rank;


SELECT song_id, user_id, play_duration, SUM(play_duration)
    OVER (PARTITION BY song_id ORDER BY user_id) AS total_play_duration
FROM streaming.plays
WHERE song_id = 2;


WITH plays_with_total AS (
    SELECT
        song_id, user_id, SUM(play_duration)
        OVER (PARTITION BY song_id) AS total_duration
    FROM streaming.plays
)
SELECT DISTINCT song_id, user_id, total_duration
FROM plays_with_total
ORDER BY song_id, user_id;

with total_song as(
    select
        p.song_id,
        p.user_id ,
        sum(p.play_duration ) over (partition by p.song_id order by p.user_id ) as total
    from plays p
    where p.song_id  = 2
) select * from total_song
