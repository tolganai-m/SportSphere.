-- SportSphere | CASE (только SELECT)
-- Только SELECT, никаких изменений данных.

-- Имя файла сохранено по образцу. UPDATE и DELETE исключены.

-- Задача 13. Категории вместимости
-- Классифицировать объекты как small, medium или large.
SELECT name, capacity,
       CASE
           WHEN capacity < 100 THEN 'small'
           WHEN capacity < 200 THEN 'medium'
           ELSE 'large'
       END AS capacity_group
FROM facilities
ORDER BY capacity DESC, facility_id;

-- Задача 14. Статус спортсмена
-- Показать понятную категорию активности каждого спортсмена.
SELECT athlete_id, first_name, last_name,
       CASE WHEN status = 'active' THEN 'Active'
            ELSE 'Inactive'
       END AS athlete_state
FROM athletes
ORDER BY athlete_id;
