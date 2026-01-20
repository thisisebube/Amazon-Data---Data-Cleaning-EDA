--Row Count

SELECT COUNT(*) AS total_products
FROM amazon_sales1
;

-- Check missing values in columns
SELECT COUNT(*) FILTER (WHERE actual_price IS NULL) AS missing_actual_price,
COUNT(*) FILTER (WHERE discounted_price IS NULL) AS missing_discounted_price,
COUNT(*) FILTER (WHERE discount_percentage IS NULL) AS missing_discount_percentage,
COUNT(*) FILTER (WHERE rating IS NULL) AS missing_rating,
COUNT(*) FILTER (WHERE rating_count IS NULL) AS missing_rating_count
FROM amazon_sales1
;

-- Price Analysis
SELECT
    MIN(actual_price) AS min_price,
    MAX(actual_price) AS max_price,
    ROUND(AVG(actual_price), 2) AS avg_price
FROM amazon_sales1

-- Discounted price vs Actual Price
SELECT
    ROUND(AVG(actual_price), 2) AS avg_actual_price,
    ROUND(AVG(discounted_price), 2) AS avg_discounted_price
FROM amazon_sales1
;

-- Identifying extreme discount
SELECT product_name, product_id, actual_price, discounted_price, discount_percentage
FROM amazon_sales1
ORDER BY discount_percentage DESC
LIMIT 10
;

-- Discount distribution
SELECT
    MIN(discount_percentage) AS min_discount,
    MAX(discount_percentage) AS max_discount,
    ROUND(AVG(discount_percentage), 2) AS avg_discount
FROM amazon_sales1
;

-- Discount by Category
SELECT category,
    AVG(discount_percentage) AS avg_discount
FROM amazon_sales1
GROUP BY category
ORDER BY avg_discount DESC
;

-- Rating Analysis
-- Rating distribution
SELECT
    MIN(rating) AS min_rating,
    MAX(rating) AS max_rating,
    ROUND(AVG(rating), 1) AS avg_rating
FROM amazon_sales1
;

-- Rating by Popularity
SELECT
    ROUND(AVG(rating), 1) AS avg_rating,
    ROUND(AVG(rating_count), 0) AS avg_rating_count
FROM amazon_sales1
;

-- Highly Rated but Unpopular Products
SELECT product_id, rating, rating_count
FROM amazon_sales1
WHERE rating >= 4.5
ORDER BY rating_count ASC
LIMIT 10
;

-- Popular but low-rated Products
SELECT product_id, rating, rating_count
FROM amazon_sales1
WHERE rating <= 3.0
ORDER BY rating_count DESC
LIMIT 10
;

-- Product count by Category
SELECT category, COUNT(*) AS product_count
FROM amazon_sales1
GROUP BY category
ORDER BY product_count DESC
;

-- Average price and rating per Category
SELECT
    category,
    ROUND(AVG(actual_price), 2) AS avg_price,
    ROUND(AVG(rating), 1) AS avg_rating,
    ROUND(AVG(rating_count), 0) AS avg_rating_count
FROM amazon_sales1
GROUP BY category
ORDER BY avg_rating DESC
;

-- Top Brands by number of Products
SELECT product_name, COUNT(*) AS product_count
FROM amazon_sales1
GROUP BY product_name
ORDER BY product_count DESC
LIMIT 10
;

-- Top Brands by Popularity
SELECT
    product_name,
    SUM(rating_count) AS total_ratings
FROM amazon_sales1
GROUP BY product_name
ORDER BY total_ratings DESC
LIMIT 10
;

-- Currency Validation
ALTER TABLE amazon_sales1
RENAME COLUMN current TO currency
;


SELECT currency, COUNT(*) AS count
FROM amazon_sales1
GROUP BY currency
;

DROP TABLE amazon_sales_temp;

ALTER TABLE amazon_sales1
RENAME TO amazon_sales1
;
