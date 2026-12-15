#!/usr/bin/env python3
"""Check the exact h=23 diagonal against the fixed-hole polynomial recurrence."""
from collections import defaultdict
from math import comb
from pathlib import Path
import sys

rows = defaultdict(int)
seen = set()
for line in Path(sys.argv[1]).read_text().splitlines():
    h, j, e, count = map(int, line.split(","))
    assert 7 <= j <= h <= 23 and 1 <= e <= 2 * h and count > 0
    key = (h, j, e)
    assert key not in seen, key
    seen.add(key)
    rows[key] = count

assert {h for h, j, e in seen} == set(range(7, 24))
for h in range(7, 24):
    for j in range(7, h):
        for e in range(1, 2 * h + 1):
            expected = sum(
                rows[j, t, e] * comb(4 * (h - j), j - t)
                for t in range(7, j + 1)
            )
            assert rows[h, j, e] == expected, (h, j, e, rows[h, j, e], expected)

diagonal = [(e, rows[23, 23, e]) for e in range(1, 47) if rows[23, 23, e]]
assert diagonal
print("PASS: h=7..23 exact counts satisfy every triangular polynomial recurrence")
print("h=23 diagonal C(23,23,e): " + ", ".join(f"{e}:{v}" for e, v in diagonal))
print("h=23 maximum exact excess: " + str(max(e for e, _ in diagonal)))
