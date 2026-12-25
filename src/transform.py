import pandas as pd
import logging


def standardize_data(raw):
    tables = {
        name: df.copy()
        for name, df in raw.items()
    }

    tables["geolocation"] = (
        tables["geolocation"]
        .drop_duplicates()
        .reset_index(drop=True)
    )

    date_fields = {
        "orders": [
            "order_purchase_timestamp",
            "order_approved_at",
            "order_delivered_carrier_date",
            "order_delivered_customer_date",
            "order_estimated_delivery_date"
        ],
        "order_items": ["shipping_limit_date"],
        "order_reviews": [
            "review_creation_date",
            "review_answer_timestamp"
        ]
    }

    integer_fields = {
        "order_items": ["order_item_id"],
        "order_payments": [
            "payment_sequential",
            "payment_installments"
        ],
        "order_reviews": ["review_score"],
        "products": [
            "product_name_lenght",
            "product_description_lenght",
            "product_photos_qty"
        ]
    }

    decimal_fields = {
        "order_items": ["price", "freight_value"],
        "order_payments": ["payment_value"],
        "products": [
            "product_weight_g", "product_length_cm",
            "product_height_cm", "product_width_cm"
        ],
        "geolocation": [
            "geolocation_lat", "geolocation_lng"
        ]
    }

    for name, df in tables.items():
        for col in df.columns:
            if col.endswith("_id") and col != "order_item_id":
                df[col] = df[col].astype("string").str.strip()

            elif col.endswith("_zip_code_prefix"):
                df[col] = df[col].astype("string").str.zfill(5)

                assert df[col].str.fullmatch(
                    r"\d{5}"
                ).fillna(False).all()

        for col in date_fields.get(name, []):
            converted = pd.to_datetime(df[col], errors="coerce")
            check_conversion(df[col], converted, col)
            df[col] = converted

        for col in integer_fields.get(name, []):
            converted = pd.to_numeric(df[col], errors="coerce")
            check_conversion(df[col], converted, col)
            df[col] = converted.astype("Int64")

        for col in decimal_fields.get(name, []):
            converted = pd.to_numeric(df[col], errors="coerce")
            check_conversion(df[col], converted, col)
            df[col] = converted.astype("float64")

    return tables


def check_conversion(original, converted, column):
    failed = original.notna() & converted.isna()

    if failed.any():
        raise ValueError(
            f"Invalid values in {column}: {failed.sum()}"
        )


def translate_categories(products, translation):
    products = products.copy()
    translation = translation.copy()

    for df in [products, translation]:
        df["product_category_name"] = (
            df["product_category_name"]
            .astype("string")
            .str.strip()
        )

    result = products.merge(
        translation,
        on="product_category_name",
        how="left",
        validate="many_to_one"
    )

    result["product_category_reporting"] = (
        result["product_category_name_english"]
        .fillna(result["product_category_name"])
        .fillna("Unknown")
    )

    result["category_translation_status"] = "Translated"

    result.loc[
        result["product_category_name_english"].isna(),
        "category_translation_status"
    ] = "Untranslated"

    result.loc[
        result["product_category_name"].isna(),
        "category_translation_status"
    ] = "Missing"

    return result


def transform_orders(df):
    result = df.copy()

    purchase = result["order_purchase_timestamp"]
    actual = result["order_delivered_customer_date"]
    estimated = result["order_estimated_delivery_date"]

    delivered = result["order_status"].eq("delivered")

    result["purchase_month"] = (
        purchase.dt.to_period("M").dt.to_timestamp()
    )

    result["purchase_year"] = purchase.dt.year.astype("Int64")

    valid_duration = (
        delivered
        & purchase.notna()
        & actual.notna()
        & (actual >= purchase)
    )

    valid_delay = valid_duration & estimated.notna()

    result["valid_delivery_duration"] = valid_duration
    result["valid_late_delivery"] = valid_delay

    result["delivery_duration_days"] = (
        (actual - purchase).dt.total_seconds() / 86400
    ).where(valid_duration)

    result["delivery_delay_days"] = (
        actual.dt.normalize() - estimated.dt.normalize()
    ).dt.days.where(valid_delay).astype("Int64")

    result["is_late"] = (
        result["delivery_delay_days"].gt(0)
        .astype("boolean")
    )

    return result


