#!/usr/bin/env python3
"""Finite bases for the refined normalized derivative and equality valuation."""
from math import comb


def derivative_weighted(t, j, precision):
    """Stable normalized derivative modulo 2**precision."""
    N = 2 ** t
    m = max(1, precision - 3)
    W = 2 ** precision
    M = 2 ** (m + precision)
    total = 0
    for k in range(N):
        u = (-1) ** k * comb(N - 1, k)
        w = ((pow(u, 2 ** m, M) - 1) % M) // (2 ** m)
        total = (total + u * w * pow(2 * k + 1 - N, j, W)) % W
    return total


def derivative_unsigned(q):
    N = 2 ** q
    precision = 3 * q
    m = precision - 3
    W = 2 ** precision
    M = 2 ** (m + precision)
    total = 0
    for k in range(N):
        b = comb(N - 1, k)
        w = ((pow(b, 2 ** m, M) - 1) % M) // (2 ** m)
        total = (total + b * w) % W
    return total


def main():
    assert derivative_weighted(8, 1, 18) == 2 ** 15
    print("PASS: refined linear weighted moment at t=8")
    for q in range(4, 10):
        assert derivative_unsigned(q) == 3 * 2 ** (3 * q - 3), q
    print("PASS: refined unsigned derivative bases q=4..9")
    q, m = 4, 6
    A = 2 ** q - 1
    M = 2 ** (A + 3)
    F = sum(pow(comb(A, k), 2 ** m + 1, M)
            for k in range(A + 1)) % M
    assert F == 4 * 2 ** A
    print("PASS: direct equality case q=4,m=6")
    # Independent regression outside the bases (not needed for the proof).
    for q in range(10, 13):
        assert derivative_unsigned(q) == 3 * 2 ** (3 * q - 3), q
    for q in (9, 10):
        for j in (1, 3, 5, 7, 9, 11, 33, 99):
            assert derivative_weighted(q, j, 2 * q + 2) == (
                ((2 - j) % 8) * 2 ** (2 * q - 1)), (q, j)
    print("PASS: independent higher-q derivative regressions")


if __name__ == "__main__":
    main()
