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