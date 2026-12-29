import logging

from sqlalchemy import inspect, text

from .extract import ROOT, extract_data
from .transform import transform_data
from .validate import validate_data
from .db import get_engine


PROCESSED_PATH = ROOT / "data" / "processed"

LOAD_ORDER = [
    "customers",
    "sellers",
    "translation",
    "geolocation",
    "geolocation_lookup",
    "products",
    "orders",
    "order_items",
    "order_payments",
    "order_reviews",
    "order_fact",
    "item_fact",
]


def save_processed_data(tables):
    PROCESSED_PATH.mkdir(parents=True, exist_ok=True)

    for name, df in tables.items():
        path = PROCESSED_PATH / f"{name}.csv"

        df.to_csv(path, index=False, encoding="utf-8")

        logging.info("Saved %s: %s", name, df.shape)


def load_postgres_table(df, table_name, connection):
    if not inspect(connection).has_table(
        table_name, schema="public"
    ):
        raise ValueError(
            f"Destination table does not exist: {table_name}"
        )

    df.to_sql(
        name=table_name,
        con=connection,
        schema="public",
        if_exists="append",
        index=False,
        chunksize=1000,
    )


def load_database(tables):
    engine = get_engine()

    try:
        with engine.begin() as conn:

            database = conn.execute(
                text("SELECT current_database()")
            ).scalar_one()

            if database not in {"ecommerce_analytics", "ecommerce_analytics_repro"}:
                raise ValueError(
                    f"Unexpected database: {database}"
                )

            if set(tables) != set(LOAD_ORDER):
                raise ValueError("Unexpected dataset structure")

            table_list = ", ".join(
                f"public.{name}" for name in LOAD_ORDER
            )

            conn.execute(
                text(f"TRUNCATE TABLE {table_list}")
            )

            logging.info("Existing database records cleared")

            for name in LOAD_ORDER:
                df = tables[name]

                load_postgres_table(df, name, conn)

                actual = conn.execute(
                    text(f"SELECT COUNT(*) FROM public.{name}")
                ).scalar_one()

                expected = len(df)

                if actual != expected:
                    raise ValueError(
                        f"{name}: expected {expected}, found {actual}"
                    )

                logging.info(
                    "Loaded and verified %s: %s rows",
                    name,
                    actual,
                )

        logging.info("Database transaction committed")

    finally:
        engine.dispose()


def main():
    logging.basicConfig(
        level=logging.INFO,
        format="%(asctime)s | %(levelname)s | %(message)s",
    )

    try:
        raw = extract_data()
        tables = transform_data(raw)

        validate_data(raw, tables)
        save_processed_data(tables)
        load_database(tables)

        logging.info("ETL pipeline completed successfully")

    except Exception:
        logging.exception("ETL pipeline failed")
        raise


if __name__ == "__main__":
    main()