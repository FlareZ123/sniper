#!/usr/bin/env python3
"""Exact arithmetic certificate for the all-n rank-four gonality proof.
No divisor, graph-subset, or packing search. Packing numbers are the classical
D(n,4,3) theorem, as cited in all-rank-four-gonality-agent40.md.
"""
from fractions import Fraction as F
from math import comb


def packing(n):
    return n * (((n - 1) * ((n - 2) // 2)) // 3 - (n % 6 == 0)) // 4


def edge_envelope(n, lim):
    """Induced edge upper bounds by size and clique cap (proof in manuscript)."""
    l = n - 3
    U = [[0] * (l + 1) for _ in range(lim + 1)]
    for a in range(1, lim + 1):
        for c in range(2, l + 1):
            if c > a:
                U[a][c] = U[a][c - 1]
                continue
            z = min(comb(a, 2), 2 * (c - 1) * a)
            if c >= 3:
                z = min(z, comb(c, 2) + 2 * (a - c) + U[a - c][c])
            U[a][c] = max(U[a][c - 1], z)
    return [row[l] for row in U]


def shell2(l, s):
    return (F(16, l) + F(24, 5 * l * (l - 2))) / (1 - F(s, 3 * comb(l, 3)))


# n, packing alpha, maximum burned size, K (0 means shell2), coefficient,
# excess bound, maximum possible burned star size of a conflicting pair.
TABLE = [
    (8, 14, 4, 10, F(16, 7), 0, 0),
    (9, 18, 7, 10, F(2), 6, 2),
    (10, 30, 11, 13, F(44, 25), 0, 0),
    (11, 35, 16, 16, F(106, 67), 10, 3),
    (12, 51, 22, 19, F(62, 43), 6, 0),
    (13, 65, 31, 22, F(142, 105), 9, 2),
    (14, 91, 42, 22, F(37, 29), 0, 0),
    (15, 105, 60, 25, F(83, 66), 12, 2),
    (16, 140, 111, 0, F(1808, 1245), 0, 0),
    (17, 157, 138, 0, F(1066, 795), 19, 2),
    (18, 198, 168, 0, F(56, 45), 8, 0),
    (19, 228, 202, 0, F(858, 739), 20, 2),
    (20, 285, 239, 0, F(9792, 9005), 0, 0),
    (21, 315, 283, 0, F(11084, 10825), 23, 2),
]
for n, A, s_expected, K, c_expected, e_expected, b_expected in TABLE:
    N, d, l = comb(n, 4), 4 * (n - 4), n - 3
    assert packing(n) == A
    m = N - A
    lim = (m - 1) // (n - 2)
    U = edge_envelope(n, lim)
    s = max(a for a in range(1, lim + 1)
            if max(d * a - 2 * U[a], (n * a * (N - a) + N - 1) // N) <= m)
    assert s == s_expected
    bs = range(2, min(s, l) + 1)
    H = lambda b: max(0, 3 * comb(b, 2) + b - s)
    if K:
        lower = min(K * (l - b) + H(b) for b in bs)
        assert lower > 0
        c = F(4 * K + 6 * (l - 1), lower)
    else:
        assert 3 * comb(l, 3) > s
        c = shell2(l, s)
    assert c == c_expected and c < 4
    e = int(4 * (F(N, l) - A) / (4 - c))
    b = max((b for b in bs if (b - 1) * (l - b) + H(b) <= e), default=0)
    assert (e, b) == (e_expected, b_expected)
    if b:
        assert l - b > 4 or (n == 9 and l - b == 4 and 2 * 4 > n - 4)
    print(n, A, s, K, str(c), e, b)

# For l>=19 (n>=22), bound s by N/(n-2), giving the following decreasing
# upper envelope. Both terms in the numerator decrease, and the denominator
# increases, because (l+3)/(l-1) and (l+2)/(l-2) decrease.
l = 19
c = (F(16, l) + F(24, 5 * l * (l - 2))) / (1 - F((l + 3) * (l + 2), 12 * (l - 1) * (l - 2)))
assert c == F(49824, 50825) and c < 1
print("PASS: rank-four gonality and strict excess closure for every n>=8")
