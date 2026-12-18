-- =====================================================================
-- run_all.sql : runs every script in the correct order.
-- Usage (from the sql/ folder, with an empty database called hotel_db):
--     psql -d hotel_db -a -f run_all.sql > ../outputs/full_run.log 2>&1
-- (-a echoes every statement, so the log shows each query with its result)
-- =====================================================================
\pset pager off
\i 01_schema.sql
\i 02_sample_data.sql
\dt
\d reservations
\i 03_insert_queries.sql
\i 04_select_queries.sql
\i 05_update_queries.sql
\i 06_delete_queries.sql
\i 07_constraint_tests.sql
