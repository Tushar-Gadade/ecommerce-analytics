BEGIN;

CREATE TABLE public.customers (
    customer_id TEXT PRIMARY KEY,
    customer_unique_id TEXT NOT NULL,
    customer_zip_code_prefix VARCHAR(5) NOT NULL,
    customer_city TEXT,
    customer_state VARCHAR(2),
    CHECK (customer_zip_code_prefix ~ '^[0-9]{5}$')
);

CREATE TABLE public.sellers (
    seller_id TEXT PRIMARY KEY,
    seller_zip_code_prefix VARCHAR(5) NOT NULL,
    seller_city TEXT,
    seller_state VARCHAR(2),
    CHECK (seller_zip_code_prefix ~ '^[0-9]{5}$')
);

CREATE TABLE public.translation (
    product_category_name TEXT PRIMARY KEY,
    product_category_name_english TEXT NOT NULL
);

CREATE TABLE public.geolocation (
    geolocation_zip_code_prefix VARCHAR(5) NOT NULL,
    geolocation_lat DOUBLE PRECISION,
    geolocation_lng DOUBLE PRECISION,
    geolocation_city TEXT,
    geolocation_state VARCHAR(2),
    CHECK (geolocation_zip_code_prefix ~ '^[0-9]{5}$')
);

CREATE TABLE public.geolocation_lookup (
    geolocation_zip_code_prefix VARCHAR(5) PRIMARY KEY,
    latitude DOUBLE PRECISION CHECK (latitude BETWEEN -90 AND 90),
    longitude DOUBLE PRECISION CHECK (longitude BETWEEN -180 AND 180),
    coordinate_observations INTEGER NOT NULL
        CHECK (coordinate_observations >= 0),
    CHECK (geolocation_zip_code_prefix ~ '^[0-9]{5}$')
);

CREATE TABLE public.products (
    product_id TEXT PRIMARY KEY,
    product_category_name TEXT,
    product_name_lenght INTEGER,
    product_description_lenght INTEGER,
    product_photos_qty INTEGER,
    product_weight_g DOUBLE PRECISION,
    product_length_cm DOUBLE PRECISION,
    product_height_cm DOUBLE PRECISION,
    product_width_cm DOUBLE PRECISION,
    product_category_name_english TEXT,
    product_category_reporting TEXT NOT NULL,
    category_translation_status TEXT NOT NULL
        CHECK (
            category_translation_status IN
            ('Translated', 'Untranslated', 'Missing')
        )
);

CREATE TABLE public.orders (
    order_id TEXT PRIMARY KEY,
    customer_id TEXT NOT NULL
        REFERENCES public.customers(customer_id),
    order_status TEXT NOT NULL
        CHECK (
            order_status IN (
                'delivered', 'shipped', 'canceled',
                'unavailable', 'invoiced', 'processing',
                'created', 'approved'
            )
        ),
    order_purchase_timestamp TIMESTAMP NOT NULL,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP,
    purchase_month DATE NOT NULL,
    purchase_year INTEGER NOT NULL,
    valid_delivery_duration BOOLEAN NOT NULL,
    valid_late_delivery BOOLEAN NOT NULL,
    delivery_duration_days DOUBLE PRECISION
        CHECK (delivery_duration_days >= 0),
    delivery_delay_days INTEGER,
    is_late BOOLEAN
);


CREATE TABLE public.order_items (
    order_id TEXT REFERENCES public.orders(order_id),
    order_item_id INTEGER CHECK (order_item_id > 0),
    product_id TEXT NOT NULL
        REFERENCES public.products(product_id),
    seller_id TEXT NOT NULL
        REFERENCES public.sellers(seller_id),
    shipping_limit_date TIMESTAMP,
    price NUMERIC(12,2) CHECK (price >= 0),
    freight_value NUMERIC(12,2) CHECK (freight_value >= 0),

    PRIMARY KEY (order_id, order_item_id)
);

