-- Q5. Why are shipments held at customs? Each reason's share of all holds
-- (window function over the grouped counts).
SELECT
    hold_reason,
    COUNT(*)                                                    AS holds,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)          AS share_of_holds_pct,
    ROUND(AVG(clearance_hours), 1)                              AS avg_clearance_hours
FROM shipments
WHERE customs_hold = 1
GROUP BY hold_reason
ORDER BY holds DESC;
