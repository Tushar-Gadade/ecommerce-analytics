from pathlib import Path
import logging
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
RAW_PATH = ROOT / "data" / "raw"

FILES = {
    name: f"olist_{name}_dataset.csv"
    for name in [
        "customers", "orders", "order_items",
        "order_payments", "order_reviews",
        "products", "sellers", "geolocation"
    ]
}

FILES["translation"] = "product_category_name_translation.csv"

IDENTIFIERS = {
    "customers": [
        "customer_id", "customer_unique_id",
        "customer_zip_code_prefix"
    ],
    "orders": ["order_id", "customer_id"],
    "order_items": ["order_id", "product_id", "seller_id"],
    "order_payments": ["order_id"],
    "order_reviews": ["review_id", "order_id"],
    "products": ["product_id"],
    "sellers": ["seller_id", "seller_zip_code_prefix"],
    "geolocation": ["geolocation_zip_code_prefix"]
}


def extract_data():
    datasets = {}

    for name, filename in FILES.items():
        path = RAW_PATH / filename

        if not path.is_file():
            raise FileNotFoundError(path)

        dtypes = {
            col: "string"
            for col in IDENTIFIERS.get(name, [])
        }

        datasets[name] = pd.read_csv(path, dtype=dtypes)

        logging.info(
            "Extracted %s: %s",
            name, datasets[name].shape
        )

    return datasets