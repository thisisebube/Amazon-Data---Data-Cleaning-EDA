# Amazon Product Analytics EDA

## Project Overview
This project performs an **Exploratory Data Analysis (EDA)** on an Amazon-style product dataset to uncover insights about pricing, discounts, ratings, and popularity. The analysis is done primarily using **PostgreSQL**, focusing on data cleaning, aggregation, and exploratory queries.  

This project is designed as a foundation for creating **Power BI dashboards** or further analytics.

---

## Dataset Description
The dataset includes the following columns:

| Column | Description |
|--------|-------------|
| `product_id` | Unique identifier for each product |
| `category` | Product category |
| `product_name` | Brand name |
| `actual_price` | Original price of the product |
| `discounted_price` | Price after discount |
| `discount_percentage` | Discount applied (0–1) |
| `rating` | Average rating of the product (1 decimal place) |
| `rating_count` | Number of ratings for the product |
| `currency` | Currency code (e.g., USD, INR) |

---

## Data Cleaning & Preparation
Steps performed before analysis:

1. Converted `actual_price`, `discounted_price` to `NUMERIC(10,2)`  
2. Converted `discount_percentage` to numeric between 0–1  
3. Converted `rating` to `NUMERIC(2,1)` to ensure exactly one decimal place  
4. Converted `rating_count` to `INTEGER` (removed commas and invalid values)  
5. Renamed misnamed columns (e.g., `current` → `currency`)  
6. Added constraints to ensure valid ranges for ratings and discounts  

Example SQL for cleaning:

```sql
-- Convert rating to NUMERIC(2,1)
ALTER TABLE amazon_sales_temp1
ALTER COLUMN rating TYPE NUMERIC(2,1)
USING ROUND(rating::NUMERIC, 1);

-- Convert rating_count to INTEGER
ALTER TABLE amazon_sales_temp1
ALTER COLUMN rating_count TYPE INTEGER
USING REGEXP_REPLACE(rating_count, ',', '', 'g')::INTEGER;

-- Rename column
ALTER TABLE amazon_sales_temp1
RENAME COLUMN current TO currency;
```

## Exploratory Data Analysis (EDA)
#### Key Metrics

1. Total Products: `COUNT(product_id)`

2. Average Price: `AVG(actual_price)`

3. Average Discounted Price: A`VG(discounted_price)`

4. Average Discount %: `AVG(discount_percentage)`

5. Average Rating: `AVG(rating)`

### Sample Queries

#### Price Distribution:
```sql
SELECT MIN(actual_price) AS min_price,
       MAX(actual_price) AS max_price,
       ROUND(AVG(actual_price), 2) AS avg_price
FROM amazon_sales_temp1;
```

#### Discount vs Rating Scatter:
```sql
SELECT discount_percentage, rating, rating_count
FROM amazon_sales_temp1
WHERE rating_count > 0;
```

#### Top Brands by Number of Products:
```sql
SELECT product_name, COUNT(*) AS product_count
FROM amazon_sales_temp1
GROUP BY brand
ORDER BY product_count DESC
LIMIT 10;
```

#### Category-Level Insights:
```sql
SELECT category,
       ROUND(AVG(actual_price), 2) AS avg_price,
       ROUND(AVG(rating), 1) AS avg_rating,
       SUM(rating_count) AS total_ratings
FROM amazon_sales_temp1
GROUP BY category
ORDER BY avg_rating DESC;
```

### Insights

1. Some categories have consistently higher discounts than others

2. Higher-rated products often have more ratings, indicating popularity

3. Certain brands dominate in terms of product count and average rating

4. Discount behavior varies widely by category and brand
