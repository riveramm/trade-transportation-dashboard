"""Build trade.db (SQLite) from the sample shipments and two small reference tables.

Usage:
    python sql/load_db.py
"""

from __future__ import annotations

import sqlite3
from pathlib import Path

import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
DB = ROOT / "sql" / "trade.db"

# Fictional broker service levels: the clearance time each broker agreed to.
BROKERS = [
    ("Broker A", 24),
    ("Broker B", 30),
    ("Broker C", 30),
]

# Destination region, and whether the US has a free trade agreement with it.
# FTA status is general background for the sample, not trade advice.
DESTINATIONS = [
    ("Canada", "North America", 1),
    ("Mexico", "North America", 1),
    ("Colombia", "South America", 1),
    ("Chile", "South America", 1),
    ("Brazil", "South America", 0),
    ("United Kingdom", "Europe", 0),
    ("Germany", "Europe", 0),
    ("Saudi Arabia", "Middle East", 0),
    ("Australia", "Oceania", 1),
]


def build(db_path: Path = DB) -> Path:
    db_path.unlink(missing_ok=True)
    con = sqlite3.connect(db_path)
    con.executescript((ROOT / "sql" / "schema.sql").read_text())
    shipments = pd.read_csv(ROOT / "sample_export_shipments.csv")
    shipments.to_sql("shipments", con, if_exists="append", index=False)
    con.executemany("INSERT INTO brokers VALUES (?, ?)", BROKERS)
    con.executemany("INSERT INTO destinations VALUES (?, ?, ?)", DESTINATIONS)
    con.commit()
    con.close()
    return db_path


if __name__ == "__main__":
    print(f"Built {build()}")
