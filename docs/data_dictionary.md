# E-Commerce Data Dictionary

Source: Olist Brazilian E-Commerce Public Dataset
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

Data types are inferred from raw CSV files.
Missing counts follow Pandas missing-value detection.
All monetary values are in BRL.

## Column Documentation

### olist_customers_dataset.csv

Rows: 99441

Columns: 5

| Column | Data Type | Missing | Missing % | Meaning and Application |
|---|---|---:|---:|---|
| customer_id | str | 0 | 0.00% | Order-linked customer identifier; customer-order joins |
| customer_unique_id | str | 0 | 0.00% | Persistent customer identifier; retention analysis |
| customer_zip_code_prefix | int64 | 0 | 0.00% | Customer postal prefix; geographic analysis |
| customer_city | str | 0 | 0.00% | Customer city; regional demand |
| customer_state | str | 0 | 0.00% | Customer state; regional performance |

### olist_geolocation_dataset.csv

Rows: 1000163

Columns: 5

| Column | Data Type | Missing | Missing % | Meaning and Application |
|---|---|---:|---:|---|
| geolocation_zip_code_prefix | int64 | 0 | 0.00% | Postal prefix; geographic matching |
| geolocation_lat | float64 | 0 | 0.00% | Latitude; geographical mapping |
| geolocation_lng | float64 | 0 | 0.00% | Longitude; geographical mapping |
| geolocation_city | str | 0 | 0.00% | Location city; geographic analysis |
| geolocation_state | str | 0 | 0.00% | Location state; geographic analysis |

### olist_order_items_dataset.csv

Rows: 112650

Columns: 7

| Column | Data Type | Missing | Missing % | Meaning and Application |
|---|---|---:|---:|---|
| order_id | str | 0 | 0.00% | Order identifier; transaction tracking and joins |
| order_item_id | int64 | 0 | 0.00% | Item sequence within an order; item identification |
| product_id | str | 0 | 0.00% | Product identifier; product performance |
| seller_id | str | 0 | 0.00% | Seller identifier; seller performance |
| shipping_limit_date | str | 0 | 0.00% | Seller dispatch deadline; fulfillment analysis |
| price | float64 | 0 | 0.00% | Item merchandise price in BRL; sales and leakage analysis |
| freight_value | float64 | 0 | 0.00% | Item freight charge in BRL; logistics analysis |

### olist_order_payments_dataset.csv

Rows: 103886

Columns: 5

| Column | Data Type | Missing | Missing % | Meaning and Application |
|---|---|---:|---:|---|
| order_id | str | 0 | 0.00% | Order identifier; transaction tracking and joins |
| payment_sequential | int64 | 0 | 0.00% | Payment sequence within an order |
| payment_type | str | 0 | 0.00% | Payment method; payment preference analysis |
| payment_installments | int64 | 0 | 0.00% | Number of installments; payment behavior |
| payment_value | float64 | 0 | 0.00% | Payment amount in BRL; payment analysis |

### olist_order_reviews_dataset.csv

Rows: 99224

Columns: 7

| Column | Data Type | Missing | Missing % | Meaning and Application |
|---|---|---:|---:|---|
| review_id | str | 0 | 0.00% | Review identifier; review tracking |
| order_id | str | 0 | 0.00% | Order identifier; transaction tracking and joins |
| review_score | int64 | 0 | 0.00% | Customer rating; satisfaction analysis |
| review_comment_title | str | 87656 | 88.34% | Review title; qualitative feedback |
| review_comment_message | str | 58247 | 58.70% | Review text; qualitative feedback |
| review_creation_date | str | 0 | 0.00% | Survey dispatch date; review timing |
| review_answer_timestamp | str | 0 | 0.00% | Review response timestamp; response timing |

### olist_orders_dataset.csv

Rows: 99441

Columns: 8

