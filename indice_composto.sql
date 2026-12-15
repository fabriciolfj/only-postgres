CREATE INDEX idx_region_score_win_count
    ON game.player_stats (region, score DESC, win_count DESC);