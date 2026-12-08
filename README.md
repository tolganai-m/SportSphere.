# SportSphere — PostgreSQL Sports Club Analytics

Реляционная база спортивного клуба: 15 таблиц, 4306 тестовых записей, 20 SELECT-задач. Только SQL, без FastAPI, backend, frontend и Python.

## Запуск в pgAdmin 4
1. Подключитесь к PostgreSQL. В Query Tool базы `postgres` выполните `CREATE DATABASE sports_club_db;` отдельно, вне транзакции.
2. Обновите список Databases и откройте Query Tool именно для `sports_club_db`.
3. Откройте и выполните `database/01_create_tables.sql` (F5).
4. Выполните `database/02_insert_data.sql` (F5). Исходные ID сохраняются, последовательности синхронизируются.
5. Выполните `database/03_constraints.sql` для проверки структуры и количества строк.
6. Откройте файлы `queries/` по порядку. Выделяйте один SELECT и нажимайте F5; результат появится в Data Output. При необходимости экспортируйте CSV кнопкой Save results to file.

Создавайте проект в пустой базе: повторный запуск CREATE/INSERT на уже заполненной базе вызовет ошибки.

## Структура
- `docs/` — постановка задачи, словарь данных, ERD, разбор запросов и PDF-отчёт.
- `database/` — DDL, заполнение и проверка ограничений.
- `queries/` — 6 тематических файлов, 20 задач. Имя `05_case_update_delete.sql` сохранено как в образце, но внутри только CASE + SELECT.
- `results/` — CSV по каждой задаче, количество записей и выводы.
- `presentation/` — PDF для защиты.

## Материалы
- [Разбор задач и вопросы преподавателя](docs/defense_guide.md)
- [Описание базы](docs/database_documentation.md)
- [ER-диаграмма](docs/erd.png)
- [Отчёт](docs/final_report.pdf)
- [Результаты](results/analysis_summary.md)
- [Презентация](presentation/final_presentation.pdf)

## Проверка
CSV-файлы рассчитаны заново из исходных INSERT в SQLite (совместимая тестовая схема: убран PostgreSQL IDENTITY, пропущен setval). Все 20 SELECT выполнены без ошибок, проверка внешних ключей и целостности пройдена. На PostgreSQL запросы не запускались: сервер в среде отсутствует. Формат чисел может отличаться; проверьте в pgAdmin. Пустое поле CSV означает SQL NULL (в этих выборках).

## GitHub
В корне папки выполните `git init`, `git add .`, `git commit -m "Add SportSphere PostgreSQL analytics"`, `git branch -M main`, `git remote add origin <URL>`, `git push -u origin main`. Для существующего репозитория проверьте `git remote -v`; не добавляйте второй origin.
