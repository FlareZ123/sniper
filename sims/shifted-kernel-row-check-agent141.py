#!/usr/bin/env python3
"""Exact regression checks for the shifted-kernel row-LC lemma.

The proof is in ../im-results/shifted-kernel-row-logconcavity-agent141.md.
This script is finite corroboration only; it is not the all-parameter proof.
"""
from fractions import Fraction
from math import comb


def threshold(t: int, c: int) -> int:
    m = t
    while comb(m, t) < c:
        m += 1
    return m


def check(t: int, d: int) -> int:
    assert t >= 4 and t % 2 == 0 and d >= 3
    c = d - 1
    E = t * c
    D = E + t
    m = threshold(t, c)
    checked = 0
    for i in range(m - t, E - m + 1):
        A, B = i + t, E - i
        assert A >= m and B >= m and A + B == D
        R = [Fraction(comb(A, t-j) * comb(B, j), comb(t, j))
             for j in range(t + 1)]
        K = [comb(t, j) * (R[j] - c * (-1)**j)
             for j in range(t + 1)]
        assert all(x >= 0 for x in K)
        for j in range(1, t):
            assert K[j] * K[j] >= K[j-1] * K[j+1], (t, d, i, j)
            checked += 1
        for j in range(2, t-1, 2):
            assert R[j] >= c * (E + 2), (t, d, i, j, R[j])
    return checked


def main() -> None:
    total = 0
    cases = 0
    for t in range(4, 22, 2):
        for d in range(3, 81):
            total += check(t, d)
            cases += 1
    print(f"PASS: {cases} parameter pairs; {total} exact row inequalities")


if __name__ == "__main__":
    main()
