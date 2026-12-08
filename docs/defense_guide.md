# Разбор 20 SQL-задач для защиты
Запускайте запросы по одному в Query Tool. Все задачи SELECT-only.
## 01. Список спортсменов
**Условие:** Показать 20 последних зарегистрированных спортсменов.
```sql
SELECT athlete_id, first_name, last_name, joined_at
FROM athletes
ORDER BY joined_at DESC, athlete_id
LIMIT 20;
```
**Разбор:** SELECT выбирает четыре поля; ORDER BY сортирует даты от новых к старым; athlete_id разрешает совпадения дат; LIMIT оставляет 20 строк.
**Результат:** 20 строк; [CSV](../results/query_results/01_basic_queries.csv).
**Вопрос:** Как показать первых зарегистрированных?
**Ответ:** Заменить DESC на ASC.

## 02. Список команд
**Условие:** Вывести все команды и их уровни.
```sql
SELECT team_id, name, level
FROM teams
ORDER BY name;
```
**Разбор:** FROM указывает таблицу teams; ORDER BY сортирует название; поля team_id и level показывают ID и уровень команды.
**Результат:** 24 строк; [CSV](../results/query_results/02_basic_queries.csv).
**Вопрос:** Как вывести все столбцы?
**Ответ:** Использовать SELECT * FROM teams.

## 03. Вместимость объектов
**Условие:** Найти пять действующих объектов с максимальной вместимостью.
```sql
SELECT name, location, capacity
FROM facilities
WHERE status = 'active'
ORDER BY capacity DESC, facility_id
LIMIT 5;
```
**Разбор:** WHERE оставляет действующие объекты; DESC сортирует по убыванию; LIMIT ограничивает выборку.
**Результат:** 5 строк; [CSV](../results/query_results/03_basic_queries.csv).
**Вопрос:** Как получить три самых маленьких объекта?
**Ответ:** ASC вместо DESC и LIMIT 3.

## 04. Активные спортсмены
**Условие:** Показать всех активных спортсменов.
```sql
SELECT athlete_id, first_name, last_name, joined_at
FROM athletes
WHERE status = 'active'
ORDER BY last_name, first_name, athlete_id;
```
**Разбор:** WHERE отбрасывает inactive; ORDER BY сортирует фамилии и имена.
**Результат:** 180 строк; [CSV](../results/query_results/04_filtering.csv).
**Вопрос:** Что произойдёт без WHERE?
**Ответ:** Будут показаны спортсмены всех статусов.

## 05. Соревнования за период
**Условие:** Найти соревнования с 1 мая по 30 сентября 2026 года.
```sql
SELECT competition_id, name, competition_date
FROM competitions
WHERE competition_date BETWEEN '2026-05-01' AND '2026-09-30'
ORDER BY competition_date, competition_id;
```
**Разбор:** BETWEEN включает обе границы диапазона дат; сортировка по дате.
**Результат:** 50 строк; [CSV](../results/query_results/05_filtering.csv).
**Вопрос:** Включает ли BETWEEN 30 сентября?
**Ответ:** Да, обе границы включены.

## 06. Крупные платежи
**Условие:** Вывести оплаченные платежи на сумму от 15 000.
```sql
SELECT payment_id, amount, method
FROM payments
WHERE status = 'paid' AND amount >= 15000
ORDER BY amount DESC, payment_id;
```
**Разбор:** AND требует выполнения обоих условий: статус paid и сумма не менее 15000.
**Результат:** 187 строк; [CSV](../results/query_results/06_filtering.csv).
**Вопрос:** Чем AND отличается от OR?
**Ответ:** AND требует оба условия, OR — хотя бы одно.

