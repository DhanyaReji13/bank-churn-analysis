-- ============================================================
--  BANK CUSTOMER CHURN ANALYSIS — SQL
--  Author  : Dhanya Das | Data Analyst
--  Dataset : Bank Customer Churn (10,000 customers)
--  Tool    : SQLite (compatible with PostgreSQL / MySQL)
--  Purpose : Identify key churn drivers to guide retention strategy
-- ============================================================


-- ────────────────────────────────────────────────────────────
-- Q1: What is the overall churn rate?
-- FINDING: 25.89% of customers have churned — roughly 1 in 4.
-- ────────────────────────────────────────────────────────────
SELECT
    COUNT(*)                                   AS total_customers,
    SUM(Exited)                                AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)   AS churn_rate_pct
FROM bank_churn;

-- Result:
-- total_customers | churned_customers | churn_rate_pct
--           10000 |              2589 |          25.89


-- ────────────────────────────────────────────────────────────
-- Q2: Which geography has the highest churn rate?
-- FINDING: Germany churns at 36.08% — 63% higher than France (22.14%).
--          Retention campaigns should prioritise German customers.
-- ────────────────────────────────────────────────────────────
SELECT
    Geography,
    COUNT(*)                                   AS total,
    SUM(Exited)                                AS churned,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)   AS churn_rate_pct
FROM bank_churn
GROUP BY Geography
ORDER BY churn_rate_pct DESC;

-- Result:
-- Geography | total | churned | churn_rate_pct
--   Germany |  2511 |     906 |          36.08
--     Spain |  2413 |     559 |          23.17
--    France |  5076 |    1124 |          22.14


-- ────────────────────────────────────────────────────────────
-- Q3: Do customers with more products churn less?
--     (Uses WINDOW FUNCTION: RANK)
-- FINDING: Counter-intuitively, customers with 3–4 products churn MORE.
--          2-product customers are the most loyal (21.09% churn rate).
-- ────────────────────────────────────────────────────────────
SELECT
    NumOfProducts,
    COUNT(*)                                   AS total_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)   AS churn_rate_pct,
    RANK() OVER (ORDER BY SUM(Exited) * 1.0 / COUNT(*) DESC) AS churn_rank
FROM bank_churn
GROUP BY NumOfProducts;

-- Result:
-- NumOfProducts | total_customers | churn_rate_pct | churn_rank
--             4 |             122 |          43.44 |          1
--             3 |             522 |          39.08 |          2
--             1 |            4677 |          28.76 |          3
--             2 |            4679 |          21.09 |          4


-- ────────────────────────────────────────────────────────────
-- Q4: Which balance segments are most at risk?
--     (Uses CTE — Common Table Expression)
-- FINDING: High-value customers (balance > €100k) churn at 31.87% —
--          more than low-value customers. High-value retention is critical.
-- ────────────────────────────────────────────────────────────
WITH high_value AS (
    SELECT *,
        CASE
            WHEN Balance > 100000 THEN 'High Value'
            WHEN Balance > 50000  THEN 'Mid Value'
            ELSE 'Low Value'
        END AS segment
    FROM bank_churn
)
SELECT
    segment,
    COUNT(*)                                   AS total,
    SUM(Exited)                                AS churned,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)   AS churn_rate_pct
FROM high_value
GROUP BY segment
ORDER BY churn_rate_pct DESC;

-- Result:
-- segment    | total | churned | churn_rate_pct
-- High Value |  2438 |     777 |          31.87
-- Mid Value  |  2273 |     582 |          25.60
-- Low Value  |  5289 |    1230 |          23.26


-- ────────────────────────────────────────────────────────────
-- Q5: Which age groups churn most?
-- FINDING: The 46–60 age group has the highest churn at 36.01%.
--          Younger customers (<30) and middle-aged (30–45) are more stable.
-- ────────────────────────────────────────────────────────────
SELECT
    CASE
        WHEN Age < 30              THEN 'Under 30'
        WHEN Age BETWEEN 30 AND 45 THEN '30-45'
        WHEN Age BETWEEN 46 AND 60 THEN '46-60'
        ELSE                            'Over 60'
    END                                        AS age_group,
    COUNT(*)                                   AS total,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)   AS churn_rate_pct
FROM bank_churn
GROUP BY age_group
ORDER BY churn_rate_pct DESC;

-- Result:
-- age_group | total | churn_rate_pct
--     46-60 |  2341 |          36.01
--   Over 60 |   154 |          33.77
--     30-45 |  5518 |          22.62
--  Under 30 |  1987 |          22.45


-- ────────────────────────────────────────────────────────────
-- Q6: Do active members churn less?
-- FINDING: Inactive members churn at 31.77% vs 20.55% for active members.
--          Engagement programmes are essential.
-- ────────────────────────────────────────────────────────────
SELECT
    CASE WHEN IsActiveMember = 1 THEN 'Active' ELSE 'Inactive' END AS member_status,
    COUNT(*)                                   AS total,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)   AS churn_rate_pct
FROM bank_churn
GROUP BY IsActiveMember
ORDER BY churn_rate_pct DESC;

-- Result:
-- member_status | total | churn_rate_pct
--      Inactive |  4763 |          31.77
--        Active |  5237 |          20.55


-- ────────────────────────────────────────────────────────────
-- Q7: Is there a gender difference in churn?
-- FINDING: Female customers churn at 27.74% vs 24.31% for males.
-- ────────────────────────────────────────────────────────────
SELECT
    Gender,
    COUNT(*)                                   AS total,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)   AS churn_rate_pct
FROM bank_churn
GROUP BY Gender
ORDER BY churn_rate_pct DESC;

-- Result:
-- Gender | total | churn_rate_pct
-- Female |  4603 |          27.74
--   Male |  5397 |          24.31


-- ────────────────────────────────────────────────────────────
-- Q8: Germany deep-dive — which specific segment is the highest risk?
--     (Multi-column GROUP BY with CASE)
-- FINDING: German females aged 46–60 churn at 48.06% — nearly 1 in 2.
--          This is the single highest-risk segment in the entire dataset.
-- ────────────────────────────────────────────────────────────
SELECT
    Geography,
    Gender,
    CASE
        WHEN Age BETWEEN 46 AND 60 THEN '46-60'
        ELSE 'Other'
    END                                        AS age_band,
    COUNT(*)                                   AS total,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)   AS churn_rate_pct
FROM bank_churn
WHERE Geography = 'Germany'
GROUP BY Gender, age_band
ORDER BY churn_rate_pct DESC
LIMIT 6;

-- Result:
-- Geography | Gender | age_band | total | churn_rate_pct
--   Germany | Female |    46-60 |   283 |          48.06
--   Germany |   Male |    46-60 |   311 |          41.16
--   Germany | Female |    Other |   887 |          34.39
--   Germany |   Male |    Other |  1030 |          32.72
