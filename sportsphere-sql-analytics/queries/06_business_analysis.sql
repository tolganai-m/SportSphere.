-- SportSphere | Бизнес-аналитика
-- Только SELECT, никаких изменений данных.

-- Задача 15. Процент посещаемости
-- Рассчитать долю присутствий среди отметок завершённых тренировок.
SELECT t.name,
       COUNT(a.attendance_id) AS marks,
       ROUND(100.0 * COUNT(*) FILTER (WHERE a.status = 'present')
             / NULLIF(COUNT(a.attendance_id), 0), 2) AS attendance_pct
FROM teams AS t
LEFT JOIN training_sessions AS ts
    ON ts.team_id = t.team_id AND ts.status = 'completed'
LEFT JOIN attendance AS a ON a.session_id = ts.session_id
GROUP BY t.team_id, t.name
ORDER BY attendance_pct DESC NULLS LAST, t.name;

-- Задача 16. Доход от абонементов
-- Посчитать число оплаченных платежей и сумму по тарифам.
SELECT m.plan_name,
       COUNT(p.payment_id) AS paid_count,
       COALESCE(SUM(p.amount), 0) AS revenue
FROM memberships AS m
LEFT JOIN payments AS p
    ON p.membership_id = m.membership_id AND p.status = 'paid'
GROUP BY m.plan_name
ORDER BY revenue DESC, m.plan_name;

-- Задача 17. Рейтинг спортсменов
-- Найти десять спортсменов с максимальной суммой баллов.
SELECT a.athlete_id, a.first_name, a.last_name,
       SUM(r.points) AS total_points
FROM athletes AS a
JOIN results AS r ON r.athlete_id = a.athlete_id
GROUP BY a.athlete_id, a.first_name, a.last_name
ORDER BY total_points DESC, a.athlete_id
LIMIT 10;

-- Задача 18. Медали по видам спорта
-- Подсчитать золото, серебро и бронзу для каждого спорта.
SELECT s.name,
       COUNT(*) FILTER (WHERE aw.medal = 'gold') AS gold,
       COUNT(*) FILTER (WHERE aw.medal = 'silver') AS silver,
       COUNT(*) FILTER (WHERE aw.medal = 'bronze') AS bronze
FROM sports AS s
LEFT JOIN competition_categories AS cc ON cc.sport_id = s.sport_id
LEFT JOIN competitions AS c ON c.category_id = cc.category_id
LEFT JOIN awards AS aw ON aw.competition_id = c.competition_id
GROUP BY s.sport_id, s.name
ORDER BY gold DESC, silver DESC, bronze DESC, s.name;

-- Задача 19. Состояние допусков
-- Проверить наличие действующего допуска у активных спортсменов на 08.12.2026.
SELECT a.athlete_id, a.first_name, a.last_name,
       CASE WHEN EXISTS (
           SELECT 1 FROM medical_clearances AS mc
           WHERE mc.athlete_id = a.athlete_id
             AND mc.status = 'valid'
             AND mc.issued_at <= '2026-12-08'
             AND mc.expires_at >= '2026-12-08'
       ) THEN 'valid' ELSE 'needs_review' END AS clearance_status
FROM athletes AS a
WHERE a.status = 'active'
ORDER BY a.athlete_id;

-- Задача 20. Поступления по способам оплаты
-- Посчитать количество и сумму оплаченных платежей по способам.
SELECT method, COUNT(*) AS payment_count,
       SUM(amount) AS total_amount
FROM payments
WHERE status = 'paid'
GROUP BY method
ORDER BY total_amount DESC, method;