## 07. Статусы посещаемости
**Условие:** Подсчитать отметки по каждому статусу.
```sql
SELECT status, COUNT(*) AS total
FROM attendance
GROUP BY status
ORDER BY status;
```
**Разбор:** GROUP BY объединяет строки по статусам; COUNT(*) считает строки каждой группы.
**Результат:** 3 строк; [CSV](../results/query_results/07_aggregation.csv).
**Вопрос:** Что считает COUNT(*)?
**Ответ:** Все строки группы, независимо от NULL в отдельных полях.

## 08. Участники команд
**Условие:** Подсчитать активных участников всех команд, включая пустые.
```sql
SELECT t.name, COUNT(tm.member_id) AS members
FROM teams AS t
LEFT JOIN team_members AS tm
    ON tm.team_id = t.team_id AND tm.status = 'active'
GROUP BY t.team_id, t.name
ORDER BY members DESC, t.name;
```
**Разбор:** LEFT JOIN сохраняет команды без участников; фильтр в ON не удаляет их; COUNT(member_id) игнорирует NULL.
**Результат:** 24 строк; [CSV](../results/query_results/08_aggregation.csv).
**Вопрос:** Почему не COUNT(*)?
**Ответ:** У пустой команды после LEFT JOIN есть одна строка с NULL; COUNT(*) ошибочно покажет 1.

## 09. Нагрузка тренеров
**Условие:** Найти тренеров с более чем пятью завершёнными тренировками.
```sql
SELECT c.coach_id, c.first_name, c.last_name,
       COUNT(ts.session_id) AS sessions
FROM coaches AS c
JOIN training_sessions AS ts ON ts.coach_id = c.coach_id
WHERE ts.status = 'completed'
GROUP BY c.coach_id, c.first_name, c.last_name
HAVING COUNT(ts.session_id) > 5
ORDER BY sessions DESC, c.coach_id;
```
**Разбор:** WHERE фильтрует завершённые тренировки до группировки; HAVING оставляет группы с количеством больше 5.
**Результат:** 20 строк; [CSV](../results/query_results/09_aggregation.csv).
**Вопрос:** Чем HAVING отличается от WHERE?
**Ответ:** HAVING фильтрует группы после агрегации; WHERE — исходные строки.

## 10. Команды и тренеры
**Условие:** Вывести команды, виды спорта и тренеров.
```sql
SELECT t.name AS team, s.name AS sport,
       c.first_name, c.last_name
FROM teams AS t
JOIN sports AS s ON s.sport_id = t.sport_id
JOIN coaches AS c ON c.coach_id = t.coach_id
ORDER BY t.name;
```
**Разбор:** JOIN соединяет три таблицы по внешним ключам sport_id и coach_id; AS задаёт короткие имена.
**Результат:** 24 строк; [CSV](../results/query_results/10_joins.csv).
**Вопрос:** Зачем нужен ON?
**Ответ:** Он задаёт соответствие строк соединяемых таблиц.

## 11. Расписание соревнований
**Условие:** Показать запланированные соревнования, вид спорта и объект.
```sql
SELECT c.name AS competition, c.competition_date,
       s.name AS sport, f.name AS facility
FROM competitions AS c
JOIN competition_categories AS cc ON cc.category_id = c.category_id
JOIN sports AS s ON s.sport_id = cc.sport_id
JOIN facilities AS f ON f.facility_id = c.facility_id
WHERE c.status = 'scheduled'
ORDER BY c.competition_date, c.competition_id;
```
**Разбор:** Через category_id определяется категория, затем sport_id определяет спорт; facility_id связывает место.
**Результат:** 0 строк; [CSV](../results/query_results/11_joins.csv).
**Вопрос:** Почему нужен промежуточный JOIN с категориями?
**Ответ:** В competitions нет sport_id; он находится в competition_categories.

