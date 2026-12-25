# Data Quality Report

- Passed checks: 64
- Warnings: 8
- Failed checks: 0

## Validation Results

| Check | Actual | Expected | Status |
|---|---:|---:|---|
| customers: row count | 99441 | 99441 | PASS |
| orders: row count | 99441 | 99441 | PASS |
| order_items: row count | 112650 | 112650 | PASS |
| order_payments: row count | 103886 | 103886 | PASS |
| order_reviews: row count | 99224 | 99224 | PASS |
| products: row count | 32951 | 32951 | PASS |
| sellers: row count | 3095 | 3095 | PASS |
| geolocation: row count | 738332 | 738332 | PASS |
| translation: row count | 71 | 71 | PASS |
| Order fact rows | 99441 | 99441 | PASS |
| Item fact rows | 112650 | 112650 | PASS |
| Geolocation lookup rows | 19015 | 19015 | PASS |
| customers: missing key rows | 0 | 0 | PASS |
| customers: repeated key rows | 0 | 0 | PASS |
| orders: missing key rows | 0 | 0 | PASS |
| orders: repeated key rows | 0 | 0 | PASS |
| order_items: missing key rows | 0 | 0 | PASS |
| order_items: repeated key rows | 0 | 0 | PASS |
| order_payments: missing key rows | 0 | 0 | PASS |
| order_payments: repeated key rows | 0 | 0 | PASS |
| order_reviews: missing key rows | 0 | 0 | PASS |
| order_reviews: repeated key rows | 0 | 0 | PASS |
| products: missing key rows | 0 | 0 | PASS |
| products: repeated key rows | 0 | 0 | PASS |
| sellers: missing key rows | 0 | 0 | PASS |
| sellers: repeated key rows | 0 | 0 | PASS |
| translation: missing key rows | 0 | 0 | PASS |
| translation: repeated key rows | 0 | 0 | PASS |
| order_fact: missing key rows | 0 | 0 | PASS |
| order_fact: repeated key rows | 0 | 0 | PASS |
| item_fact: missing key rows | 0 | 0 | PASS |
| item_fact: repeated key rows | 0 | 0 | PASS |
| geolocation_lookup: missing key rows | 0 | 0 | PASS |
| geolocation_lookup: repeated key rows | 0 | 0 | PASS |
| Remaining exact geolocation duplicates | 0 | 0 | PASS |
| orders.customer_id -> customers | 0 | 0 | PASS |
| order_items.order_id -> orders | 0 | 0 | PASS |
| order_payments.order_id -> orders | 0 | 0 | PASS |
| order_reviews.order_id -> orders | 0 | 0 | PASS |
| order_items.product_id -> products | 0 | 0 | PASS |
| order_items.seller_id -> sellers | 0 | 0 | PASS |
| Invalid order statuses | 0 | 0 | PASS |
| Negative item prices | 0 | 0 | PASS |
| Negative freight values | 0 | 0 | PASS |
| Negative payment values | 0 | 0 | PASS |
| Invalid review scores | 0 | 0 | PASS |
| Carrier handover before purchase | 166 | 0 | WARN |
| Delivery before carrier handover | 23 | 0 | WARN |
| Delivery before purchase | 0 | 0 | PASS |
| Estimated delivery before purchase date | 0 | 0 | PASS |
| Delivered orders without delivery date | 8 | 0 | WARN |
| Cancelled orders with delivery date | 6 | 0 | WARN |
| Incorrect duration eligibility flags | 0 | 0 | PASS |
| Incorrect delay eligibility flags | 0 | 0 | PASS |
| Negative valid delivery durations | 0 | 0 | PASS |
| Late delivery classification coverage | 96470 | 96470 | PASS |
| Late delivery classifications match dates | True | True | PASS |
| Missing product categories | 610 | 0 | WARN |
| Untranslated product categories | 13 | 0 | WARN |
| Missing reporting categories | 0 | 0 | PASS |
| customers: unmatched postal prefixes | 278 | 0 | WARN |
| sellers: unmatched postal prefixes | 7 | 0 | WARN |
| order_items: per-order count mismatches | 0 | 0 | PASS |
| order_payments: per-order count mismatches | 0 | 0 | PASS |
| order_reviews: per-order count mismatches | 0 | 0 | PASS |
| merchandise_value: per-order monetary mismatches | 0 | 0 | PASS |
| merchandise_value: total reconciliation | True | True | PASS |
| total_freight: per-order monetary mismatches | 0 | 0 | PASS |
| total_freight: total reconciliation | True | True | PASS |
| total_payment: per-order monetary mismatches | 0 | 0 | PASS |
| total_payment: total reconciliation | True | True | PASS |
| Item fact merchandise reconciliation | True | True | PASS |

## Monetary Reconciliation (BRL)

| Metric | Source | Transformed | Difference |
|---|---:|---:|---:|
| merchandise_value | 13591643.70 | 13591643.70 | 0.00 |
| total_freight | 2251909.54 | 2251909.54 | 0.00 |
| total_payment | 16008872.12 | 16008872.12 | 0.00 |

## Removed Records

- Exact geolocation duplicates removed: 261831
- Orders removed: 0
- Order items removed: 0

## Data Handling Decisions

- Preserve raw CSV files.
- Retain orders with missing or inconsistent dates.
- Exclude ineligible orders from delivery calculations.
- Preserve untranslated categories and unknown locations.
- Preserve legitimate zero monetary values.
- Do not assume unknown merchandise values are zero.
- Monetary totals cover all order statuses.
- Warnings require review; they are not automatic deletions.