# Итоги анализа
Таблиц: **15**; записей: **4306**; запросов: **20**.
CSV-файлы рассчитаны заново из исходных INSERT в SQLite (совместимая тестовая схема: убран PostgreSQL IDENTITY, пропущен setval). Все 20 SELECT выполнены без ошибок, проверка внешних ключей и целостности пройдена. На PostgreSQL запросы не запускались: сервер в среде отсутствует. Формат чисел может отличаться; проверьте в pgAdmin. Пустое поле CSV означает SQL NULL (в этих выборках).

## Результаты по задачам
| № | Задача | Строк | CSV |
|---:|---|---:|---|
| 1 | Список спортсменов | 20 | [Открыть](query_results/01_basic_queries.csv) |
| 2 | Список команд | 24 | [Открыть](query_results/02_basic_queries.csv) |
| 3 | Вместимость объектов | 5 | [Открыть](query_results/03_basic_queries.csv) |
| 4 | Активные спортсмены | 180 | [Открыть](query_results/04_filtering.csv) |
| 5 | Соревнования за период | 50 | [Открыть](query_results/05_filtering.csv) |
| 6 | Крупные платежи | 187 | [Открыть](query_results/06_filtering.csv) |
| 7 | Статусы посещаемости | 3 | [Открыть](query_results/07_aggregation.csv) |
| 8 | Участники команд | 24 | [Открыть](query_results/08_aggregation.csv) |
| 9 | Нагрузка тренеров | 20 | [Открыть](query_results/09_aggregation.csv) |
| 10 | Команды и тренеры | 24 | [Открыть](query_results/10_joins.csv) |
| 11 | Расписание соревнований | 0 | [Открыть](query_results/11_joins.csv) |
| 12 | Результаты соревнований | 30 | [Открыть](query_results/12_joins.csv) |
| 13 | Категории вместимости | 12 | [Открыть](query_results/13_case_update_delete.csv) |
| 14 | Статус спортсмена | 180 | [Открыть](query_results/14_case_update_delete.csv) |
| 15 | Процент посещаемости | 24 | [Открыть](query_results/15_business_analysis.csv) |
| 16 | Доход от абонементов | 2 | [Открыть](query_results/16_business_analysis.csv) |
| 17 | Рейтинг спортсменов | 10 | [Открыть](query_results/17_business_analysis.csv) |
| 18 | Медали по видам спорта | 10 | [Открыть](query_results/18_business_analysis.csv) |
| 19 | Состояние допусков | 180 | [Открыть](query_results/19_business_analysis.csv) |
| 20 | Поступления по способам оплаты | 3 | [Открыть](query_results/20_business_analysis.csv) |

## Ключевые наблюдения
- Вместимость объектов: первая строка результата — name: Facility 06; location: Almaty campus 6; capacity: 242.
- Нагрузка тренеров: первая строка результата — coach_id: 1; first_name: Coach1; last_name: Surname1; sessions: 59.
- Процент посещаемости: первая строка результата — name: Team 22; marks: 58; attendance_pct: 91.38.
- Доход от абонементов: первая строка результата — plan_name: Premium; paid_count: 187; revenue: 3740000.
- Рейтинг спортсменов: первая строка результата — athlete_id: 19; first_name: Athlete19; last_name: Family19; total_points: 332.5.
- Медали по видам спорта: первая строка результата — name: Athletics; gold: 5; silver: 5; bronze: 5.
- Поступления по способам оплаты: первая строка результата — method: cash; payment_count: 140; total_amount: 2275000.

Показатели относятся только к синтетическому набору данных, не к реальному спортивному клубу.
