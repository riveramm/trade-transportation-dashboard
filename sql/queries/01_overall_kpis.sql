-- Q1. Headline KPIs for the whole year: the scorecard's KPI cards.
SELECT
    COUNT(*)                                                     AS shipments,
    ROUND(100.0 * AVG(on_time), 1)                               AS on_time_pct,
    ROUND(100.0 * AVG(docs_first_pass), 1)                       AS first_pass_docs_pct,
    ROUND(100.0 * AVG(customs_hold), 1)                          AS customs_hold_pct,
    ROUND(AVG(clearance_hours), 1)                               AS avg_clearance_hours,
    ROUND(SUM(CASE WHEN overbilled = 1 THEN invoiced_cost - quoted_cost ELSE 0 END), 2) AS overbilled_amount
FROM shipments;
