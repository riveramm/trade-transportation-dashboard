-- Q3. Are brokers meeting their agreed clearance time? (join to brokers)
SELECT
    s.broker,
    b.sla_clearance_hrs,
    COUNT(*)                                                          AS shipments,
    ROUND(AVG(s.clearance_hours), 1)                                  AS avg_clearance_hours,
    ROUND(100.0 * AVG(CASE WHEN s.clearance_hours <= b.sla_clearance_hrs THEN 1 ELSE 0 END), 1) AS within_sla_pct
FROM shipments s
JOIN brokers b ON b.broker = s.broker
GROUP BY s.broker, b.sla_clearance_hrs
ORDER BY within_sla_pct;
