# Dutch Weather Pipeline

An end-to-end data pipeline for hourly weather data in Amsterdam: extract from an API, transform with pandas, load into Postgres. The goal is clean, deduplicated tables and a next-day temperature prediction.

## Architecture

```
Open-Meteo API → fetch_weather.py → transform_weather.py → load_to_postgres.py → Postgres (Docker)
                 Extract (raw JSON)  Transform (pandas)     Load (weather_hourly)
```

## Tech stack

Python, pandas, requests, SQLAlchemy, PostgreSQL 16, Docker Compose.
Planned: dbt, Airflow.

## How to run

```bash
git clone https://github.com/FatmaBozova/dutch-weather-pipeline.git
cd dutch-weather-pipeline
python -m venv .venv
source .venv/Scripts/activate    # Windows Git Bash
pip install -r requirements.txt
cp .env.example .env             # then set your own password
docker compose up -d
python fetch_weather.py
python load_to_postgres.py
```

Example queries: [sql/exploration.sql](sql/exploration.sql)

## Project status

- [x] Stage 1: Extract, transform and load into Postgres
- [ ] Stage 2: dbt models, incremental loads, deduplication
- [ ] Stage 3: Daily scheduling with Airflow
- [ ] Stage 4: Cloud deployment, ML layer for next-day temperature

## Notes

- Loads currently replace the full table; incremental loading comes in Stage 2.
- Postgres runs on port 5433 (set in `.env`).

Weather data by [Open-Meteo.com](https://open-meteo.com/).