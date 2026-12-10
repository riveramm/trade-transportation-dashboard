-- Q10. Overbilled shipments where the overcharge is at least 1.5 times that
-- carrier's average overcharge (correlated subquery): the first ones to dispute.
SELECT
    s.shipment_id,
    s.ship_date,
    s.carrier,
    s.destination,
    ROUND(s.invoiced_cost - s.quoted_cost, 2)  AS overcharge,
    ROUND((SELECT AVG(x.invoiced_cost - x.quoted_cost)
           FROM shipments x
           WHERE x.carrier = s.carrier AND x.overbilled = 1), 2) AS carrier_avg_overcharge
FROM shipments s
WHERE s.overbilled = 1
  AND s.invoiced_cost - s.quoted_cost >= 1.5 * (
        SELECT AVG(x.invoiced_cost - x.quoted_cost)
        FROM shipments x
        WHERE x.carrier = s.carrier AND x.overbilled = 1)
ORDER BY overcharge DESC;
