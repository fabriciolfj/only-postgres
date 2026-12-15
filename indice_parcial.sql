CREATE INDEX idx_occasional_players
    ON game.player_stats (play_time)
    WHERE play_time <= '50 hours';