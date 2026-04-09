-- ============================================================
-- 04_Clinic_Queries.sql
-- Clinic Management System - Query Solutions (Part B, Q1–Q5)
-- ============================================================


-- ─────────────────────────────────────────────────────────────
-- Q1. Find the revenue we got from each sales channel
--     in a given year (example: 2021)
-- ─────────────────────────────────────────────────────────────
-- Logic: Filter clinic_sales by year. Group by sales_channel
-- and SUM the amount.
-- ─────────────────────────────────────────────────────────────

SELECT
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY
    sales_channel
ORDER BY
    total_revenue DESC;


-- ─────────────────────────────────────────────────────────────
-- Q2. Find the top 10 most valuable customers for a given year
-- ─────────────────────────────────────────────────────────────
-- Logic: Group clinic_sales by customer (uid), SUM their total
-- spend for the year, order descending, and take top 10.
-- ─────────────────────────────────────────────────────────────

SELECT
    c.uid,
    c.name,
    c.mobile,
    SUM(cs.amount) AS total_spend
FROM clinic_sales cs
JOIN customer c ON cs.uid = c.uid
WHERE YEAR(cs.datetime) = 2021
GROUP BY
    c.uid,
    c.name,
    c.mobile
ORDER BY
    total_spend DESC
LIMIT 10;


-- ─────────────────────────────────────────────────────────────
-- Q3. Find month-wise revenue, expense, profit, and status
--     (profitable / not-profitable) for a given year
-- ─────────────────────────────────────────────────────────────
-- Logic: Aggregate revenue and expenses separately by month.
-- Join on month, compute profit = revenue - expenses.
-- Use CASE to label status.
-- ─────────────────────────────────────────────────────────────

WITH monthly_revenue AS (
    SELECT
        MONTH(datetime)  AS month_num,
        SUM(amount)      AS total_revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
),
monthly_expenses AS (
    SELECT
        MONTH(datetime)  AS month_num,
        SUM(amount)      AS total_expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
)
SELECT
    r.month_num,
    r.total_revenue,
    COALESCE(e.total_expense, 0)                              AS total_expense,
    (r.total_revenue - COALESCE(e.total_expense, 0))          AS profit,
    CASE
        WHEN (r.total_revenue - COALESCE(e.total_expense, 0)) >= 0
        THEN 'Profitable'
        ELSE 'Not-Profitable'
    END AS status
FROM monthly_revenue r
LEFT JOIN monthly_expenses e
    ON r.month_num = e.month_num
ORDER BY r.month_num;


-- ─────────────────────────────────────────────────────────────
-- Q4. For each city find the most profitable clinic
--     for a given month
-- ─────────────────────────────────────────────────────────────
-- Logic: Calculate profit (revenue - expenses) per clinic per
-- month. Rank clinics by profit DESC within each city-month.
-- Return the top-ranked (rank = 1) clinic per city.
-- ─────────────────────────────────────────────────────────────

-- Parameters: Set @target_year and @target_month as needed
SET @target_year  = 2021;
SET @target_month = 3;   -- Example: March

WITH clinic_revenue AS (
    SELECT
        cid,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = @target_year
      AND MONTH(datetime) = @target_month
    GROUP BY cid
),
clinic_expenses AS (
    SELECT
        cid,
        SUM(amount) AS expense
    FROM expenses
    WHERE YEAR(datetime) = @target_year
      AND MONTH(datetime) = @target_month
    GROUP BY cid
),
clinic_profit AS (
    SELECT
        cl.cid,
        cl.clinic_name,
        cl.city,
        cl.state,
        COALESCE(cr.revenue, 0) - COALESCE(ce.expense, 0) AS profit
    FROM clinics cl
    LEFT JOIN clinic_revenue cr ON cl.cid = cr.cid
    LEFT JOIN clinic_expenses ce ON cl.cid = ce.cid
),
ranked AS (
    SELECT
        *,
        RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS profit_rank
    FROM clinic_profit
)
SELECT
    city,
    cid,
    clinic_name,
    state,
    profit
FROM ranked
WHERE profit_rank = 1
ORDER BY city;


-- ─────────────────────────────────────────────────────────────
-- Q5. For each state find the second least profitable clinic
--     for a given month
-- ─────────────────────────────────────────────────────────────
-- Logic: Same profit calculation as Q4 but rank by profit ASC
-- (ascending = least profitable first). Return rank = 2.
-- DENSE_RANK ensures ties don't skip the 2nd slot.
-- ─────────────────────────────────────────────────────────────

WITH clinic_revenue AS (
    SELECT
        cid,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = @target_year
      AND MONTH(datetime) = @target_month
    GROUP BY cid
),
clinic_expenses AS (
    SELECT
        cid,
        SUM(amount) AS expense
    FROM expenses
    WHERE YEAR(datetime) = @target_year
      AND MONTH(datetime) = @target_month
    GROUP BY cid
),
clinic_profit AS (
    SELECT
        cl.cid,
        cl.clinic_name,
        cl.city,
        cl.state,
        COALESCE(cr.revenue, 0) - COALESCE(ce.expense, 0) AS profit
    FROM clinics cl
    LEFT JOIN clinic_revenue cr ON cl.cid = cr.cid
    LEFT JOIN clinic_expenses ce ON cl.cid = ce.cid
),
ranked AS (
    SELECT
        *,
        DENSE_RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS profit_rank
    FROM clinic_profit
)
SELECT
    state,
    cid,
    clinic_name,
    city,
    profit
FROM ranked
WHERE profit_rank = 2
ORDER BY state;
