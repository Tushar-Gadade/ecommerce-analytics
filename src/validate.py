import logging
import numpy as np
import pandas as pd

from .extract import ROOT


def validate_data(raw, tables):

    results = []

    def check(name, actual, expected=0, warning=False):
        status = (
            "PASS" if actual == expected
            else "WARN" if warning
            else "FAIL"
        )

        results.append({
            "check": name,
            "actual": actual,
            "expected": expected,
            "status": status
        })

    order_fact = tables["order_fact"]
    item_fact = tables["item_fact"]

    # 1. Row count validation

    removed_geo = raw["geolocation"].duplicated().sum()

    for name, df in raw.items():
        expected = len(df)

        if name == "geolocation":
            expected -= removed_geo

        check(f"{name}: row count", len(tables[name]), expected)

    check("Order fact rows", len(order_fact), len(raw["orders"]))
    check("Item fact rows", len(item_fact), len(raw["order_items"]))

    check(
        "Geolocation lookup rows",
        len(tables["geolocation_lookup"]),
        raw["geolocation"]["geolocation_zip_code_prefix"].nunique()
    )

    # 2. Key validation

    keys = {
        "customers": ["customer_id"],
        "orders": ["order_id"],
        "order_items": ["order_id", "order_item_id"],
        "order_payments": ["order_id", "payment_sequential"],
        "order_reviews": ["review_id", "order_id"],
        "products": ["product_id"],
        "sellers": ["seller_id"],
        "translation": ["product_category_name"],
        "order_fact": ["order_id"],
        "item_fact": ["order_id", "order_item_id"],
        "geolocation_lookup": ["geolocation_zip_code_prefix"]
    }

    for name, columns in keys.items():
        df = tables[name]

        check(
            f"{name}: missing key rows",
            df[columns].isna().any(axis=1).sum()
        )

        check(
            f"{name}: repeated key rows",
            df.duplicated(subset=columns, keep=False).sum()
        )

    check(
        "Remaining exact geolocation duplicates",
        tables["geolocation"].duplicated().sum()
    )

    # 3. Referential integrity

    relationships = [
        ("orders", "customer_id", "customers", "customer_id"),
        ("order_items", "order_id", "orders", "order_id"),
        ("order_payments", "order_id", "orders", "order_id"),
        ("order_reviews", "order_id", "orders", "order_id"),
        ("order_items", "product_id", "products", "product_id"),
        ("order_items", "seller_id", "sellers", "seller_id")
    ]

    for child, fk, parent, pk in relationships:
        values = tables[child][fk]
        parent_keys = tables[parent][pk]

        invalid = values.isna() | ~values.isin(parent_keys)

        check(
            f"{child}.{fk} -> {parent}",
            invalid.sum()
        )

    # 4. Status and numerical validation

    allowed_statuses = [
        "delivered", "shipped", "canceled", "unavailable",
        "invoiced", "processing", "created", "approved"
    ]

    check(
        "Invalid order statuses",
        (~order_fact["order_status"].isin(allowed_statuses)).sum()
    )

    check(
        "Negative item prices",
        (tables["order_items"]["price"] < 0).sum()
    )

    check(
        "Negative freight values",
        (tables["order_items"]["freight_value"] < 0).sum()
    )

    check(
        "Negative payment values",
        (tables["order_payments"]["payment_value"] < 0).sum()
    )

    check(
        "Invalid review scores",
        (~tables["order_reviews"]["review_score"].between(1, 5)
         ).fillna(True).sum()
    )

    # 5. Date consistency

    purchase = order_fact["order_purchase_timestamp"]
    actual = order_fact["order_delivered_customer_date"]
    carrier = order_fact["order_delivered_carrier_date"]
    estimated = order_fact["order_estimated_delivery_date"]

    delivered = order_fact["order_status"].eq("delivered")

    check("Carrier handover before purchase",
          (carrier < purchase).sum(), warning=True)

    check("Delivery before carrier handover",
          (actual < carrier).sum(), warning=True)

    check("Delivery before purchase",
          (actual < purchase).sum(), warning=True)

    check("Estimated delivery before purchase date",
          (estimated.dt.normalize() < purchase.dt.normalize()).sum(),
          warning=True)

    check("Delivered orders without delivery date",
          (delivered & actual.isna()).sum(), warning=True)

    check("Cancelled orders with delivery date",
          (order_fact["order_status"].eq("canceled")
           & actual.notna()).sum(), warning=True)

    valid_duration = (
        delivered
        & purchase.notna()
        & actual.notna()
        & (actual >= purchase)
    )

    valid_delay = valid_duration & estimated.notna()

    check(
        "Incorrect duration eligibility flags",
        (order_fact["valid_delivery_duration"] != valid_duration).sum()
    )

    check(
        "Incorrect delay eligibility flags",
        (order_fact["valid_late_delivery"] != valid_delay).sum()
    )

    check(
        "Negative valid delivery durations",
        order_fact["delivery_duration_days"].lt(0).sum()
    )

    check(
        "Late delivery classification coverage",
        order_fact["is_late"].notna().sum(),
        valid_delay.sum()
    )

    expected_late = (
        (actual.dt.normalize() > estimated.dt.normalize())
        .astype("boolean")
        .where(valid_delay)
    )

    check(
        "Late delivery classifications match dates",
        order_fact["is_late"].equals(expected_late),
        True
    )

    # 6. Optional reference coverage

    products = tables["products"]

    check(
        "Missing product categories",
        products["product_category_name"].isna().sum(),
        warning=True
    )

    check(
        "Untranslated product categories",
        products["category_translation_status"].eq("Untranslated").sum(),
        warning=True
    )

    check(
        "Missing reporting categories",
        products["product_category_reporting"].isna().sum()
    )

    geo_keys = tables["geolocation_lookup"]["geolocation_zip_code_prefix"]

    for name in ["customers", "sellers"]:
        column = f"{name[:-1]}_zip_code_prefix"

        check(
            f"{name}: unmatched postal prefixes",
            (~tables[name][column].isin(geo_keys)).sum(),
            warning=True
        )

    # 7. Monetary and record-count reconciliation

    fact = order_fact.set_index("order_id")

    for name, count_column in [
        ("order_items", "item_count"),
        ("order_payments", "payment_count"),
        ("order_reviews", "review_count")
    ]:
        expected_counts = (
            raw[name].groupby("order_id").size()
            .reindex(fact.index, fill_value=0)
        )

        check(
            f"{name}: per-order count mismatches",
            (fact[count_column] != expected_counts).sum()
        )

    source_items = raw["order_items"].copy()

    source_items["usable_price"] = source_items["price"].where(
        source_items["price"].ge(0)
    )

    comparisons = [
        (source_items, "usable_price", "merchandise_value"),
        (source_items, "freight_value", "total_freight"),
        (raw["order_payments"], "payment_value", "total_payment")
    ]

    monetary_lines = []

    for source, column, destination in comparisons:

        expected_values = (
            source.groupby("order_id")[column]
            .sum(min_count=1)
            .reindex(fact.index)
        )

        matches = np.isclose(
            expected_values.to_numpy(dtype=float, na_value=np.nan),
            fact[destination].to_numpy(dtype=float, na_value=np.nan),
            atol=0.01,
            rtol=0,
            equal_nan=True
        )

        check(
            f"{destination}: per-order monetary mismatches",
            (~matches).sum()
        )

        before = source[column].sum()
        after = fact[destination].sum()

        check(
            f"{destination}: total reconciliation",
            bool(np.isclose(before, after, atol=0.01, rtol=0)),
            True
        )

        monetary_lines.append(
            f"| {destination} | {before:.2f} | "
            f"{after:.2f} | {after - before:.2f} |"
        )

    check(
        "Item fact merchandise reconciliation",
        bool(np.isclose(
            source_items["usable_price"].sum(),
            item_fact["usable_item_price"].sum(),
            atol=0.01,
            rtol=0
        )),
        True
    )

    # 8. Generate the quality report

    report = pd.DataFrame(results)

    counts = report["status"].value_counts()

    passed = counts.get("PASS", 0)
    warnings = counts.get("WARN", 0)
    failed = counts.get("FAIL", 0)

    lines = [
        "# Data Quality Report",
        "",
        f"- Passed checks: {passed}",
        f"- Warnings: {warnings}",
        f"- Failed checks: {failed}",
        "",
        "## Validation Results",
        "",
        "| Check | Actual | Expected | Status |",
        "|---|---:|---:|---|"
    ]

    for row in report.itertuples(index=False):
        lines.append(
            f"| {row.check} | {row.actual} | "
            f"{row.expected} | {row.status} |"
        )

    lines.extend([
        "",
        "## Monetary Reconciliation (BRL)",
        "",
        "| Metric | Source | Transformed | Difference |",
        "|---|---:|---:|---:|",
        *monetary_lines,
        "",
        "## Removed Records",
        "",
        f"- Exact geolocation duplicates removed: {removed_geo}",
        f"- Orders removed: {len(raw['orders']) - len(order_fact)}",
        f"- Order items removed: {len(raw['order_items']) - len(item_fact)}",
        "",
        "## Data Handling Decisions",
        "",
        "- Preserve raw CSV files.",
        "- Retain orders with missing or inconsistent dates.",
        "- Exclude ineligible orders from delivery calculations.",
        "- Preserve untranslated categories and unknown locations.",
        "- Preserve legitimate zero monetary values.",
        "- Do not assume unknown merchandise values are zero.",
        "- Monetary totals cover all order statuses.",
        "- Warnings require review; they are not automatic deletions."
    ])

    path = ROOT / "reports" / "data_quality_report.md"

    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("\n".join(lines), encoding="utf-8")

    logging.info(
        "Data validation: %s passed, %s warnings, %s failed",
        passed, warnings, failed
    )

    logging.info("Quality report saved: %s", path)

    if failed > 0:
        raise ValueError("Critical data validation failed. See report.")

    return report