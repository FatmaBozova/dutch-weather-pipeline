-- Exploration queries on weather_hourly
-- Run in psql: docker exec -it weather_postgres psql -U weather -d weather

-- Q1: Daily average, min and max temperature
SELECT
    observed_at::date AS date,
    ROUND(AVG(temperature_c)::numeric, 1) AS avg_temp,
    MIN(temperature_c) AS min_temp,
    MAX(temperature_c) AS max_temp
FROM weather_hourly
GROUP BY date
ORDER BY date;

-- Q2: Hourly temperature change (LAG)
-- First hour has no previous hour: change is set to 0 (COALESCE)
-- ROUND to 1 decimal removes float noise from double precision
WITH temp_chng AS (
    SELECT
        observed_at,
        temperature_c,
        LAG(temperature_c) OVER (ORDER BY observed_at) AS prev_temp
    FROM weather_hourly
)
SELECT
    observed_at,
    temperature_c,
    prev_temp,
    COALESCE(ROUND((temperature_c - prev_temp)::numeric,1),0) AS temp_change
FROM temp_chng
ORDER BY observed_at
LIMIT 5;