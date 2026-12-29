CREATE DATABASE olist_db CHARACTER SET utf8mb4;
USE olist_db;
SET GLOBAL local_infile = 1;

-- 1. Customers
CREATE TABLE customers (
    customer_id VARCHAR(32) PRIMARY KEY,
    customer_unique_id VARCHAR(32),
    customer_zip_code_prefix VARCHAR(5),
    customer_city VARCHAR(100),
    customer_state VARCHAR(2)
);

LOAD DATA LOCAL INFILE 'C:/Data Analyst Project/Olist Dataset/olist_customers_dataset.csv'
INTO TABLE customers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(customer_id, customer_unique_id, customer_zip_code_prefix,
 customer_city, @state)
SET customer_state = TRIM(TRAILING '\r' FROM @state);

-- 2. Orders
CREATE TABLE orders (
    order_id VARCHAR(32) PRIMARY KEY,
    customer_id VARCHAR(32),
    order_status VARCHAR(20),
    order_purchase_timestamp DATETIME,
    order_approved_at DATETIME,
    order_delivered_carrier_date DATETIME,
    order_delivered_customer_date DATETIME,
    order_estimated_delivery_date DATETIME
);

LOAD DATA LOCAL INFILE 'C:/Data Analyst Project/Olist Dataset/olist_orders_dataset.csv'
INTO TABLE orders
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(order_id, customer_id, order_status, order_purchase_timestamp,
 @approved, @carrier, @delivered, @estimated)
SET order_approved_at = NULLIF(@approved, ''),
    order_delivered_carrier_date = NULLIF(@carrier, ''),
    order_delivered_customer_date = NULLIF(@delivered, ''),
    order_estimated_delivery_date = NULLIF(TRIM(TRAILING '\r' FROM @estimated), '');

-- 3. Order items
CREATE TABLE order_items (
    order_id VARCHAR(32),
    order_item_id INT,
    product_id VARCHAR(32),
    seller_id VARCHAR(32),
    shipping_limit_date DATETIME,
    price DECIMAL(10,2),
    freight_value DECIMAL(10,2),
    PRIMARY KEY (order_id, order_item_id)
);

LOAD DATA LOCAL INFILE 'C:/Data Analyst Project/Olist Dataset/olist_order_items_dataset.csv'
INTO TABLE order_items
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(order_id, order_item_id, product_id, seller_id,
 shipping_limit_date, price, @freight)
SET freight_value = TRIM(TRAILING '\r' FROM @freight);

-- 4. Order payments
CREATE TABLE order_payments (
    order_id VARCHAR(32),
    payment_sequential INT,
    payment_type VARCHAR(20),
    payment_installments INT,
    payment_value DECIMAL(10,2),
    PRIMARY KEY (order_id, payment_sequential)
);

LOAD DATA LOCAL INFILE 'C:/Data Analyst Project/Olist Dataset/olist_order_payments_dataset.csv'
INTO TABLE order_payments
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(order_id, payment_sequential, payment_type,
 payment_installments, @value)
SET payment_value = TRIM(TRAILING '\r' FROM @value);

-- 5. Order reviews
CREATE TABLE order_reviews (
    review_id VARCHAR(32),
    order_id VARCHAR(32),
    review_score TINYINT,
    review_comment_title VARCHAR(100),
    review_comment_message TEXT,
    review_creation_date DATETIME,
    review_answer_timestamp DATETIME,
    PRIMARY KEY (review_id, order_id)
) CHARACTER SET utf8mb4;

LOAD DATA LOCAL INFILE 'C:/Data Analyst Project/Olist Dataset/olist_order_reviews_dataset.csv'
INTO TABLE order_reviews
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(review_id, order_id, review_score, @title, @message,
 review_creation_date, @answer)
SET review_comment_title = NULLIF(@title, ''),
    review_comment_message = NULLIF(@message, ''),
    review_answer_timestamp = NULLIF(TRIM(TRAILING '\r' FROM @answer), '');

-- 6. Products
CREATE TABLE products (
    product_id VARCHAR(32) PRIMARY KEY,
    product_category_name VARCHAR(100),
    product_name_length INT,
    product_description_length INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT
) CHARACTER SET utf8mb4;

LOAD DATA LOCAL INFILE 'C:/Data Analyst Project/Olist Dataset/olist_products_dataset.csv'
INTO TABLE products
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(product_id, @category, @name_len, @desc_len, @photos,
 @weight, @len, @height, @width)
SET product_category_name = NULLIF(@category, ''),
    product_name_length = NULLIF(@name_len, ''),
    product_description_length = NULLIF(@desc_len, ''),
    product_photos_qty = NULLIF(@photos, ''),
    product_weight_g = NULLIF(@weight, ''),
    product_length_cm = NULLIF(@len, ''),
    product_height_cm = NULLIF(@height, ''),
    product_width_cm = NULLIF(TRIM(TRAILING '\r' FROM @width), '');

-- 7. Sellers
CREATE TABLE sellers (
    seller_id VARCHAR(32) PRIMARY KEY,
    seller_zip_code_prefix VARCHAR(5),
    seller_city VARCHAR(100),
    seller_state VARCHAR(2)
) CHARACTER SET utf8mb4;

LOAD DATA LOCAL INFILE 'C:/Data Analyst Project/Olist Dataset/olist_sellers_dataset.csv'
INTO TABLE sellers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(seller_id, seller_zip_code_prefix, seller_city, @state)
SET seller_state = TRIM(TRAILING '\r' FROM @state);

-- 8. Category translation
CREATE TABLE category_translation (
    product_category_name VARCHAR(100) PRIMARY KEY,
    product_category_name_english VARCHAR(100)
) CHARACTER SET utf8mb4;

