# Trade & Transportation Scorecard (Power BI)

**Sample data — learning project.** All carriers, brokers, shipments and costs are fictional.

## The question
Where do export shipments get delayed, held at customs, or overbilled, and which brokers and carriers are driving it?

## The data
`sample_export_shipments.csv`: 525 fictional export shipments (Oct 2025 – Sep 2026) by Truck, Ocean and Air to Canada, Mexico, Colombia, Brazil, the UK, Germany, Chile and Saudi Arabia.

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

## Tools
Power BI, Excel
