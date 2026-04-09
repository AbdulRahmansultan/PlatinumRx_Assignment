-- ============================================================
-- 02_Hotel_Queries.sql
-- Hotel Management System - Query Solutions (Part A, Q1–Q5)
-- ============================================================


-- ─────────────────────────────────────────────────────────────
-- Q1. For every user in the system, get the user_id and
--     last booked room_no
-- ─────────────────────────────────────────────────────────────
-- Logic: Join users with bookings. For each user, find the
-- booking with the MAX booking_date, and return that room_no.
-- ─────────────────────────────────────────────────────────────

SELECT
    u.user_id,
    b.room_no AS last_booked_room_no
FROM users u
JOIN bookings b
    ON u.user_id = b.user_id
WHERE b.booking_date = (
    SELECT MAX(b2.booking_date)
    FROM bookings b2
    WHERE b2.user_id = u.user_id
);


-- ─────────────────────────────────────────────────────────────
-- Q2. Get booking_id and total billing amount of every booking
--     created in November 2021
-- ─────────────────────────────────────────────────────────────
-- Logic: Filter bookings by November 2021. Join with
-- booking_commercials and items to calculate quantity * rate.
-- Sum per booking.
-- ─────────────────────────────────────────────────────────────

SELECT
    bk.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM bookings bk
JOIN booking_commercials bc
    ON bk.booking_id = bc.booking_id
JOIN items i
    ON bc.item_id = i.item_id
WHERE YEAR(bk.booking_date) = 2021
  AND MONTH(bk.booking_date) = 11
GROUP BY
    bk.booking_id;


-- ─────────────────────────────────────────────────────────────
-- Q3. Get bill_id and bill amount of all bills raised in
--     October 2021 having bill amount > 1000
-- ─────────────────────────────────────────────────────────────
-- Logic: Filter booking_commercials by October 2021 bill_date.
-- Calculate bill total (SUM of quantity * rate) per bill_id.
-- Use HAVING to keep only those > 1000.
-- ─────────────────────────────────────────────────────────────

SELECT
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i
    ON bc.item_id = i.item_id
WHERE YEAR(bc.bill_date) = 2021
  AND MONTH(bc.bill_date) = 10
GROUP BY
    bc.bill_id
HAVING
    SUM(bc.item_quantity * i.item_rate) > 1000;


-- ─────────────────────────────────────────────────────────────
-- Q4. Determine the most ordered and least ordered item
--     of each month of year 2021
-- ─────────────────────────────────────────────────────────────
-- Logic: Aggregate total quantity per month per item. Then use
-- RANK() window function to rank items ascending and descending
-- within each month. Pick rank = 1 from each direction.
-- ─────────────────────────────────────────────────────────────

WITH monthly_item_totals AS (
    SELECT
        MONTH(bc.bill_date)     AS month_num,
        i.item_name,
        SUM(bc.item_quantity)   AS total_quantity
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY
        MONTH(bc.bill_date),
        i.item_name
),
ranked AS (
    SELECT
        month_num,
        item_name,
        total_quantity,
        RANK() OVER (PARTITION BY month_num ORDER BY total_quantity DESC) AS rank_most,
        RANK() OVER (PARTITION BY month_num ORDER BY total_quantity ASC)  AS rank_least
    FROM monthly_item_totals
)
SELECT
    month_num,
    MAX(CASE WHEN rank_most  = 1 THEN item_name END) AS most_ordered_item,
    MAX(CASE WHEN rank_least = 1 THEN item_name END) AS least_ordered_item
FROM ranked
WHERE rank_most = 1 OR rank_least = 1
GROUP BY month_num
ORDER BY month_num;


-- ─────────────────────────────────────────────────────────────
-- Q5. Find the customers with the second highest bill value
--     of each month of year 2021
-- ─────────────────────────────────────────────────────────────
-- Logic: Calculate total bill value per customer per month.
-- Use DENSE_RANK() to rank customers by bill value DESC within
-- each month. Return those ranked 2nd (second highest).
-- ─────────────────────────────────────────────────────────────

WITH customer_monthly_bills AS (
    SELECT
        MONTH(bc.bill_date)              AS month_num,
        bk.user_id,
        SUM(bc.item_quantity * i.item_rate) AS total_bill
    FROM booking_commercials bc
    JOIN bookings bk ON bc.booking_id = bk.booking_id
    JOIN items i     ON bc.item_id    = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY
        MONTH(bc.bill_date),
        bk.user_id
),
ranked_customers AS (
    SELECT
        month_num,
        user_id,
        total_bill,
        DENSE_RANK() OVER (
            PARTITION BY month_num
            ORDER BY total_bill DESC
        ) AS bill_rank
    FROM customer_monthly_bills
)
SELECT
    rc.month_num,
    u.name         AS customer_name,
    rc.total_bill  AS second_highest_bill
FROM ranked_customers rc
JOIN users u ON rc.user_id = u.user_id
WHERE rc.bill_rank = 2
ORDER BY rc.month_num;