LOAD DATA LOCAL INFILE 'C:/Data Analyst Project/Olist Dataset/product_category_name_translation.csv'
INTO TABLE category_translation
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(product_category_name, @english)
SET product_category_name_english = TRIM(TRAILING '\r' FROM @english);

-- 9. Geolocation
CREATE TABLE geolocation (
    geolocation_zip_code_prefix VARCHAR(5),
    geolocation_lat DECIMAL(12,9),
    geolocation_lng DECIMAL(12,9),
    geolocation_city VARCHAR(100),
    geolocation_state VARCHAR(2)
) CHARACTER SET utf8mb4;

LOAD DATA LOCAL INFILE 'C:/Data Analyst Project/Olist Dataset/olist_geolocation_dataset.csv'
INTO TABLE geolocation
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(geolocation_zip_code_prefix, geolocation_lat, geolocation_lng,
 geolocation_city, @state)
SET geolocation_state = TRIM(TRAILING '\r' FROM @state);

-- ZIP-level table for Power BI maps
CREATE TABLE geo_zip AS
SELECT geolocation_zip_code_prefix AS zip_code_prefix,
       AVG(geolocation_lat) AS lat,
       AVG(geolocation_lng) AS lng
FROM geolocation
GROUP BY geolocation_zip_code_prefix;

ALTER TABLE geo_zip ADD PRIMARY KEY (zip_code_prefix);

-- =============================================
-- VALIDATION
-- Expected: 99441, 99441, 112650, 103886, 99224,
--           32951, 3095, 71, 1000163, 19015
-- =============================================
SELECT 'customers' AS table_name, COUNT(*) AS total FROM customers
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL SELECT 'order_reviews', COUNT(*) FROM order_reviews
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL SELECT 'category_translation', COUNT(*) FROM category_translation
UNION ALL SELECT 'geolocation', COUNT(*) FROM geolocation
UNION ALL SELECT 'geo_zip', COUNT(*) FROM geo_zip;

-- =============================================
-- ANALYSIS
-- =============================================
CREATE OR REPLACE VIEW sales_view AS
SELECT o.order_id, oi.order_item_id,
       DATE(o.order_purchase_timestamp) AS order_date,
       c.customer_unique_id, c.customer_state,
       oi.product_id, oi.seller_id, oi.price, oi.freight_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered';

-- 1. KPIs
SELECT COUNT(DISTINCT order_id) AS total_orders,
       COUNT(DISTINCT customer_unique_id) AS total_customers,
       ROUND(SUM(price), 2) AS total_sales,
       ROUND(SUM(freight_value), 2) AS total_freight,
       ROUND(SUM(price) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM sales_view;

-- 2. Monthly sales and growth
WITH monthly AS (
    SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
           COUNT(DISTINCT order_id) AS orders,
           SUM(price) AS sales
    FROM sales_view
    GROUP BY month
)
SELECT month, orders, ROUND(sales, 2) AS total_sales,
       ROUND((sales - LAG(sales) OVER (ORDER BY month))
             / LAG(sales) OVER (ORDER BY month) * 100, 2) AS growth_pct
FROM monthly
ORDER BY month;

-- 3. Top 10 categories
SELECT COALESCE(t.product_category_name_english,
                p.product_category_name, 'unknown') AS category,
       COUNT(DISTINCT s.order_id) AS total_orders,
       ROUND(SUM(s.price), 2) AS total_sales
FROM sales_view s
JOIN products p ON s.product_id = p.product_id
LEFT JOIN category_translation t
    ON p.product_category_name = t.product_category_name
GROUP BY category
ORDER BY total_sales DESC
LIMIT 10;

-- 4. Top 10 states
SELECT customer_state,
       COUNT(DISTINCT order_id) AS total_orders,
       ROUND(SUM(price), 2) AS total_sales,
       ROUND(SUM(price) / COUNT(DISTINCT order_id), 2) AS avg_order_value,
       ROUND(SUM(freight_value) / COUNT(DISTINCT order_id), 2) AS avg_freight
FROM sales_view
GROUP BY customer_state
ORDER BY total_sales DESC
LIMIT 10;

-- 5. Delivery delay vs review score
WITH reviews AS (
    SELECT order_id, AVG(review_score) AS score
    FROM order_reviews
    GROUP BY order_id
),
delivery AS (
    SELECT order_id,
           CASE WHEN DATE(order_delivered_customer_date)
                     > DATE(order_estimated_delivery_date)
                THEN 'Late' ELSE 'On Time' END AS delivery_status,
           DATEDIFF(order_delivered_customer_date,
                    order_purchase_timestamp) AS delivery_days
    FROM orders
    WHERE order_status = 'delivered'
      AND order_delivered_customer_date IS NOT NULL
)
SELECT d.delivery_status, COUNT(*) AS total_orders,
       ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER (), 2) AS order_pct,
       ROUND(AVG(d.delivery_days), 1) AS avg_delivery_days,
       ROUND(AVG(r.score), 2) AS avg_review_score
FROM delivery d
LEFT JOIN reviews r ON d.order_id = r.order_id
GROUP BY d.delivery_status;

-- 6. Repeat customers
SELECT COUNT(*) AS total_customers,
       SUM(order_count > 1) AS repeat_customers,
       ROUND(SUM(order_count > 1) * 100 / COUNT(*), 2) AS repeat_pct
FROM (
    SELECT customer_unique_id, COUNT(DISTINCT order_id) AS order_count
    FROM sales_view
    GROUP BY customer_unique_id
) AS x;