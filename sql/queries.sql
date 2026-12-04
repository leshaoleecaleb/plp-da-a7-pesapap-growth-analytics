
-- =====================================================
-- PESAPAP FINTECH GROWTH ANALYTICS
-- SQL ANALYSIS
-- =====================================================

-- VALIDATION QUESTION:
-- How many transactions happened before the user's signup date?

SELECT
    COUNT(*) AS invalid_pre_signup_transactions,
    COUNT(DISTINCT t.user_id) AS affected_users
FROM transactions AS t
JOIN users AS u
    ON t.user_id = u.user_id
WHERE t.txn_date < u.signup_date;


-- DATA QUALITY SUMMARY:
-- Compare total transactions with valid transactions.

SELECT
    COUNT(*) AS total_transactions,
    SUM(
        CASE
            WHEN t.txn_date >= u.signup_date THEN 1
            ELSE 0
        END
    ) AS valid_transactions,
    SUM(
        CASE
            WHEN t.txn_date < u.signup_date THEN 1
            ELSE 0
        END
    ) AS invalid_transactions
FROM transactions AS t
JOIN users AS u
    ON t.user_id = u.user_id;

-- QUESTION A:
-- How many users registered in each county?

SELECT
    county,
    COUNT(user_id) AS registered_users
FROM users
GROUP BY county
ORDER BY registered_users DESC;

-- QUESTION B:
-- Which counties generate the highest valid transaction value?

SELECT
    u.county,
    COUNT(v.txn_id) AS total_transactions,
    SUM(v.amount) AS total_transaction_value,
    ROUND(AVG(v.amount), 2) AS average_transaction_value
FROM valid_transactions AS v
JOIN users AS u
    ON v.user_id = u.user_id
GROUP BY u.county
ORDER BY total_transaction_value DESC;

-- QUESTION C:
-- Which products generate the highest valid transaction value?

SELECT
    product,
    COUNT(txn_id) AS total_transactions,
    SUM(amount) AS total_transaction_value,
    ROUND(AVG(amount), 2) AS average_transaction_value
FROM valid_transactions
GROUP BY product
ORDER BY total_transaction_value DESC;

-- QUESTION D:
-- Which acquisition channels generate the most users and transaction value?

SELECT
    u.acquisition_channel,
    COUNT(DISTINCT u.user_id) AS registered_users,
    COUNT(v.txn_id) AS valid_transactions,
    SUM(v.amount) AS total_transaction_value,
    ROUND(AVG(v.amount), 2) AS average_transaction_value
FROM users AS u
LEFT JOIN valid_transactions AS v
    ON u.user_id = v.user_id
GROUP BY u.acquisition_channel
ORDER BY total_transaction_value DESC;

-- QUESTION E:
-- Which registered users have never made a valid transaction?

SELECT
    u.user_id,
    u.county,
    u.acquisition_channel,
    u.signup_date
FROM users AS u
LEFT JOIN valid_transactions AS v
    ON u.user_id = v.user_id
WHERE v.user_id IS NULL
ORDER BY u.signup_date;

-- QUESTION F:
-- What is the monthly transaction volume and transaction value?

SELECT
    strftime('%Y-%m', txn_date) AS transaction_month,
    COUNT(txn_id) AS total_transactions,
    SUM(amount) AS total_transaction_value,
    ROUND(AVG(amount), 2) AS average_transaction_value
FROM valid_transactions
GROUP BY strftime('%Y-%m', txn_date)
ORDER BY transaction_month;

-- QUESTION G:
-- What is the month-over-month transaction value growth?

WITH monthly_revenue AS (
    SELECT
        strftime('%Y-%m', txn_date) AS transaction_month,
        SUM(amount) AS total_revenue
    FROM valid_transactions
    GROUP BY strftime('%Y-%m', txn_date)
),

revenue_comparison AS (
    SELECT
        transaction_month,
        total_revenue,
        LAG(total_revenue) OVER (
            ORDER BY transaction_month
        ) AS previous_month_revenue
    FROM monthly_revenue
)

SELECT
    transaction_month,
    total_revenue,
    previous_month_revenue,

    ROUND(
        100.0 * (total_revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0),
        2
    ) AS growth_percentage,

    CASE
        WHEN previous_month_revenue IS NULL THEN 'First Month'
        WHEN total_revenue > previous_month_revenue THEN 'Growth'
        WHEN total_revenue < previous_month_revenue THEN 'Decline'
        ELSE 'No Change'
    END AS revenue_performance

FROM revenue_comparison
ORDER BY transaction_month;

-- QUESTION H:
-- How does monthly transaction value change by product?

WITH product_monthly_revenue AS (
    SELECT
        product,
        strftime('%Y-%m', txn_date) AS transaction_month,
        SUM(amount) AS total_revenue
    FROM valid_transactions
    GROUP BY
        product,
        strftime('%Y-%m', txn_date)
),

product_comparison AS (
    SELECT
        product,
        transaction_month,
        total_revenue,
        LAG(total_revenue) OVER (
            PARTITION BY product
            ORDER BY transaction_month
        ) AS previous_month_revenue
    FROM product_monthly_revenue
)

SELECT
    product,
    transaction_month,
    total_revenue,
    previous_month_revenue,

    ROUND(
        100.0 * (total_revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0),
        2
    ) AS growth_percentage,

    CASE
        WHEN previous_month_revenue IS NULL THEN 'First Month'
        WHEN total_revenue > previous_month_revenue THEN 'Growth'
        WHEN total_revenue < previous_month_revenue THEN 'Decline'
        ELSE 'No Change'
    END AS product_performance

FROM product_comparison
ORDER BY product, transaction_month;
