-- Ограничения объявлены в 01_create_tables.sql; здесь только проверка.
SELECT table_name, constraint_name, constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'public'
ORDER BY table_name, constraint_type, constraint_name;

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public' AND table_type = 'BASE TABLE'
ORDER BY table_name;

SELECT 'sports' AS table_name, COUNT(*) AS row_count FROM sports
UNION ALL
SELECT 'facilities' AS table_name, COUNT(*) AS row_count FROM facilities
UNION ALL
SELECT 'coaches' AS table_name, COUNT(*) AS row_count FROM coaches
UNION ALL
SELECT 'athletes' AS table_name, COUNT(*) AS row_count FROM athletes
UNION ALL
SELECT 'teams' AS table_name, COUNT(*) AS row_count FROM teams
UNION ALL
SELECT 'team_members' AS table_name, COUNT(*) AS row_count FROM team_members
UNION ALL
SELECT 'competition_categories' AS table_name, COUNT(*) AS row_count FROM competition_categories
UNION ALL
SELECT 'competitions' AS table_name, COUNT(*) AS row_count FROM competitions
UNION ALL
SELECT 'results' AS table_name, COUNT(*) AS row_count FROM results
UNION ALL
SELECT 'training_sessions' AS table_name, COUNT(*) AS row_count FROM training_sessions
UNION ALL
SELECT 'attendance' AS table_name, COUNT(*) AS row_count FROM attendance
UNION ALL
SELECT 'awards' AS table_name, COUNT(*) AS row_count FROM awards
UNION ALL
SELECT 'memberships' AS table_name, COUNT(*) AS row_count FROM memberships
UNION ALL
SELECT 'payments' AS table_name, COUNT(*) AS row_count FROM payments
UNION ALL
SELECT 'medical_clearances' AS table_name, COUNT(*) AS row_count FROM medical_clearances
ORDER BY table_name;
