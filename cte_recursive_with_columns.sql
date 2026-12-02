with recursive play_sequence(parent_id, sequence, total_duration) as (
    select  id,
            array[id],
            play_duration
    from plays
    where id = 5

    union all

    select 	p.id,
              ps.sequence || p.id,
              total_duration + p.play_duration
    from plays p
             join play_sequence ps on p.played_after = ps.parent_id

) SELECT
      p.song_id,
      p.play_start_time,
      p.play_duration,
      ps.sequence,
      ps.total_duration
FROM play_sequence ps
         JOIN streaming.plays p ON ps.parent_id = p.id
ORDER BY ps.sequence, p.play_start_time;