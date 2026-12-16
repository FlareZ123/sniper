#!/usr/bin/env python3
"""Verify all exact local coefficient comparisons from the C++ census."""
from itertools import product
from collections import Counter
from fractions import Fraction
import sys

def intparts(n, lo=1):
    if n == 0:
        yield ()
        return
    for k in range(lo, n + 1):
        for p in intparts(n - k, k):
            yield (k,) + p

def conv(p, q, limit):
    r = Counter()
    for (a, b), x in p.items():
        for (c, d), y in q.items():
            if a + b + c + d <= limit:
                r[a + c, b + d] += x * y
    return r

def read_profiles(path):
    allp = {}
    with open(path) as f:
        while line := f.readline():
            n, N, k = map(int, line.split())
            z = list(map(int, f.readline().split()))
            uv = list(zip(z[::2], z[1::2]))
            assert len(uv) == k and n not in allp
            allp[n] = []
            for _ in range(N):
                rank, *vals = map(int, f.readline().split())
                assert len(vals) == k and 0 <= rank <= 5
                p = {}
                for (u, v), x in zip(uv, vals):
                    assert x >= 0
                    if x:
                        p[u, v] = p[v, u] = x
                allp[n].append((rank, p))
    assert {n: len(p) for n, p in allp.items()} == {
        2: 1, 3: 2, 4: 5, 5: 17, 6: 79, 7: 569, 8: 5660
    }
    return allp

def main():
    allp = read_profiles(sys.argv[1])
    comparisons = [
        (1, 3, 2, 2, Fraction(3, 2), 25),
        (1, 4, 2, 3, Fraction(2), 65),
        (1, 5, 2, 4, Fraction(4), 166),
        (1, 5, 3, 3, Fraction(6), 166),
        (2, 4, 3, 3, Fraction(3, 2), 767),
        (2, 5, 3, 4, Fraction(3), 5769),
    ]
    for u, v, r, s, expected, cases in comparisons:
        best = None
        ct = 0
        for jrank in range(max(u, v), u + v + 1):
            for types in intparts(jrank):
                for choices in product(*(allp[k + 1] for k in types)):
                    if sum(x[0] for x in choices) > 5:
                        continue
                    P = {(0, 0): 1}
                    for _, p in choices:
                        P = conv(P, p, u + v)
                    x = P.get((u, v), 0)
                    y = P.get((r, s), 0)
                    if x == 0:
                        continue
                    ct += 1
                    ratio = Fraction(y, x)
                    assert ratio >= expected, (u, v, r, s, types, ratio)
                    if best is None or ratio < best:
                        best = ratio
        assert best == expected and ct == cases, (best, ct)
        print((u, v), "->", (r, s), "minimum", best, "cases", ct)
    print("PASS")

if __name__ == "__main__":
    main()
