#!/usr/bin/env python3
"""Exact finite parity-cost dual; standard library only."""
import gzip
from pathlib import Path
N, D = 3000, 10**10
with gzip.open(Path(__file__).with_name("harmonic-cost-dual7.txt.gz"), "rt") as f:
    rows = [tuple(map(int, line.split())) for line in f if line.strip()]
assert len(rows) == 1517
W = dict(rows)
assert len(W) == len(rows)
assert all(n >= 4 and w != 0 and (w < 0 or n <= N) for n, w in rows)
assert sum(W.values()) == 2323899191
def sign(n):
    return 1 if n % 2 == 0 else -1
count = 0
for a in range(4, N+1):
    for b in range(a+1, 2*a):
        c, r = divmod(a*b, b-a)
        if r or c <= b:
            continue
        count += 1
        lhs = (W.get(a, 0)+W.get(b, 0)+W.get(c, 0))*a*b*c
        rhs = D*(sign(a)*b*c+sign(b)*a*c+sign(c)*a*b)
        assert lhs <= rhs, (a,b,c,lhs,rhs)
assert count == 41604, count
print("PASS", len(W), "weights;", count, "edges; bound", sum(W.values()), "/", D)
