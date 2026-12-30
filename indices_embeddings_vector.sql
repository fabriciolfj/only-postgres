CREATE INDEX movie_embeddings_ivfflat_idx
    ON omdb.movies
    USING ivfflat (movie_embedding vector_cosine_ops) WITH (lists = 5);


CREATE INDEX movie_embeddings_hnsw_idx
    ON omdb.movies
    USING hnsw (movie_embedding vector_cosine_ops)
    WITH (m = 8, ef_construction = 16);