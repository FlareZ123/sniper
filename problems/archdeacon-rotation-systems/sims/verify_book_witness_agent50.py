#!/usr/bin/env python3
"""Directly verify the sharp book-rotation lower bounds through order 13."""
from itertools import combinations

def book(n):
    rows = []
    for v in range(n):
        a = [(v+k) % n for k in range(1, n)]
        rows.append(
            [u for u in a if (v+u) % n < n//2]
            + [u for u in reversed(a) if (v+u) % n >= n//2]
        )
    return rows

def pcount(rows):
    n = len(rows)
    pos = [{x: i for i, x in enumerate(r)} for r in rows]
    total = 0
    for q in combinations(range(n), 4):
        mask = 0
        for i, v in enumerate(q):
            x, y, z = [pos[v][u] for u in q if u != v]
            mask |= (((y-x) % (n-1) > (z-x) % (n-1)) ^ (i & 1)) << i
        total += mask in (0, 15)
    return total

expected = {11: 230, 12: 345, 13: 490}
for n, target in expected.items():
    rows = book(n)
    assert len(rows) == n
    assert all(len(row) == n-1 and set(row) == set(range(n)) - {v}
               for v, row in enumerate(rows))
    got = pcount(rows)
    assert got == target, (n, got, target)
print("PASS: book witnesses attain p(11)=230, p(12)=345, p(13)=490.")
