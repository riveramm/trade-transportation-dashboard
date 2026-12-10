-- Q6. Riskiest lanes (destination and mode): ranked by customs hold rate,
-- then by clearance time. Lanes with fewer than 10 shipments are left out.
WITH lanes AS (
    SELECT
        destination,
        mode,
        COUNT(*)                                AS shipments,
        ROUND(100.0 * AVG(customs_hold), 1)     AS hold_pct,
        ROUND(100.0 * AVG(on_time), 1)          AS on_time_pct,
        ROUND(AVG(clearance_hours), 1)          AS avg_clearance_hours
    FROM shipments
    GROUP BY destination, mode
    HAVING COUNT(*) >= 10
)
SELECT
    RANK() OVER (ORDER BY hold_pct DESC, avg_clearance_hours DESC) AS risk_rank,
    *
FROM lanes
ORDER BY risk_rank
LIMIT 10;
