-- Q7. Do free trade agreement destinations clear faster? (join to destinations)
SELECT
    CASE d.us_fta WHEN 1 THEN 'US FTA partner' ELSE 'No US FTA' END AS fta_status,
    COUNT(*)                                       AS shipments,
    ROUND(100.0 * AVG(s.docs_first_pass), 1)       AS first_pass_docs_pct,
    ROUND(100.0 * AVG(s.customs_hold), 1)          AS customs_hold_pct,
    ROUND(AVG(s.clearance_hours), 1)               AS avg_clearance_hours
FROM shipments s
JOIN destinations d ON d.destination = s.destination
GROUP BY d.us_fta
ORDER BY d.us_fta DESC;
