-- Retail Sales Analysis - PostgreSQL Queries
-- This file contains SQL queries used to answer business questions
-- based on the cleaned retail sales dataset loaded into PostgreSQL.

-- 1. Payment method usage analysis
-- Find each payment method, number of transactions, and total quantity sold.
SELECT 
    payment_method,
    COUNT(*) AS transaction_count,
    SUM(quantity) AS total_quantity_sold
FROM retail_sales
GROUP BY payment_method;

-- 2. Highest-rated category in each branch
-- Identify the category with the highest average rating in each branch.
SELECT 
    branch,
    category,
    avg_rating
FROM (
    SELECT 
        branch,
        category,
        AVG(rating) AS avg_rating,
        RANK() OVER (
            PARTITION BY branch
            ORDER BY AVG(rating) DESC
        ) AS rank_num
    FROM retail_sales
    GROUP BY branch, category
) AS ranked_categories
WHERE rank_num = 1;

-- 3. Busiest day for each branch
-- Identify the day of the week with the highest transaction volume in each branch.
SELECT 
    branch,
    day_name,
    transaction_count
FROM (
    SELECT 
        branch,
        TO_CHAR(TO_DATE(date, 'DD/MM/YY'), 'Day') AS day_name,
        COUNT(*) AS transaction_count,
        RANK() OVER (
            PARTITION BY branch
            ORDER BY COUNT(*) DESC
        ) AS rank_num
    FROM retail_sales
    GROUP BY branch, day_name
) AS ranked_days
WHERE rank_num = 1;

-- 4. Total quantity sold by payment method
-- Calculate the total number of items sold for each payment method.
SELECT 
    payment_method,
    SUM(quantity) AS total_quantity_sold
FROM retail_sales
GROUP BY payment_method;

-- 5. Category ratings by city
-- Show the average, minimum, and maximum rating for each category in each city.
SELECT 
    city,
    category,
    MIN(rating) AS min_rating,
    MAX(rating) AS max_rating,
    AVG(rating) AS avg_rating
FROM retail_sales
GROUP BY city, category;

-- 6. Total profit by category
-- Calculate total profit for each category and rank from highest to lowest.
SELECT 
    category,
    SUM(unit_price * quantity * profit_margin) AS total_profit
FROM retail_sales
GROUP BY category
ORDER BY total_profit DESC;

-- 7. Most common payment method per branch
-- Identify the preferred payment method in each branch.
WITH payment_rank AS (
    SELECT 
        branch,
        payment_method,
        COUNT(*) AS transaction_count,
        RANK() OVER (
            PARTITION BY branch
            ORDER BY COUNT(*) DESC
        ) AS rank_num
    FROM retail_sales
    GROUP BY branch, payment_method
)
SELECT 
    branch,
    payment_method AS preferred_payment_method
FROM payment_rank
WHERE rank_num = 1;

-- 8. Sales shift analysis
-- Categorize transactions into Morning, Afternoon, and Evening by branch.
SELECT
    branch,
    CASE 
        WHEN EXTRACT(HOUR FROM time::time) < 12 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM time::time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS sales_shift,
    COUNT(*) AS invoice_count
FROM retail_sales
GROUP BY branch, sales_shift
ORDER BY branch, invoice_count DESC;

-- 9. Year-over-year revenue decline by branch
-- Identify the top 5 branches with the largest revenue decrease from 2022 to 2023.
WITH revenue_2022 AS (
    SELECT 
        branch,
        SUM(total) AS revenue
    FROM retail_sales
    WHERE EXTRACT(YEAR FROM TO_DATE(date, 'DD/MM/YY')) = 2022
    GROUP BY branch
),
revenue_2023 AS (
    SELECT 
        branch,
        SUM(total) AS revenue
    FROM retail_sales
    WHERE EXTRACT(YEAR FROM TO_DATE(date, 'DD/MM/YY')) = 2023
    GROUP BY branch
)
SELECT 
    r2022.branch,
    r2022.revenue AS last_year_revenue,
    r2023.revenue AS current_year_revenue,
    ROUND(
        ((r2022.revenue - r2023.revenue) / r2022.revenue::numeric) * 100,
        2
    ) AS revenue_decrease_ratio
FROM revenue_2022 AS r2022
JOIN revenue_2023 AS r2023
    ON r2022.branch = r2023.branch
WHERE r2022.revenue > r2023.revenue
ORDER BY revenue_decrease_ratio DESC
LIMIT 5;