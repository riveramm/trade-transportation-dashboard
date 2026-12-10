-- One row per export shipment (from sample_export_shipments.csv).
CREATE TABLE shipments (
    shipment_id      TEXT PRIMARY KEY,
    ship_date        TEXT NOT NULL,     -- YYYY-MM-DD
    month            TEXT NOT NULL,     -- YYYY-MM
    destination      TEXT NOT NULL,
    mode             TEXT NOT NULL,     -- Truck, Ocean, Air
    broker           TEXT NOT NULL,
    carrier          TEXT NOT NULL,
    docs_first_pass  INTEGER NOT NULL,  -- 1 = documents cleared on the first submission
    customs_hold     INTEGER NOT NULL,  -- 1 = held at customs
    hold_reason      TEXT,
    clearance_hours  REAL NOT NULL,
    quoted_cost      REAL NOT NULL,
    invoiced_cost    REAL NOT NULL,
    overbilled       INTEGER NOT NULL,  -- 1 = invoice flagged as above the agreed quote
    on_time          INTEGER NOT NULL   -- 1 = delivered on time
);

-- The clearance time each customs broker agreed to.
CREATE TABLE brokers (
    broker            TEXT PRIMARY KEY,
    sla_clearance_hrs REAL NOT NULL
);

-- Region and US free trade agreement status for each destination.
CREATE TABLE destinations (
    destination  TEXT PRIMARY KEY,
    region       TEXT NOT NULL,
    us_fta       INTEGER NOT NULL      -- 1 = US free trade agreement in place
);
