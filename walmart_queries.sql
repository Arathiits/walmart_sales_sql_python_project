-- =====================================================================
-- Walmart Sales Data Analysis (MySQL)
-- Business Problems & Exploratory SQL Queries
-- =====================================================================

-- Quick table check
SELECT * FROM walmart LIMIT 10;


-- ---------------------------------------------------------------------
-- Q1: Find each payment method along with the number of transactions
--     and total quantity of items sold.
-- ---------------------------------------------------------------------
SELECT
    payment_method,
    COUNT(*) AS no_payments,
    SUM(quantity) AS no_qty_sold
FROM walmart
GROUP BY payment_method;


-- ---------------------------------------------------------------------
-- Q2: Identify the highest-rated category in each branch, displaying
--     the branch, category, and average rating.
-- ---------------------------------------------------------------------
SELECT
    Branch,
    category,
    avg_rating
FROM (
    SELECT
        Branch,
        category,
        ROUND(AVG(rating), 2) AS avg_rating,
        RANK() OVER (PARTITION BY Branch ORDER BY AVG(rating) DESC) AS rating_rank
    FROM walmart
    GROUP BY Branch, category
) AS ranked
WHERE rating_rank = 1;


-- ---------------------------------------------------------------------
-- Q3: Identify the busiest day for each branch based on the number of
--     transactions.
-- ---------------------------------------------------------------------
SELECT
    Branch,
    day_name,
    no_transactions
FROM (
    SELECT
        Branch,
        DAYNAME(STR_TO_DATE(date, '%d/%m/%y')) AS day_name,
        COUNT(*) AS no_transactions,
        RANK() OVER (PARTITION BY Branch ORDER BY COUNT(*) DESC) AS day_rank
    FROM walmart
    GROUP BY Branch, day_name
) AS ranked
WHERE day_rank = 1;


-- ---------------------------------------------------------------------
-- Q4: Calculate the total quantity of items sold per payment method.
-- ---------------------------------------------------------------------
SELECT
    payment_method,
    SUM(quantity) AS no_qty_sold
FROM walmart
GROUP BY payment_method;


-- ---------------------------------------------------------------------
-- Q5: Determine the minimum, maximum, and average rating of each
--     category per city.
-- ---------------------------------------------------------------------
SELECT
    City,
    category,
    MIN(rating) AS min_rating,
    MAX(rating) AS max_rating,
    ROUND(AVG(rating), 2) AS avg_rating
FROM walmart
GROUP BY City, category;


-- ---------------------------------------------------------------------
-- Q6: Calculate total revenue and total profit for each category
--     (total * profit_margin), ordered from highest to lowest profit.
-- ---------------------------------------------------------------------
SELECT
    category,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(SUM(total * profit_margin), 2) AS total_profit
FROM walmart
GROUP BY category
ORDER BY total_profit DESC;


-- ---------------------------------------------------------------------
-- Q7: Determine the most common (preferred) payment method for each
--     branch.
-- ---------------------------------------------------------------------
WITH branch_payments AS (
    SELECT
        Branch,
        payment_method,
        COUNT(*) AS total_trans,
        RANK() OVER (PARTITION BY Branch ORDER BY COUNT(*) DESC) AS payment_rank
    FROM walmart
    GROUP BY Branch, payment_method
)
SELECT
    Branch,
    payment_method AS preferred_payment_method,
    total_trans
FROM branch_payments
WHERE payment_rank = 1;


-- ---------------------------------------------------------------------
-- Q8: Categorize sales into Morning, Afternoon, and Evening shifts,
--     and find the number of invoices per shift for each branch.
-- ---------------------------------------------------------------------
SELECT
    Branch,
    CASE
        WHEN HOUR(TIME(time)) < 12 THEN 'Morning'
        WHEN HOUR(TIME(time)) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS day_time,
    COUNT(*) AS no_invoices
FROM walmart
GROUP BY Branch, day_time
ORDER BY Branch, no_invoices DESC;


-- ---------------------------------------------------------------------
-- Q9: Identify the 5 branches with the highest revenue decrease ratio
--     from 2022 to 2023.
--     Formula: ((rev_2022 - rev_2023) / rev_2022) * 100
-- ---------------------------------------------------------------------
WITH revenue_2022 AS (
    SELECT
        Branch,
        SUM(total) AS revenue
    FROM walmart
    WHERE YEAR(STR_TO_DATE(date, '%d/%m/%y')) = 2022
    GROUP BY Branch
),
revenue_2023 AS (
    SELECT
        Branch,
        SUM(total) AS revenue
    FROM walmart
    WHERE YEAR(STR_TO_DATE(date, '%d/%m/%y')) = 2023
    GROUP BY Branch
)
SELECT
    ls.Branch,
    ROUND(ls.revenue, 2) AS last_year_revenue,
    ROUND(cs.revenue, 2) AS current_year_revenue,
    ROUND(((ls.revenue - cs.revenue) / ls.revenue) * 100, 2) AS rev_decrease_ratio
FROM revenue_2022 AS ls
JOIN revenue_2023 AS cs
    ON ls.Branch = cs.Branch
WHERE ls.revenue > cs.revenue
ORDER BY rev_decrease_ratio DESC
LIMIT 5;