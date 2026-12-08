-- SportSphere | Базовые запросы
-- Только SELECT, никаких изменений данных.

-- Задача 01. Список спортсменов
-- Показать 20 последних зарегистрированных спортсменов.
SELECT athlete_id, first_name, last_name, joined_at
FROM athletes
ORDER BY joined_at DESC, athlete_id
LIMIT 20;

-- Задача 02. Список команд
-- Вывести все команды и их уровни.
SELECT team_id, name, level
FROM teams
ORDER BY name;

-- Задача 03. Вместимость объектов
-- Найти пять действующих объектов с максимальной вместимостью.
SELECT name, location, capacity
FROM facilities
WHERE status = 'active'
ORDER BY capacity DESC, facility_id
LIMIT 5;
