-- Active: 1768756923107@@127.0.0.1@5432@amazon_sales
-- Objectives:
-- 1. Remove Duplicates
-- 2. Standardize the data
-- 3. Null values or blank values
-- 4. Remove any columns


SELECT * INTO amazon_sales_temp
FROM amazon_sales_1
;

DROP TABLE amazon_sales_temp;

SELECT * INTO amazon_sales_temp
FROM amazon_sales_1
;

SELECT *
FROM amazon_sales_temp
;


-- Removing Duplicates
SELECT *,
ROW_NUMBER() OVER (
    PARTITION BY product_id, product_name, category, discounted_price, actual_price, discount_percentage, rating, rating_count, about_product,
    user_id, user_name, review_id, review_title, review_content, img_link, product_link) AS row_num 
FROM amazon_sales_temp
;

WITH duplicates_cte AS (
    SELECT *,
ROW_NUMBER() OVER (
    PARTITION BY product_id, product_name, category, discounted_price, actual_price, discount_percentage, rating, rating_count, about_product,
    user_id, user_name, review_id, review_title, review_content, img_link, product_link) AS row_num 
FROM amazon_sales_temp
)
SELECT *
FROM duplicates_cte
WHERE row_num > 1
;

-- Standardizing the data
SELECT *
FROM amazon_sales_temp
;

SELECT product_id, TRIM(product_id)
FROM amazon_sales_temp
;

SELECT *, TRIM(product_name), TRIM(category), TRIM(rating), TRIM(review_title), TRIM(review_content), TrIM(review_id), TRIM(user_id), TRIM(user_name), TRIM(rating_count), TRIM(about_product)
FROM amazon_sales_temp
;

SELECT *
FROM amazon_sales_temp
;


-- ₹199

UPDATE amazon_sales_temp
SET about_product = REGEXP_REPLACE(about_product, '[\[\]]', '', 'g');

SELECT about_product
FROM amazon_sales_temp
;

UPDATE amazon_sales_temp
SET about_product = TRIM(about_product)
;

UPDATE amazon_sales_temp
SET about_product = REGEXP_REPLACE(
    about_product, '[^\x00-\x7F]',
    '',
    'g'
);

SELECT *
FROM amazon_sales_temp;

ALTER Table amazon_sales_temp DROP about_product;
ALTER Table amazon_sales_temp DROP user_id;
ALTER Table amazon_sales_temp DROP user_name;
ALTER Table amazon_sales_temp DROP review_id;
ALTER Table amazon_sales_temp DROP review_content;
ALTER Table amazon_sales_temp DROP review_title;
ALTER Table amazon_sales_temp DROP img_link;
ALTER Table amazon_sales_temp DROP product_link;

SELECT *
FROM amazon_sales_temp
;

ALTER TABLE amazon_sales_temp
ALTER COLUMN discounted_price TYPE NUMERIC(10, 2)
USING REGEXP_REPLACE(discounted_price, '[^0-9]', '', 'g')::INTEGER
;

ALTER TABLE amazon_sales_temp
ALTER COLUMN actual_price TYPE NUMERIC(10, 2)
USING REGEXP_REPLACE(actual_price, '[^0-9]', '', 'g')::INTEGER
;

ALTER TABLE amazon_sales_temp
ALTER COLUMN discount_percentage TYPE NUMERIC
USING (REGEXP_REPLACE(discount_percentage, '[^0-9]', '', 'g')::NUMERIC / 100)
;

SELECT discount_percentage::

ALTER Table amazon_sales_temp
ADD COLUMN current CHAR(3);

UPDATE amazon_sales_temp
SET current = 'INR'
;

SELECT TO_CHAR(discount_percentage, 'FMO.##') AS
discount_percentage
FROM amazon_sales_temp
;

ALTER Table amazon_sales_temp
ALTER COLUMN discount_percentage TYPE NUMERIC
USING discount_percentage::NUMERIC
;


ALTER TABLE amazon_sales_temp
ALTER COLUMN rating TYPE NUMERIC(2,1)
USING rating::NUMERIC
;

SELECT *
FROM amazon_sales_temp
WHERE rating = 'N/A'

SELECT * INTO amazon_sales1
FROM amazon_sales_temp
;

UPDATE amazon_sales1
SET rating = NULL
WHERE rating = '|'
;

ALTER TABLE amazon_sales1
ALTER COLUMN rating TYPE NUMERIC(2,1)
USING rating::NUMERIC
;

SELECT *
FROM amazon_sales1
;

SELECT rating_count
FROM amazon_sales1
WHERE REGEXP_REPLACE(rating_count, '[0-9,]', '', 'g') <> ''
;

ALTER TABLE amazon_sales1
ALTER COLUMN rating_count TYPE INTEGER
USING REGEXP_REPLACE(rating_count, ',', '', 'g')::NUMERIC
;
