"""Checks that every query runs and that key results match pandas on the raw CSV."""

import sys
from pathlib import Path

import pandas as pd
import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "sql"))

from load_db import ROOT, build  # noqa: E402
from run_queries import run_all  # noqa: E402


@pytest.fixture(scope="module")
def results(tmp_path_factory):
    return run_all(build(tmp_path_factory.mktemp("db") / "trade.db"))


@pytest.fixture(scope="module")
def raw():
    return pd.read_csv(ROOT / "sample_export_shipments.csv")


def test_all_ten_queries_return_rows(results):
    assert len(results) == 10
    assert all(len(df) > 0 for df in results.values())


def test_overall_kpis_match_pandas(results, raw):
    row = results["01_overall_kpis.sql"].iloc[0]
    assert row["shipments"] == len(raw)
    assert row["on_time_pct"] == pytest.approx(round(100 * raw["on_time"].mean(), 1))
    over = (raw["invoiced_cost"] - raw["quoted_cost"])[raw["overbilled"] == 1].sum()
    assert row["overbilled_amount"] == pytest.approx(round(over, 2))


def test_running_total_ends_at_overall_overbilled(results):
    total = results["01_overall_kpis.sql"].iloc[0]["overbilled_amount"]
    assert results["09_overbilling_running_total.sql"]["running_total"].iloc[-1] == pytest.approx(total)


def test_hold_reason_shares_add_to_100(results):
    assert results["05_hold_reasons.sql"]["share_of_holds_pct"].sum() == pytest.approx(100, abs=0.5)


def test_every_shipment_joins_to_reference_tables(results, raw):
    assert results["07_fta_vs_non_fta.sql"]["shipments"].sum() == len(raw)
    assert results["03_broker_vs_sla.sql"]["shipments"].sum() == len(raw)
