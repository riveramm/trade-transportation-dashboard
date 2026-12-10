-- Q8. On-time % by region and mode, compared to that mode's overall rate.
-- Groups with fewer than 10 shipments are left out.
WITH by_region AS (
    SELECT d.region, s.mode, COUNT(*) AS shipments, AVG(s.on_time) AS on_time_rate
    FROM shipments s
    JOIN destinations d ON d.destination = s.destination
    GROUP BY d.region, s.mode
    HAVING COUNT(*) >= 10
),
by_mode AS (
    SELECT mode, AVG(on_time) AS mode_rate FROM shipments GROUP BY mode
)
SELECT
    r.region,
    r.mode,
    r.shipments,
    ROUND(100.0 * r.on_time_rate, 1)                     AS on_time_pct,
    ROUND(100.0 * (r.on_time_rate - m.mode_rate), 1)     AS vs_mode_avg_pts
FROM by_region r
JOIN by_mode m ON m.mode = r.mode
ORDER BY r.mode, vs_mode_avg_pts;
