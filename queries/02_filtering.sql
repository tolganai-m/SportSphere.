-- SportSphere | Фильтрация
-- Только SELECT, никаких изменений данных.

-- Задача 04. Активные спортсмены
-- Показать всех активных спортсменов.
SELECT athlete_id, first_name, last_name, joined_at
FROM athletes
WHERE status = 'active'
ORDER BY last_name, first_name, athlete_id;

-- Задача 05. Соревнования за период
-- Найти соревнования с 1 мая по 30 сентября 2026 года.
SELECT competition_id, name, competition_date
FROM competitions
WHERE competition_date BETWEEN '2026-05-01' AND '2026-09-30'
ORDER BY competition_date, competition_id;

-- Задача 06. Крупные платежи
-- Вывести оплаченные платежи на сумму от 15 000.
SELECT payment_id, amount, method
FROM payments
WHERE status = 'paid' AND amount >= 15000
ORDER BY amount DESC, payment_id;