CREATE TABLE public.order_payments (
    order_id TEXT REFERENCES public.orders(order_id),
    payment_sequential INTEGER,
    payment_type TEXT,
    payment_installments INTEGER,
    payment_value NUMERIC(12,2) CHECK (payment_value >= 0),

    PRIMARY KEY (order_id, payment_sequential)
);

CREATE TABLE public.order_reviews (
    review_id TEXT,
    order_id TEXT REFERENCES public.orders(order_id),
    review_score INTEGER NOT NULL
        CHECK (review_score BETWEEN 1 AND 5),
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date TIMESTAMP,
    review_answer_timestamp TIMESTAMP,

    PRIMARY KEY (review_id, order_id)
);

CREATE TABLE public.order_fact (
    order_id TEXT PRIMARY KEY
        REFERENCES public.orders(order_id),
    customer_id TEXT NOT NULL
        REFERENCES public.customers(customer_id),
    order_status TEXT NOT NULL,
    order_purchase_timestamp TIMESTAMP NOT NULL,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP,
    purchase_month DATE NOT NULL,
    purchase_year INTEGER NOT NULL,
    valid_delivery_duration BOOLEAN NOT NULL,
    valid_late_delivery BOOLEAN NOT NULL,
    delivery_duration_days DOUBLE PRECISION
        CHECK (delivery_duration_days >= 0),
    delivery_delay_days INTEGER,
    is_late BOOLEAN,
    customer_unique_id TEXT NOT NULL,
    customer_zip_code_prefix VARCHAR(5) NOT NULL,
    customer_city TEXT,
    customer_state VARCHAR(2),
    item_count INTEGER NOT NULL CHECK (item_count >= 0),
    known_item_price_count INTEGER NOT NULL
        CHECK (known_item_price_count >= 0),
    merchandise_value NUMERIC(14,2)
        CHECK (merchandise_value >= 0),
    total_freight NUMERIC(14,2)
        CHECK (total_freight >= 0),
    payment_count INTEGER NOT NULL CHECK (payment_count >= 0),
    total_payment NUMERIC(14,2)
        CHECK (total_payment >= 0),
    review_count INTEGER NOT NULL CHECK (review_count >= 0),
    order_review_score DOUBLE PRECISION
        CHECK (order_review_score BETWEEN 1 AND 5),
    has_complete_item_value BOOLEAN NOT NULL,

    CHECK (known_item_price_count <= item_count),

    CHECK (
        has_complete_item_value =
        (item_count > 0 AND known_item_price_count = item_count)
    )
);

CREATE TABLE public.item_fact (
    order_id TEXT REFERENCES public.order_fact(order_id),
    order_item_id INTEGER,
    product_id TEXT NOT NULL
        REFERENCES public.products(product_id),
    seller_id TEXT NOT NULL
        REFERENCES public.sellers(seller_id),
    shipping_limit_date TIMESTAMP,
    price NUMERIC(12,2) CHECK (price >= 0),
    freight_value NUMERIC(12,2) CHECK (freight_value >= 0),
    usable_item_price NUMERIC(12,2)
        CHECK (usable_item_price >= 0),
    customer_id TEXT NOT NULL
        REFERENCES public.customers(customer_id),
    customer_unique_id TEXT NOT NULL,
    customer_city TEXT,
    customer_state VARCHAR(2),
    order_status TEXT NOT NULL,
    order_purchase_timestamp TIMESTAMP NOT NULL,
    purchase_month DATE NOT NULL,
    purchase_year INTEGER NOT NULL,
    product_category_reporting TEXT NOT NULL,
    category_translation_status TEXT NOT NULL,
    seller_city TEXT,
    seller_state VARCHAR(2),

    PRIMARY KEY (order_id, order_item_id),

    FOREIGN KEY (order_id, order_item_id)
        REFERENCES public.order_items(order_id, order_item_id)
);

COMMIT;