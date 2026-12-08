-- SportSphere | Соединения
-- Только SELECT, никаких изменений данных.

-- Задача 10. Команды и тренеры
-- Вывести команды, виды спорта и тренеров.
SELECT t.name AS team, s.name AS sport,
       c.first_name, c.last_name
FROM teams AS t
JOIN sports AS s ON s.sport_id = t.sport_id
JOIN coaches AS c ON c.coach_id = t.coach_id
ORDER BY t.name;

-- Задача 11. Расписание соревнований
-- Показать запланированные соревнования, вид спорта и объект.
SELECT c.name AS competition, c.competition_date,
       s.name AS sport, f.name AS facility
FROM competitions AS c
JOIN competition_categories AS cc ON cc.category_id = c.category_id
JOIN sports AS s ON s.sport_id = cc.sport_id
JOIN facilities AS f ON f.facility_id = c.facility_id
WHERE c.status = 'scheduled'
ORDER BY c.competition_date, c.competition_id;

-- Задача 12. Результаты соревнований
-- Вывести 30 результатов с именами спортсменов и соревнований.
SELECT c.name AS competition, a.first_name, a.last_name,
       r.position, r.points
FROM results AS r
JOIN competitions AS c ON c.competition_id = r.competition_id
JOIN athletes AS a ON a.athlete_id = r.athlete_id
ORDER BY c.competition_id, r.position, r.result_id
LIMIT 30;
