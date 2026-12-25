# Learning Log

## 2026-11-12
- Finished Intermediate Git
- Created dutch-weather-pipeline repo
- First commit and push
- Practised branches

## 2026-11-25
-SQL level test: window functions need more practice 
- Write fetch_weather.py (Open-Meteo to raw JSON)

## 2026-11-27
- Wrote transform_weather.py (JSON to pandas table, 336 rows)
- Set up VS Code with venv

## 2026-12-08
- Started Postgres in Docker, checked it with docker ps and pg_isready
- Moved credentials to .env, added .env.example as a template
- Opened and merged PR #4 (Postgres via Docker Compose)

## 2026-12-10
- Installed psycopg2-binary, sqlalchemy, python-dotenv
- Added station_id and loaded_at columns to the table
- Debugged "password authentication failed": a local Windows Postgres was also on port 5432, found it with netstat and tasklist, moved Docker to 5433
- Wrote load_to_postgres.py: 336 rows in weather_hourly, checked with psql
- Merged PR #5, Stage 1 done

## 2026-12-15
- Ran first SQL queries on real data in psql: daily avg/min/max (GROUP BY), hourly change (LAG + CTE)
- Learned: an alias can't be used in the same SELECT, but GROUP BY / ORDER BY can use it
- Found two data issues: forecast days in the table (dedup needed later), float noise in double precision
- Added sql/exploration.sql, merged PR #6

## 2026-12-17
- Fixed LAG query: COALESCE for the first-hour NULL, ROUND(::numeric, 1) for float noise
- Learned: NULL in any calculation gives NULL; choosing 0 vs NULL is a data decision, document it in a comment
- Learned: $ = Git Bash commands, weather=# = SQL inside psql
- Merged PR #7

## 2026-12-25
- Switched observed_at to UTC: local time repeats an hour in October and would break dedup (PR #9)
- Created raw_weather_hourly with my own CREATE TABLE: numeric types, NOT NULL, primary key incl. loaded_at
- Load now appends: 2 loads = 672 rows
- Wrote the dedup query myself (ROW_NUMBER + PARTITION BY + rn = 1), 336 rows
- Work in progress on feature/raw-table, view comes next