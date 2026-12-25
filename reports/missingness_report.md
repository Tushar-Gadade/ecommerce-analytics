# Missing Value Handling Report

## Missingness Profile and Treatment

| Dataset | Column | Missing | Missing % | Treatment |
|---|---|---:|---:|---|
| olist_order_reviews_dataset.csv | review_comment_title | 87656 | 88.34% | Retain NULL |
| olist_order_reviews_dataset.csv | review_comment_message | 58247 | 58.7% | Retain NULL |
| olist_orders_dataset.csv | order_delivered_customer_date | 2965 | 2.98% | Retain NULL |
| olist_products_dataset.csv | product_name_lenght | 610 | 1.85% | Retain NULL |
| olist_products_dataset.csv | product_category_name | 610 | 1.85% | Unknown in separate reporting column |
| olist_products_dataset.csv | product_description_lenght | 610 | 1.85% | Retain NULL |
| olist_products_dataset.csv | product_photos_qty | 610 | 1.85% | Retain NULL |
| olist_orders_dataset.csv | order_delivered_carrier_date | 1783 | 1.79% | Retain NULL |
| olist_orders_dataset.csv | order_approved_at | 160 | 0.16% | Retain NULL |
| olist_products_dataset.csv | product_weight_g | 2 | 0.01% | Retain NULL |
| olist_products_dataset.csv | product_length_cm | 2 | 0.01% | Retain NULL |
| olist_products_dataset.csv | product_height_cm | 2 | 0.01% | Retain NULL |
| olist_products_dataset.csv | product_width_cm | 2 | 0.01% | Retain NULL |

## Cleaning Results

- Product rows before: 32951
- Product rows after: 32951
- Missing reporting categories: 0

## Decisions

- Preserve missing review comments and timestamps.
- Preserve missing numerical product attributes.
- Preserve original product category values.
- Assign Unknown in a separate reporting category column.
- Do not convert recorded zero values to NULL.
- Do not delete records based solely on missing values.
- Investigate missing dates using order status.
- Raw CSV files remain unchanged.