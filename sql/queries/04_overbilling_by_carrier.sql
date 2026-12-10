-- Q4. Which carriers overbill, how often, and by how much?
SELECT
    carrier,
    mode,
    COUNT(*)                                                   AS shipments,
    SUM(overbilled)                                            AS overbilled_invoices,
    ROUND(100.0 * AVG(overbilled), 1)                          AS overbilled_pct,
    ROUND(SUM(CASE WHEN overbilled = 1 THEN invoiced_cost - quoted_cost ELSE 0 END), 2) AS overbilled_amount
FROM shipments
GROUP BY carrier, mode
ORDER BY overbilled_amount DESC;
