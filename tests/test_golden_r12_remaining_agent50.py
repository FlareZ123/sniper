#!/usr/bin/env python3
"""Explore the five surviving q=8, B=10 whole-Q profiles exactly.

The LP is only a certificate-discovery aid. Every emitted exclusion is checked
again by the integer certificate checker in golden-highcore-agent116.py.
A missing certificate is reported as unresolved, never as a graph witness.
"""
from __future__ import annotations

import importlib.util
import json
from pathlib import Path
import sys
import time

HERE = Path(__file__).resolve().parents[1] / "problems/imaginary-independence-root-minimum/sims"
spec = importlib.util.spec_from_file_location("golden_arbitrary_marks", HERE / "golden-arbitrary-marks-agent116.py")
a116 = importlib.util.module_from_spec(spec)
assert spec and spec.loader
sys.modules[spec.name] = a116
spec.loader.exec_module(a116)
g = a116.g

# (B, mark-graph id, canonical outer-shape index, forced whole-Q state).
# The sixth original residual (10,0,0,5) was excluded by Agent 55.
CASES = [
    (10, 0, 0, 0),
    (10, 0, 1, 0),
    (10, 0, 2, 0),
    (10, 1, 0, 0),
    (10, 1, 2, 0),
]
OUT = Path("golden-r12-agent50-certificates.json")


def main() -> None:
    records = []
    for B, zid, outer_id, state in CASES:
        started = time.monotonic()
        data = a116.model(8, B, 0, (12 - B) * 2, zid, [outer_id], state)
        if data is None:
            raise AssertionError(f"empty support model for {(B, zid, outer_id, state)}")
        try:
            cert = g.generate(data, 150)
        except AssertionError as exc:
            print(f"NO_CERT {(B, zid, outer_id, state)}: {exc}", flush=True)
            records.append({"case": [B, zid, outer_id, state], "status": "no-certificate", "detail": str(exc)})
            continue
        eq = g.expand(cert["eq"], len(data[1]))
        ub = g.expand(cert["ub"], len(data[3]))
        lo, hi, margin = g.check(data, eq, ub)
        if (lo, hi, margin) != (cert["lo"], cert["hi"], cert["margin"]) or margin <= 0:
            raise AssertionError(f"exact certificate mismatch for {(B, zid, outer_id, state)}")
        print(f"EXCLUDED {(B, zid, outer_id, state)} margin={margin} elapsed={time.monotonic()-started:.1f}s", flush=True)
        records.append({"case": [B, zid, outer_id, state], "status": "exact-exclusion", **cert})
    OUT.write_text(json.dumps(records, separators=(",", ":")) + "\n", encoding="utf-8")
    print(f"SUMMARY excluded={sum(x['status']=='exact-exclusion' for x in records)} unresolved={sum(x['status']!='exact-exclusion' for x in records)}", flush=True)


if __name__ == "__main__":
    main()
