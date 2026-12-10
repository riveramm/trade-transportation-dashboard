-- Q9. Overbilled dollars by month, with a running total for the year
-- (SUM as a window function).
WITH monthly AS (
    SELECT
        month,
        SUM(CASE WHEN overbilled = 1 THEN invoiced_cost - quoted_cost ELSE 0 END) AS overbilled_amount
    FROM shipments
    GROUP BY month
)
SELECT
    month,
    ROUND(overbilled_amount, 2)                                AS overbilled_amount,
    ROUND(SUM(overbilled_amount) OVER (ORDER BY month), 2)     AS running_total
FROM monthly
ORDER BY month;
