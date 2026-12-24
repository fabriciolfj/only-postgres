ALTER TABLE omdb.movies
DROP COLUMN lexemes;

ALTER TABLE omdb.movies
    ADD COLUMN lexemes tsvector
        GENERATED ALWAYS AS (
            setweight(to_tsvector('english', coalesce(name, '')), 'A') ||
            setweight(to_tsvector('english', coalesce(description, '')), 'B')
            ) STORED;

SELECT id, name FROM omdb.movies
WHERE lexemes @@ to_tsquery('historical & fight');

SELECT id, name, vote_average,
       ts_rank(lexemes, to_tsquery('ghosts')) AS search_rank
FROM omdb.movies
WHERE lexemes @@ to_tsquery('ghosts')
ORDER BY search_rank DESC, vote_average DESC NULLS LAST LIMIT 10;

SELECT id, name, description,
       (setweight(to_tsvector('english', coalesce(name, '')), 'A') ||
        setweight(to_tsvector('english', coalesce(description, '')), 'B'))
           as lexemes_with_weight
FROM omdb.movies
WHERE id = 251;


CREATE INDEX idx_movie_lexemes_gin
    ON omdb.movies
    USING GIN (lexemes);


SELECT id, name, vote_average,
       ts_rank(lexemes, to_tsquery('ghosts')) AS search_rank
FROM omdb.movies
WHERE lexemes @@ to_tsquery('ghosts:A')
ORDER BY search_rank DESC, vote_average DESC NULLS LAST LIMIT 10;


SELECT id, name, description,
       ts_headline(description, to_tsquery('pirates'),
                   'MaxFragments=3, MinWords=5, MaxWords=10,
                    FragmentDelimiter=<ft_end>') AS fragments,
       ts_rank(lexemes, to_tsquery('pirates')) AS rank
FROM omdb.movies
WHERE lexemes @@ to_tsquery('pirates:B')
ORDER BY rank DESC LIMIT 1;


SELECT id, name,description,
       ts_headline(description, to_tsquery('pirates')) AS fragments,
       ts_rank(lexemes, to_tsquery('pirates')) AS rank
FROM omdb.movies
WHERE lexemes @@ to_tsquery('pirates:B')
ORDER BY rank DESC LIMIT 1;