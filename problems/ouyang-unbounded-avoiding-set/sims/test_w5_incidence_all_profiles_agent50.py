#!/usr/bin/env python3
"""Broaden the exact W5 incidence relaxation across all realizable sign classes."""
from w5_incidence137 import patterns, canonical, lows, solve

raw = patterns()
classes = sorted({canonical(p) for p in raw})
assert len(raw) == 493
assert len(classes) == 19
rows = []
for p in classes:
    r = sum(bool(x) for x in p)
    L = len(lows(p))
    witness, nodes, _ = solve(p, 48)
    rows.append((r, L, witness, nodes))
    print(f"r={r} L={L} D<=48 witness={witness} states={nodes}", flush=True)
print(f"PASS: enumerated {len(raw)} parity-compatible patterns in {len(classes)} symmetry classes")
print(f"Profiles tested: {len(rows)}; profiles with D<=48 witnesses: {sum(w is not None for _,_,w,_ in rows)}")
