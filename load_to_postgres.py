import os

from dotenv import load_dotenv
from sqlalchemy import create_engine, text

from transform_weather import load_latest_raw, to_dataframe

TABLE_NAME = "raw_weather_hourly"


def get_engine():
    load_dotenv()
    user = os.getenv("POSTGRES_USER")
    password = os.getenv("POSTGRES_PASSWORD")
    host = os.getenv("POSTGRES_HOST")
    port = os.getenv("POSTGRES_PORT")
    db = os.getenv("POSTGRES_DB")
    url = f"postgresql+psycopg2://{user}:{password}@{host}:{port}/{db}"
    return create_engine(url)


def load_dataframe(df, engine):
    df.to_sql(TABLE_NAME, engine, if_exists="append", index=False)


def count_rows(engine):
    with engine.connect() as conn:
        result = conn.execute(text(f"SELECT COUNT(*) FROM {TABLE_NAME}"))
        return result.scalar()


def main():
    engine = get_engine()
    data = load_latest_raw()
    df = to_dataframe(data)
    load_dataframe(df, engine)
    print(f"Loaded {count_rows(engine)} rows into {TABLE_NAME}")


if __name__ == "__main__":
    main()