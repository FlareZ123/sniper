#!/usr/bin/env python3
"""Replay fixed-pair extraction from Agent52's pinned CTblLib certificate."""
from math import gcd
from pathlib import Path
from functools import reduce

p = Path(__file__).resolve().parents[1] / "im-results" / "sporadic-defect-certificate-agent52.txt"
tables = {}
for line in p.read_text().splitlines():
    if not line or line.startswith("#"):
        continue
    name, order, count, defect, raw = line.split("|")
    order, count = int(order), int(count)
    cs = list(map(int, raw.split(",")))
    assert len(cs) == count and cs[0] == order
    assert all(order % c == 0 for c in cs)
    assert sum(order // c for c in cs) == order
    assert reduce(gcd, cs) == 1 and defect == "D=1"
    assert name not in tables
    tables[name] = cs
assert len(tables) == 40
assert sum(map(len, tables.values())) == 2149
rows = []
for name, cs in tables.items():
    if name.endswith(".2"):
        continue
    ext = tables.get(name + ".2")
    outer = 1 if ext is None else 2
    us = cs if ext is None else [u for u in ext if u % 2 == 1]
    u, v = min(((u,v) for u in us for v in cs if gcd(u,v)==1), key=lambda uv: uv[0]*uv[1])
    rows.append((name, outer, u, v))
assert len(rows) == 27
assert sum(outer == 2 for _, outer, _, _ in rows) == 13
for name, outer, u, v in rows:
    assert gcd(u,v)==1 and gcd(u,outer)==1
    print(name, outer, u, v, sep="|")
print("PASS: 27 fixed pairs across 40 tables; 2,149 centralizer sizes")
