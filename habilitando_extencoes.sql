drop extension pgcrypto;

CREATE EXTENSION pgcrypto;

SELECT extname, extversion FROM pg_extension;

SELECT name, default_version, installed_version
FROM pg_available_extensions