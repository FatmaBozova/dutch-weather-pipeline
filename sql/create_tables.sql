-- Raw layer: every load is appended, nothing is overwritten
CREATE TABLE IF NOT EXISTS raw_weather_hourly (
    station_id        text          NOT NULL,
    observed_at       timestamptz   NOT NULL,
    temperature_c     numeric(4, 1),
    precipitation_mm  numeric(5, 1),
    wind_speed_kmh    numeric(5, 1),
    loaded_at         timestamptz   NOT NULL,
    PRIMARY KEY (station_id, observed_at, loaded_at)
);