## 12. Результаты соревнований
**Условие:** Вывести 30 результатов с именами спортсменов и соревнований.
```sql
SELECT c.name AS competition, a.first_name, a.last_name,
       r.position, r.points
FROM results AS r
JOIN competitions AS c ON c.competition_id = r.competition_id
JOIN athletes AS a ON a.athlete_id = r.athlete_id
ORDER BY c.competition_id, r.position, r.result_id
LIMIT 30;
```
**Разбор:** results содержит внешние ключи; JOIN добавляет читаемые имена; LIMIT ограничивает демонстрацию.
**Результат:** 30 строк; [CSV](../results/query_results/12_joins.csv).
**Вопрос:** Чем INNER JOIN отличается от LEFT JOIN?
**Ответ:** INNER JOIN оставляет только совпавшие строки; LEFT JOIN сохраняет все строки слева.

## 13. Категории вместимости
**Условие:** Классифицировать объекты как small, medium или large.
```sql
SELECT name, capacity,
       CASE
           WHEN capacity < 100 THEN 'small'
           WHEN capacity < 200 THEN 'medium'
           ELSE 'large'
       END AS capacity_group
FROM facilities
ORDER BY capacity DESC, facility_id;
```
**Разбор:** CASE проверяет WHEN по порядку; ELSE используется, если условия не выполнены; таблица не изменяется.
**Результат:** 12 строк; [CSV](../results/query_results/13_case_update_delete.csv).
**Вопрос:** К какой группе относится 100?
**Ответ:** medium, так как первое условие строго меньше 100.

## 14. Статус спортсмена
**Условие:** Показать понятную категорию активности каждого спортсмена.
```sql
SELECT athlete_id, first_name, last_name,
       CASE WHEN status = 'active' THEN 'Active'
            ELSE 'Inactive'
       END AS athlete_state
FROM athletes
ORDER BY athlete_id;
```
**Разбор:** CASE преобразует значение только в результате SELECT; AS задаёт название вычисляемого столбца.
**Результат:** 180 строк; [CSV](../results/query_results/14_case_update_delete.csv).
**Вопрос:** Изменяет ли CASE исходный статус?
**Ответ:** Нет. Это выражение внутри SELECT, а не UPDATE.

## 15. Процент посещаемости
**Условие:** Рассчитать долю присутствий среди отметок завершённых тренировок.
```sql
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
```
**Разбор:** FILTER считает присутствия; NULLIF превращает ноль в NULL, чтобы не делить на ноль; ROUND округляет до двух знаков. Учитываются только зарегистрированные отметки.
**Результат:** 24 строк; [CSV](../results/query_results/15_business_analysis.csv).
**Вопрос:** Что означает NULL в проценте?
**Ответ:** Нет отметок; процент вычислить нельзя. Это не 0%.

## 16. Доход от абонементов
**Условие:** Посчитать число оплаченных платежей и сумму по тарифам.
```sql
SELECT m.plan_name,
       COUNT(p.payment_id) AS paid_count,
       COALESCE(SUM(p.amount), 0) AS revenue
FROM memberships AS m
LEFT JOIN payments AS p
    ON p.membership_id = m.membership_id AND p.status = 'paid'
GROUP BY m.plan_name
ORDER BY revenue DESC, m.plan_name;
```
**Разбор:** SUM складывает суммы paid; COALESCE заменяет NULL на 0; LEFT JOIN сохраняет тарифы без оплаченных платежей.
**Результат:** 2 строк; [CSV](../results/query_results/16_business_analysis.csv).
**Вопрос:** Доход здесь равен прибыли?
**Ответ:** Нет. Расходы не вычитаются, это сумма оплаченных поступлений.

## 17. Рейтинг спортсменов
**Условие:** Найти десять спортсменов с максимальной суммой баллов.
```sql
SELECT a.athlete_id, a.first_name, a.last_name,
       SUM(r.points) AS total_points
FROM athletes AS a
JOIN results AS r ON r.athlete_id = a.athlete_id
GROUP BY a.athlete_id, a.first_name, a.last_name
ORDER BY total_points DESC, a.athlete_id
LIMIT 10;
```
**Разбор:** JOIN берёт спортсменов с результатами; SUM складывает баллы; ORDER BY и LIMIT формируют топ-10.
**Результат:** 10 строк; [CSV](../results/query_results/17_business_analysis.csv).
**Вопрос:** Зачем группировать по ID, а не только по имени?
**Ответ:** У разных спортсменов могут совпадать имена.

