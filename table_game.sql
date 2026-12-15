CREATE TABLE game.player_stats (
                                   player_id int8 NOT NULL,
                                   username text NOT NULL,
                                   "level" int4 NOT NULL,
                                   score int4 DEFAULT 0 NULL,
                                   champion_title text NULL,
                                   join_date date NOT NULL,
                                   last_active timestamp NULL,
                                   region text NULL,
                                   play_time interval DEFAULT '00:00:00'::interval NULL,
                                   win_count int4 DEFAULT 0 NULL,
                                   loss_count int4 DEFAULT 0 NULL,
                                   CONSTRAINT player_stats_level_check CHECK (((level >= 1) AND (level <= 10))),
                                   CONSTRAINT player_stats_pkey PRIMARY KEY (player_id),
                                   CONSTRAINT player_stats_region_check CHECK ((region = ANY (ARRAY['NA'::text, 'EMEA'::text, 'APAC'::text]))),
                                   CONSTRAINT player_stats_username_key UNIQUE (username)
);
CREATE INDEX idx_champion_title ON game.player_stats USING hash (champion_title);
CREATE INDEX idx_region_score_win_count ON game.player_stats (region text_ops,score int4_ops DESC,win_count int4_ops DESC);
CREATE INDEX idx_score ON game.player_stats USING btree (score DESC);