CREATE INDEX movie_embeddings_ivfflat_idx
    ON omdb.movies
    USING ivfflat (movie_embedding vector_cosine_ops) WITH (lists = 5);


CREATE INDEX movie_embeddings_hnsw_idx
    ON omdb.movies
    USING hnsw (movie_embedding vector_cosine_ops)
    WITH (m = 8, ef_construction = 16);


EXPLAIN (analyze, costs off)
SELECT id, name
FROM omdb.movies
ORDER BY movie_embedding <=>
    (SELECT phrase_embedding
    FROM omdb.phrases_dictionary
    WHERE phrase = 'May the force be with you')
LIMIT 3;


BEGIN;
SET LOCAL hnsw.ef_search = 5;

SELECT id, name
FROM omdb.movies
ORDER BY movie_embedding <=>
  (SELECT phrase_embedding
  FROM omdb.phrases_dictionary
  WHERE phrase =
  'A movie about a Jedi who fights against the dark side of the force')
LIMIT 3;

COMMIT;