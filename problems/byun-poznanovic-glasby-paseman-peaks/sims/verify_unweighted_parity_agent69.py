#!/usr/bin/env python3
"""Exact finite remainder and rational bounds for unweighted parity reduction."""
from collections import Counter
from fractions import Fraction as Q
from math import comb

def cert(r, m, expected):
    b = [comb(m, i) for i in range(r + 2)]
    d = [comb(r, i) for i in range(r + 1)]
    e = [comb(r + 1, i) for i in range(r + 2)]
    c = Counter(x * y for x in b[:-1] for y in e)
    c.subtract(x * y for x in b for y in d)
    c = {x: v for x, v in c.items() if v}
    P = max(c)
    sg = 1 if c[P] > 0 else -1
    C = sg * c[P]
    opposite = [(x, -sg * v) for x, v in c.items() if sg * v < 0]
    L = 4
    if opposite:
        N = max(x for x, v in opposite)
        V = sum(v for x, v in opposite)
        assert P > N
        while C * P ** L <= V * N ** L:
            L += 1
            assert L <= 2048
        assert C * P ** L > V * N ** L
    assert sg == expected(L), (r, m, L, sg)
    if r == 2 and m == 7:
        assert L >= 6
    for l in range(4, L):
        S = sum(x ** l for x in b[:-1])
        D = sum(x ** l for x in d)
        E = sum(x ** l for x in e)
        H = S * E - (S + b[-1] ** l) * D
        assert H * expected(l) > 0, (r, m, l, H)
    return L - 4, L

def c(l, t):
    return Q(3, 2) * l * t ** l / (1 - t ** l) ** 2

def main():
    assert c(4, Q(8, 15)) < 1
    t = Q(32, 63)
    assert c(4, t) + Q(4, 8 * 31) < Q(1, 2)
    assert c(5, t) + Q(5, 8 * 31) < Q(1, 2)
    assert c(6, t) + Q(32, 4 * 31) < Q(1, 2)
    assert c(4, Q(64, 127)) + Q(1, 32) < Q(1, 2)
    assert Q(200, 99) < Q(261, 125)
    print("PASS: exact rational bounds")
    first = [cert(r, 3 * r, lambda l: 1) for r in range(1, 15)]
    second = [cert(r, 3 * r + 1, lambda l: 1) for r in range(1, 30, 2)]
    third = cert(2, 7, lambda l: 1 if l < 6 else -1)
    assert sum(n for n, L in first) == 2908
    assert sum(n for n, L in second) == 2696
    assert third == (14, 18)
    print("PASS: 5618 finite exact signs and 30 certified infinite exponent tails")

if __name__ == "__main__":
    main()
