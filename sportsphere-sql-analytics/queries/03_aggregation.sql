-- SportSphere | Агрегация
-- Только SELECT, никаких изменений данных.

-- Задача 07. Статусы посещаемости
-- Подсчитать отметки по каждому статусу.
SELECT status, COUNT(*) AS total
FROM attendance
GROUP BY status
ORDER BY status;

-- Задача 08. Участники команд
-- Подсчитать активных участников всех команд, включая пустые.
SELECT t.name, COUNT(tm.member_id) AS members
FROM teams AS t
LEFT JOIN team_members AS tm
    ON tm.team_id = t.team_id AND tm.status = 'active'
GROUP BY t.team_id, t.name
ORDER BY members DESC, t.name;

-- Задача 09. Нагрузка тренеров
-- Найти тренеров с более чем пятью завершёнными тренировками.
SELECT c.coach_id, c.first_name, c.last_name,
       COUNT(ts.session_id) AS sessions
FROM coaches AS c
JOIN training_sessions AS ts ON ts.coach_id = c.coach_id
WHERE ts.status = 'completed'
GROUP BY c.coach_id, c.first_name, c.last_name
HAVING COUNT(ts.session_id) > 5
ORDER BY sessions DESC, c.coach_id;
