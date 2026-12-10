-- Q2. Is documentation getting better? First-pass docs % by month,
-- with the change from the month before (LAG window function).
WITH monthly AS (
    SELECT month, ROUND(100.0 * AVG(docs_first_pass), 1) AS first_pass_pct, COUNT(*) AS shipments
    FROM shipments
    GROUP BY month
)
SELECT
    month,
    shipments,
    first_pass_pct,
    ROUND(first_pass_pct - LAG(first_pass_pct) OVER (ORDER BY month), 1) AS change_pts
FROM monthly
ORDER BY month;
