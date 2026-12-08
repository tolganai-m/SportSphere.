<div align="center">

# 🏆 SportSphere
### PostgreSQL · Sports Club Analytics

Реляционная база данных спортивного клуба и аналитика на языке SQL.

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-SQL-336791?logo=postgresql&logoColor=white)
![Tables](https://img.shields.io/badge/Tables-15-147d92)
![Records](https://img.shields.io/badge/Records-4306-147d92)
![Queries](https://img.shields.io/badge/SELECT-20-147d92)

[О проекте](#о-проекте) · [Графики](#аналитика-и-графики) · [SQL-задачи](#sql-задачи) · [Структура](#структура-проекта) · [Защита](#материалы-для-защиты)

</div>

## О проекте

**SportSphere** — учебная база данных для учёта спортсменов, тренеров, команд, тренировок, соревнований, посещаемости, наград и платежей. Цель — разработать связанную структуру таблиц, заполнить её демонстрационными данными и получить аналитические результаты с помощью SQL.

Проект не содержит сайта, backend, FastAPI или Python-приложения. Все аналитические запросы используют `SELECT` и не изменяют данные.

| Показатель | Значение |
|---|---:|
| Таблицы | 15 |
| Записи | 4 306 |
| Внешние ключи | 20 |
| Спортсмены | 180 |
| Команды | 24 |
| SQL-задачи | 20 |
| CSV-результаты | 20 |

## Архитектура базы данных

```mermaid
flowchart LR
    A[Создание таблиц] --> B[Заполнение данными]
    B --> C[Проверка ограничений]
    C --> D[SELECT-запросы]
    D --> E[CSV-результаты]
    E --> F[Аналитика и графики]
```

### ER-диаграмма

![ER-диаграмма SportSphere](docs/erd.png)

[Документация по таблицам и связям](docs/database_documentation.md)

## Аналитика и графики

Графики построены по CSV-файлам проекта, а не по вымышленным результатам реального клуба. Данные учебные, синтетические.

### 1. Распределение записей по таблицам

![Объём базы данных](docs/charts/database-volume.png)

Самая большая таблица — `attendance` (1 400 записей), затем `training_sessions` (700). [Исходный CSV](results/table_counts.csv)

### 2. Посещаемость тренировок

![Статусы посещаемости](docs/charts/attendance.png)

1 132 отметки присутствия, 174 отсутствия и 94 отсутствия по уважительной причине. [Задача 07](queries/03_aggregation.sql) · [Результат CSV](results/query_results/07_aggregation.csv)

### 3. Топ-5 команд по посещаемости

![Посещаемость команд](docs/charts/team-attendance.png)

Team 22 имеет максимальную посещаемость — 91,38% среди отметок завершённых тренировок. [Задача 15](queries/06_business_analysis.sql) · [Результат CSV](results/query_results/15_business_analysis.csv)

### 4. Доход от абонементов

![Доход от абонементов](docs/charts/membership-revenue.png)

Premium — 3 740 000, Standard — 2 337 500 денежных единиц. Всего — **6 077 500** по оплаченным платежам. [Задача 16](queries/06_business_analysis.sql) · [Результат CSV](results/query_results/16_business_analysis.csv)

### 5. Рейтинг спортсменов

![Рейтинг спортсменов](docs/charts/athlete-ranking.png)

Лидирует Athlete19 Family19 с суммой 332,5 балла. [Задача 17](queries/06_business_analysis.sql) · [Результат CSV](results/query_results/17_business_analysis.csv)

[Все результаты и выводы](results/analysis_summary.md)

## SQL-задачи

| № | Задача | Результат |
|---:|---|---|
| 01 | Последние зарегистрированные спортсмены | [CSV](results/query_results/01_basic_queries.csv) |
| 02 | Список команд | [CSV](results/query_results/02_basic_queries.csv) |
| 03 | Топ-5 объектов по вместимости | [CSV](results/query_results/03_basic_queries.csv) |
| 04 | Активные спортсмены | [CSV](results/query_results/04_filtering.csv) |
| 05 | Соревнования за период | [CSV](results/query_results/05_filtering.csv) |
| 06 | Крупные оплаченные платежи | [CSV](results/query_results/06_filtering.csv) |
| 07 | Статусы посещаемости | [CSV](results/query_results/07_aggregation.csv) |
| 08 | Участники команд | [CSV](results/query_results/08_aggregation.csv) |
| 09 | Нагрузка тренеров | [CSV](results/query_results/09_aggregation.csv) |
| 10 | Команды и тренеры | [CSV](results/query_results/10_joins.csv) |
| 11 | Расписание соревнований | [CSV](results/query_results/11_joins.csv) |
| 12 | Результаты соревнований | [CSV](results/query_results/12_joins.csv) |
| 13 | Категории вместимости | [CSV](results/query_results/13_case_update_delete.csv) |
| 14 | Статус спортсмена | [CSV](results/query_results/14_case_update_delete.csv) |
| 15 | Процент посещаемости | [CSV](results/query_results/15_business_analysis.csv) |
| 16 | Доход от абонементов | [CSV](results/query_results/16_business_analysis.csv) |
| 17 | Рейтинг спортсменов | [CSV](results/query_results/17_business_analysis.csv) |
| 18 | Медали по видам спорта | [CSV](results/query_results/18_business_analysis.csv) |
| 19 | Состояние медицинских допусков | [CSV](results/query_results/19_business_analysis.csv) |
| 20 | Поступления по способам оплаты | [CSV](results/query_results/20_business_analysis.csv) |

### Пример SQL: доход по тарифам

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

`LEFT JOIN` соединяет абонементы и оплаченные платежи, `GROUP BY` группирует по тарифам, `SUM` суммирует доход, `COALESCE` заменяет отсутствующую сумму на ноль.

## Структура проекта

```text
SportSphere/
├── README.md
├── .gitignore
├── database/
│   ├── 01_create_tables.sql
│   ├── 02_insert_data.sql
│   └── 03_constraints.sql
├── docs/
│   ├── project_brief.md
│   ├── database_documentation.md
│   ├── defense_guide.md
│   ├── erd.dot
│   ├── erd.png
│   ├── final_report.pdf
│   └── charts/
│       ├── database-volume.png
│       ├── attendance.png
│       ├── team-attendance.png
│       ├── membership-revenue.png
│       └── athlete-ranking.png
├── queries/
│   ├── 01_basic_queries.sql
│   ├── 02_filtering.sql
│   ├── 03_aggregation.sql
│   ├── 04_joins.sql
│   ├── 05_case_update_delete.sql
│   └── 06_business_analysis.sql
├── results/
│   ├── query_results/     # 20 CSV-файлов
│   ├── table_counts.csv
│   └── analysis_summary.md
└── presentation/
    └── final_presentation.pdf
```

## Просмотр и запуск

Для просмотра проекта на GitHub устанавливать программы не нужно: SQL, диаграммы, CSV, отчёт и презентация доступны в репозитории.

Для выполнения SQL в PostgreSQL создайте пустую базу `sports_club_db` и последовательно выполните:

1. [Создание таблиц](database/01_create_tables.sql).
2. [Добавление данных](database/02_insert_data.sql).
3. [Проверка структуры и ограничений](database/03_constraints.sql).
4. Выбранные задачи из [queries](queries/).

Не запускайте скрипты создания и заполнения повторно в уже заполненной базе. Файл `05_case_update_delete.sql` сохраняет название из шаблона, но содержит только `SELECT` с `CASE`.

## Материалы для защиты

| Материал | Ссылка |
|---|---|
| Постановка задачи | [Project brief](docs/project_brief.md) |
| Описание таблиц | [Database documentation](docs/database_documentation.md) |
| Объяснение SQL и вопросы преподавателя | [Defense guide](docs/defense_guide.md) |
| Итоговый отчёт | [PDF](docs/final_report.pdf) |
| Презентация | [PDF](presentation/final_presentation.pdf) |
| Итоги анализа | [Analysis summary](results/analysis_summary.md) |

## Проверка результатов

Все 20 SELECT выполнены на совместимой тестовой схеме SQLite с исходными демонстрационными данными (адаптированы IDENTITY и setval). Проверки целостности и внешних ключей пройдены. На сервере PostgreSQL запросы пока не запускались; форматы чисел могут отличаться. Задача 11 вернула пустую выборку — это сохранено в CSV. Пустое поле CSV означает SQL NULL в этих выборках. Графики построены по сохранённым результатам.

---

<div align="center">SportSphere · Учебный проект по SQL и PostgreSQL</div>
