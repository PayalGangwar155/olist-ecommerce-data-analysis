
-- ============================================
-- OLIST E-COMMERCE ANALYSIS
-- DATABASE SCHEMA
-- ============================================

-- 1. CUSTOMERS TABLE
CREATE TABLE customers (
    customer_id VARCHAR2(50) PRIMARY KEY,
    customer_unique_id VARCHAR2(50),
    customer_zip_code_prefix NUMBER(10),
    customer_city VARCHAR2(100),
    customer_state VARCHAR2(10)
);

-- 2. SELLERS TABLE
CREATE TABLE sellers (
    seller_id VARCHAR2(50) PRIMARY KEY,
    seller_zip_code_prefix NUMBER(10),
    seller_city VARCHAR2(100),
    seller_state VARCHAR2(10)
);

-- 3. PRODUCTS TABLE
CREATE TABLE products (
    product_id VARCHAR2(50) PRIMARY KEY,
    product_category_name VARCHAR2(100),
    product_name_length NUMBER,
    product_description_length NUMBER,
    product_photos_qty NUMBER,
    product_weight_g NUMBER,
    product_length_cm NUMBER,
    product_height_cm NUMBER,
    product_width_cm NUMBER
);

-- 4. ORDERS TABLE
CREATE TABLE orders (
    order_id VARCHAR2(50) PRIMARY KEY,
    customer_id VARCHAR2(50),
    order_status VARCHAR2(30),
    order_purchase_timestamp TIMESTAMP,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- 5. ORDER ITEMS TABLE
CREATE TABLE order_items (
    order_id VARCHAR2(50),
    order_item_id NUMBER,
    product_id VARCHAR2(50),
    seller_id VARCHAR2(50),
    shipping_limit_date TIMESTAMP,
    price NUMBER(12,2),
    freight_value NUMBER(12,2),
    CONSTRAINT pk_order_items
        PRIMARY KEY (order_id, order_item_id),
    CONSTRAINT fk_items_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_items_product
        FOREIGN KEY (product_id) REFERENCES products(product_id),
    CONSTRAINT fk_items_seller
        FOREIGN KEY (seller_id) REFERENCES sellers(seller_id)
);

-- 6. PAYMENTS TABLE
CREATE TABLE payments (
    order_id VARCHAR2(50),
    payment_sequential NUMBER,
    payment_type VARCHAR2(30),
    payment_installments NUMBER,
    payment_value NUMBER(12,2),
    CONSTRAINT pk_payments
        PRIMARY KEY (order_id, payment_sequential),
    CONSTRAINT fk_payments_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- 7. REVIEWS TABLE
CREATE TABLE reviews (
    review_id VARCHAR2(50) PRIMARY KEY,
    order_id VARCHAR2(50),
    review_score NUMBER(1),
    review_comment_title VARCHAR2(500),
    review_comment_message VARCHAR2(2000),
    review_creation_date TIMESTAMP,
    review_answer_timestamp TIMESTAMP,
    CONSTRAINT fk_reviews_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- 8. GEOLOCATION TABLE
CREATE TABLE geolocation (
    geolocation_zip_code_prefix NUMBER(10),
    geolocation_lat NUMBER(12,8),
    geolocation_lng NUMBER(12,8),
    geolocation_city VARCHAR2(100),
    geolocation_state VARCHAR2(10)
);

-- 9. PRODUCT CATEGORY TRANSLATION TABLE
CREATE TABLE category_translation (
    product_category_name VARCHAR2(100) PRIMARY KEY,
    product_category_name_english VARCHAR2(100)
);

-- ============================================
-- END OF SCHEMA
-- ============================================
