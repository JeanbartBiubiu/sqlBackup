-- Damage Viewer Public Data One-Shot PostgreSQL Loader
-- Usage: psql -v ON_ERROR_STOP=1 -d <clean_empty_db> -f scripts/load.sql
\set ON_ERROR_STOP on
BEGIN;
\ir ../ddl/01_schema.sql
\ir ../ddl/02_triggers.sql
\ir ../dml/lol/01_game_and_rules.sql
\ir ../dml/lol/02_catalogs.sql
\ir ../dml/lol/03_characters.sql
\ir ../dml/lol/04_equipment.sql
\ir ../dml/lol/05_skills.sql
\ir ../dml/lol/06_builds.sql
\ir ../dml/lol/07_relations.sql
COMMIT;