| Column | Data Type | Missing | Missing % | Meaning and Application |
|---|---|---:|---:|---|
| order_id | str | 0 | 0.00% | Order identifier; transaction tracking and joins |
| customer_id | str | 0 | 0.00% | Order-linked customer identifier; customer-order joins |
| order_status | str | 0 | 0.00% | Order lifecycle status; cancellation analysis |
| order_purchase_timestamp | str | 0 | 0.00% | Purchase timestamp; sales and retention trends |
| order_approved_at | str | 160 | 0.16% | Payment approval timestamp; processing time |
| order_delivered_carrier_date | str | 1783 | 1.79% | Carrier handover timestamp; logistics |
| order_delivered_customer_date | str | 2965 | 2.98% | Customer delivery timestamp; delivery duration |
| order_estimated_delivery_date | str | 0 | 0.00% | Expected delivery date; late delivery analysis |

### olist_products_dataset.csv

Rows: 32951

Columns: 9

| Column | Data Type | Missing | Missing % | Meaning and Application |
|---|---|---:|---:|---|
| product_id | str | 0 | 0.00% | Product identifier; product performance |
| product_category_name | str | 610 | 1.85% | Portuguese category name; category analysis |
| product_name_lenght | float64 | 610 | 1.85% | Product name character count; listing analysis |
| product_description_lenght | float64 | 610 | 1.85% | Description character count; listing analysis |
| product_photos_qty | float64 | 610 | 1.85% | Number of product photos; listing analysis |
| product_weight_g | float64 | 2 | 0.01% | Product weight in grams; logistics analysis |
| product_length_cm | float64 | 2 | 0.01% | Product length in centimeters; logistics |
| product_height_cm | float64 | 2 | 0.01% | Product height in centimeters; logistics |
| product_width_cm | float64 | 2 | 0.01% | Product width in centimeters; logistics |

### olist_sellers_dataset.csv

Rows: 3095

Columns: 4

| Column | Data Type | Missing | Missing % | Meaning and Application |
|---|---|---:|---:|---|
| seller_id | str | 0 | 0.00% | Seller identifier; seller performance |
| seller_zip_code_prefix | int64 | 0 | 0.00% | Seller postal prefix; geographic matching |
| seller_city | str | 0 | 0.00% | Seller city; regional seller analysis |
| seller_state | str | 0 | 0.00% | Seller state; regional seller analysis |

### product_category_name_translation.csv

Rows: 71

Columns: 2

| Column | Data Type | Missing | Missing % | Meaning and Application |
|---|---|---:|---:|---|
| product_category_name | str | 0 | 0.00% | Portuguese category name; category analysis |
| product_category_name_english | str | 0 | 0.00% | English category name; reporting |

## Key Validation

These are uniqueness checks, not enforced database constraints.

| Dataset | Key Columns | Missing Rows | Duplicate Rows | Unique and Non-null |
|---|---|---:|---:|---|
| olist_customers_dataset.csv | customer_id | 0 | 0 | True |
| olist_orders_dataset.csv | order_id | 0 | 0 | True |
| olist_order_items_dataset.csv | order_id, order_item_id | 0 | 0 | True |
| olist_order_payments_dataset.csv | order_id, payment_sequential | 0 | 0 | True |
| olist_order_reviews_dataset.csv | review_id | 0 | 1603 | False |
| olist_order_reviews_dataset.csv | review_id, order_id | 0 | 0 | True |
| olist_products_dataset.csv | product_id | 0 | 0 | True |
| olist_sellers_dataset.csv | seller_id | 0 | 0 | True |
| olist_geolocation_dataset.csv | geolocation_zip_code_prefix | 0 | 999120 | False |
| product_category_name_translation.csv | product_category_name | 0 | 0 | True |

## Proposed Relationships

- Orders.customer_id references Customers.customer_id.
- Order items, payments and reviews reference Orders.order_id.
- Order items.product_id references Products.product_id.
- Order items.seller_id references Sellers.seller_id.
- Products may match category translations using product_category_name.
- Customer and seller postal prefixes may match geolocation postal prefixes.
- Geolocation requires aggregation or justified deduplication before joining.
- Relationships require validation before constraints are enforced.
- customer_unique_id is used for customer retention analysis.