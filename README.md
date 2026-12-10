# Trade & Transportation Scorecard (Power BI)

**Sample data — learning project.** All carriers, brokers, shipments and costs are fictional.

## The question
Where do export shipments get delayed, held at customs, or overbilled, and which brokers and carriers are driving it?

## The data
`sample_export_shipments.csv`: 525 fictional export shipments (Oct 2025 – Sep 2026) by Truck, Ocean and Air to Canada, Mexico, Colombia, Brazil, the UK, Germany, Chile, Saudi Arabia and Australia.

## What I built
A one-page Power BI scorecard with:
- KPI cards: On-Time %, First-Pass Docs %, Customs Hold %, Avg Clearance Hours, Overbilled Amount
- Customs clearance time by broker
- Overbilling caught by carrier (invoiced vs. quoted)
- Why shipments get held (missing certificate of origin, HTS code errors, export license review, etc.)
- First-pass documentation % by month
- Destination and mode filters

![Dashboard screenshot](tradedashboard.png)

## What I found
- On-time delivery is about 89%, and about 91% of shipments clear documents on the first pass.
- First-pass documentation improved from 84% to 98% over the year.
- Clearance time varies by broker: roughly 22 hours for the fastest vs. 36 for the slowest.
- About 4.6% of shipments were held at customs, mostly for document problems that can be prevented.
- Overbilling totals about $26.6K, with the ocean carriers highest.

## How I'd use this at work
- Most customs holds came from document problems, so a pre-shipment document check would prevent many of them.
- Comparing clearance hours by broker shows which brokers to review first.
- Checking carrier invoices against quotes catches overbilling before it is paid.

## SQL analysis
`sql/` loads the shipments into a SQLite database with two reference tables: `brokers` (each broker's agreed clearance time, fictional) and `destinations` (region and US free trade agreement status). Ten queries answer the scorecard's questions with joins, CTEs, window functions (`LAG`, `RANK`, running `SUM`) and a correlated subquery. All results are in [`sql/results.md`](sql/results.md).

| # | Question | SQL used |
|---|---|---|
| 1 | Headline KPIs for the year | aggregates, `CASE` |
| 2 | Is first-pass documentation improving month to month? | CTE, `LAG` |
| 3 | Are brokers meeting their agreed clearance time? | `JOIN` |
| 4 | Which carriers overbill, and by how much? | `GROUP BY` |
| 5 | Why are shipments held at customs? | window function share of total |
| 6 | Which lanes are riskiest? | CTE, `HAVING`, `RANK` |
| 7 | Do free trade agreement destinations clear faster? | `JOIN` |
| 8 | On-time % by region against each mode's average | two CTEs, `JOIN` |
| 9 | Overbilled dollars by month, with a running total | `SUM` window |
| 10 | Which overcharges should be disputed first? | correlated subquery |

What the queries add to the dashboard:
- Broker B met its 30-hour clearance target on only 24% of shipments, against 74% for Broker A.
- Incomplete packing lists, missing certificates of origin and HTS code errors caused two-thirds of customs holds. Held shipments took about 89 to 103 hours to clear, depending on the reason, against 29.6 hours for all shipments.
- Destinations with a US free trade agreement had fewer holds (3.9% against 6.3%). That is a pattern in the sample, not proof that the agreement caused it.
- 12 overbilled shipments were at least 1.5 times their carrier's average overcharge. That list is where I'd start disputes.

Run it:
```bash
pip install -r requirements.txt
python sql/run_queries.py
pytest
```

## Tools
Power BI, Excel, SQL (SQLite), Python (pandas, pytest)

## Copyright
© 2026 Melanie Rivera. All rights reserved. Shared as a portfolio for viewing. Please don't copy, reuse or redistribute this work without permission.
