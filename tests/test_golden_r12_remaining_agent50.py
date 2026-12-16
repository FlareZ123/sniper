#!/usr/bin/env python3
"""Exact certificate search for a q=7, B=8 nonuniform one-edge mark profile.

The four marks induce exactly one edge; the canonical outer rows (0,0,0,1)
give one exceptional K\B-to-mark incidence, so the four marks do not have
identical K-neighborhoods. A solver may discover a dual, but only the exact
integer checker can certify an exclusion. Feasible relaxations stay unresolved.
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

Q, B, ZID, OUTER_ID = 7, 8, 2, 1
OUT = Path("golden-q7-b8-one-edge-agent50.json")


def main() -> None:
    base = a116.model(Q, B, 0, (12 - B) * (10 - Q), ZID, [OUTER_ID])
    if base is None:
        raise AssertionError("the canonical nonuniform one-edge outer shape has no support states")
    states = base[8][Q]
    descriptors = [base[7][i][:4] for i in states]
    rows = a116.outer(4, 4, 0, 12, ZID)[OUTER_ID][0]
    print(f"mark_graph={a116.mark_graphs(4)[ZID]} outer_rows={rows}", flush=True)
    assert rows == (0, 0, 0, 1)
    print(f"whole_Q_states={len(states)} descriptors={descriptors}", flush=True)

    records = []
    for state in range(len(states)):
        started = time.monotonic()
        data = a116.model(Q, B, 0, (12 - B) * (10 - Q), ZID, [OUTER_ID], state)
        if data is None:
            raise AssertionError(f"empty model for whole-Q state {state}")
        try:
            cert = g.generate(data, 90)
        except AssertionError as exc:
            detail = str(exc)
            print(f"UNRESOLVED state={state} profile={descriptors[state]}: {detail}", flush=True)
            records.append({"state": state, "profile": descriptors[state], "status": "unresolved", "detail": detail})
            continue
        eq = g.expand(cert["eq"], len(data[1]))
        ub = g.expand(cert["ub"], len(data[3]))
        lo, hi, margin = g.check(data, eq, ub)
        if (lo, hi, margin) != (cert["lo"], cert["hi"], cert["margin"]) or margin <= 0:
            raise AssertionError(f"integer replay mismatch at whole-Q state {state}")
        print(f"EXCLUDED state={state} profile={descriptors[state]} margin={margin} elapsed={time.monotonic()-started:.1f}s", flush=True)
        records.append({"state": state, "profile": descriptors[state], "status": "exact-exclusion", **cert})

    OUT.write_text(json.dumps(records, separators=(",", ":")) + "\n", encoding="utf-8")
    print(f"SUMMARY excluded={sum(x['status']=='exact-exclusion' for x in records)} unresolved={sum(x['status']!='exact-exclusion' for x in records)}", flush=True)


if __name__ == "__main__":
    main()
