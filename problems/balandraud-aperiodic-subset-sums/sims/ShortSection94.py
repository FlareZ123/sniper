#!/usr/bin/env python3
"""Usage: ./refine100 | python3 ShortSection94.py > residual94.tsv.
Input is the six-column stdout of RankTwoRefinement100.cpp; stderr is free
for diagnostics. All decisions use integers only. See companion proof.
"""
from collections import Counter
from math import isqrt
import sys


def prime(q):
    return q >= 2 and all(q % d for d in range(2, isqrt(q) + 1))


def gate(row):
    m, M, u, b, a, c = row
    q = M // 4
    t = 2 ** (int(a > 1) + int(c > 1))
    k = (b - 1) // 2
    if b >= 4 and 2 * m - q > 8 and 3 * m > 2 * q and 2 * m - q > t:
        return "dense difference extension"
    if b >= 5 and 2 * (m - 1) - q > t:
        return "robust two-sum cover"
    if k >= 1 and k <= m - 1 and prime(q) and k * (m - 1 - k) + 1 >= q:
        return "prime restricted-sum cover"
    if b >= 4 and a > 1 and c == 1 and m + u > q // 2 + 2:
        return "signed involution matching"
    return "residual"


def main():
    rows = [tuple(map(int, line.split())) for line in sys.stdin if line.strip()]
    assert len(rows) == len(set(rows)) == 433
    asymmetric = []
    for row in rows:
        m, M, u, b, a, c = row
        assert 1 <= c <= a and M % 2 ** (a + c) == 0
        assert M // 2 ** (a + c) % 2 == 1
        assert 0 <= u <= m and (m - u) % 2 == 0 and b >= 4
        if u:
            asymmetric.append(row)
    assert len(asymmetric) == 380
    counts = Counter()
    for row in asymmetric:
        verdict = gate(row)
        counts[verdict] += 1
        if verdict == "residual":
            print(*row)
    print(dict(counts), file=sys.stderr)
    assert counts == {"dense difference extension": 89,
                      "robust two-sum cover": 74,
                      "prime restricted-sum cover": 22,
                      "signed involution matching": 48,
                      "residual": 147}


if __name__ == "__main__":
    main()
