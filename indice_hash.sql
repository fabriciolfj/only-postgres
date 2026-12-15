CREATE INDEX idx_champion_title
    ON game.player_stats
    USING hash(champion_title);