def sum_known(series):
    return series.sum(min_count=1)


def build_facts(tables):
    items = tables["order_items"].copy()
    payments = tables["order_payments"]
    reviews = tables["order_reviews"].copy()

    items["usable_item_price"] = items["price"].where(
        items["price"].ge(0)
    )

    reviews["valid_review_score"] = reviews["review_score"].where(
        reviews["review_score"].between(1, 5)
    )

    item_agg = items.groupby("order_id", as_index=False).agg(
        item_count=("order_item_id", "size"),
        known_item_price_count=("usable_item_price", "count"),
        merchandise_value=("usable_item_price", sum_known),
        total_freight=("freight_value", sum_known)
    )

    payment_agg = payments.groupby("order_id", as_index=False).agg(
        payment_count=("payment_sequential", "size"),
        total_payment=("payment_value", sum_known)
    )

    review_agg = reviews.groupby("order_id", as_index=False).agg(
        review_count=("review_id", "size"),
        order_review_score=("valid_review_score", "mean")
    )

    order_fact = tables["orders"].merge(
        tables["customers"],
        on="customer_id",
        how="left",
        validate="one_to_one"
    )

    for summary in [item_agg, payment_agg, review_agg]:
        order_fact = order_fact.merge(
            summary,
            on="order_id",
            how="left",
            validate="one_to_one"
        )

    count_columns = [
        "item_count",
        "known_item_price_count",
        "payment_count",
        "review_count"
    ]

    order_fact[count_columns] = (
        order_fact[count_columns].fillna(0).astype("Int64")
    )

    order_fact["has_complete_item_value"] = (
        order_fact["item_count"].gt(0)
        & order_fact["known_item_price_count"].eq(
            order_fact["item_count"]
        )
    )

    order_columns = [
        "order_id", "customer_id", "customer_unique_id",
        "customer_city", "customer_state", "order_status",
        "order_purchase_timestamp", "purchase_month",
        "purchase_year"
    ]

    item_fact = items.merge(
        order_fact[order_columns],
        on="order_id",
        how="left",
        validate="many_to_one"
    )

    item_fact = item_fact.merge(
        tables["products"][[
            "product_id",
            "product_category_reporting",
            "category_translation_status"
        ]],
        on="product_id",
        how="left",
        validate="many_to_one"
    )

    item_fact = item_fact.merge(
        tables["sellers"][[
            "seller_id", "seller_city", "seller_state"
        ]],
        on="seller_id",
        how="left",
        validate="many_to_one"
    )

    return order_fact, item_fact


def build_geolocation_lookup(df):
    geo = df.copy()

    valid = (
        geo["geolocation_lat"].between(-90, 90)
        & geo["geolocation_lng"].between(-180, 180)
    )

    geo["valid_latitude"] = geo["geolocation_lat"].where(valid)
    geo["valid_longitude"] = geo["geolocation_lng"].where(valid)

    return geo.groupby(
        "geolocation_zip_code_prefix", as_index=False
    ).agg(
        latitude=("valid_latitude", "median"),
        longitude=("valid_longitude", "median"),
        coordinate_observations=("valid_latitude", "count")
    )


def transform_data(raw):
    tables = standardize_data(raw)
    logging.info("Standardization completed")

    tables["products"] = translate_categories(
        tables["products"], tables["translation"]
    )

    tables["orders"] = transform_orders(tables["orders"])

    order_fact, item_fact = build_facts(tables)

    tables["order_fact"] = order_fact
    tables["item_fact"] = item_fact

    tables["geolocation_lookup"] = build_geolocation_lookup(
        tables["geolocation"]
    )

    logging.info("Transformation completed")

    return tables