## 18. Медали по видам спорта
**Условие:** Подсчитать золото, серебро и бронзу для каждого спорта.
```sql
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
```
**Разбор:** Цепочка LEFT JOIN сохраняет все виды спорта; FILTER считает каждую категорию медалей отдельно.
**Результат:** 10 строк; [CSV](../results/query_results/18_business_analysis.csv).
**Вопрос:** Почему не INNER JOIN?
**Ответ:** Он исключит виды спорта без соревнований или наград.

## 19. Состояние допусков
**Условие:** Проверить наличие действующего допуска у активных спортсменов на 08.12.2026.
```sql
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
```
**Разбор:** EXISTS проверяет, существует ли подходящая строка. Дата фиксирована для воспроизводимости. Это демонстрационная проверка статуса, не медицинское решение.
**Результат:** 180 строк; [CSV](../results/query_results/19_business_analysis.csv).
**Вопрос:** Что делает SELECT 1 внутри EXISTS?
**Ответ:** Проверяет наличие строки; значения её полей не важны.

## 20. Поступления по способам оплаты
**Условие:** Посчитать количество и сумму оплаченных платежей по способам.
```sql
SELECT method, COUNT(*) AS payment_count,
       SUM(amount) AS total_amount
FROM payments
WHERE status = 'paid'
GROUP BY method
ORDER BY total_amount DESC, method;
```
**Разбор:** WHERE выбирает paid, GROUP BY формирует группы card/cash/transfer; COUNT и SUM дают количество и сумму.
**Результат:** 3 строк; [CSV](../results/query_results/20_business_analysis.csv).
**Вопрос:** Как увидеть только способы с суммой больше 100000?
**Ответ:** Добавить HAVING SUM(amount) > 100000 перед ORDER BY.

## Общие вопросы
- SQL — язык запросов, PostgreSQL — СУБД, pgAdmin — графический клиент.
- DDL: CREATE TABLE создаёт структуру; INSERT заполняет таблицу; SELECT читает данные.
- Первичный ключ (PK) уникален; внешний ключ (FK) связывает таблицы.
- Логический порядок SELECT: FROM/JOIN → WHERE → GROUP BY → HAVING → SELECT → ORDER BY → LIMIT.
- COUNT считает, SUM суммирует, AVG вычисляет среднее, MAX/MIN — экстремумы.
- NULL означает отсутствие значения; проверка через IS NULL, а не = NULL.
- Индекс ускоряет чтение, но требует места и обслуживания при записи.
- Нормализация разделяет сущности и уменьшает дублирование.

## Қорғауға қысқа мәтін
Менің жобам — SportSphere спорт клубының деректер базасы. PostgreSQL жүйесінде 15 кесте құрылды. Кестелер PRIMARY KEY және FOREIGN KEY арқылы байланысқан. INSERT INTO арқылы тестілік деректер енгізілді. SELECT сұраныстарында WHERE, JOIN, GROUP BY, HAVING, CASE және агрегаттық функциялар қолданылады. Жоба спортшылардың нәтижесін, қатысуын және төлемдерін талдауға мүмкіндік береді. Веб-сайт пен backend қолданылмайды.

CSV-файлы рассчитаны заново из исходных INSERT в SQLite (совместимая тестовая схема: убран PostgreSQL IDENTITY, пропущен setval). Все 20 SELECT выполнены без ошибок, проверка внешних ключей и целостности пройдена. На PostgreSQL запросы не запускались: сервер в среде отсутствует. Формат чисел может отличаться; проверьте в pgAdmin. Пустое поле CSV означает SQL NULL (в этих выборках).
