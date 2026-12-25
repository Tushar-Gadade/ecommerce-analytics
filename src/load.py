import logging
import numpy as np
from .validate import validate_data

from .extract import ROOT, extract_data
from .transform import transform_data

PROCESSED_PATH = ROOT / "data" / "processed"


def validate_basic(raw, tables):
    orders = tables["order_fact"]
    items = tables["item_fact"]
    geo = tables["geolocation_lookup"]

    assert len(orders) == len(raw["orders"])
    assert orders["order_id"].notna().all()
    assert orders["order_id"].is_unique

    assert len(items) == len(raw["order_items"])

    assert not items.duplicated(
        subset=["order_id", "order_item_id"]
    ).any()

    assert items["order_status"].notna().all()

    assert len(geo) == raw["geolocation"][
        "geolocation_zip_code_prefix"
    ].nunique()

    assert geo["geolocation_zip_code_prefix"].is_unique

    assert orders["item_count"].sum() == len(raw["order_items"])
    assert orders["payment_count"].sum() == len(raw["order_payments"])
    assert orders["review_count"].sum() == len(raw["order_reviews"])

    source_price = raw["order_items"]["price"].where(
        raw["order_items"]["price"].ge(0)
    ).sum()

    comparisons = [
        (source_price, orders["merchandise_value"].sum()),
        (source_price, items["usable_item_price"].sum()),
        (
            raw["order_items"]["freight_value"].sum(),
            orders["total_freight"].sum()
        ),
        (
            raw["order_payments"]["payment_value"].sum(),
            orders["total_payment"].sum()
        )
    ]

    for source, result in comparisons:
        assert np.isclose(
            source, result, atol=0.01, rtol=0
        )

    logging.info("Basic validation passed")


def save_processed_data(tables):
    PROCESSED_PATH.mkdir(parents=True, exist_ok=True)

    for name, df in tables.items():
        path = PROCESSED_PATH / f"{name}.csv"

        df.to_csv(path, index=False, encoding="utf-8")

        logging.info("Saved %s: %s", name, df.shape)


def load_postgres_table(df, table_name, connection):
    from sqlalchemy import inspect

    if not inspect(connection).has_table(table_name, schema="public"):
        raise ValueError(f"Destination table does not exist: {table_name}")

    df.to_sql(
        name=table_name,
        con=connection,
        schema="public",
        if_exists="append",
        index=False,
        chunksize=1000
    )


def main():
    logging.basicConfig(
        level=logging.INFO,
        format="%(asctime)s | %(levelname)s | %(message)s"
    )

    try:
        raw = extract_data()
        tables = transform_data(raw)

        validate_data(raw, tables)
        save_processed_data(tables)

        logging.info("ETL pipeline completed successfully")

    except Exception:
        logging.exception("ETL pipeline failed")
        raise


if __name__ == "__main__":
    main()