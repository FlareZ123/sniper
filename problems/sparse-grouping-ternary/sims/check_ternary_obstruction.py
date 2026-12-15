#!/usr/bin/env python3
"""Exact finite regression checks for the all-offset ternary counterexample.

The theorem is analytic, not inferred from finite enumeration. Large witness
depths are certified compactly instead of allocating exponentially long arrays.
"""
from fractions import Fraction as F
from itertools import accumulate


def digit_ones(i):
    d = 0
    while i:
        d += i % 3 == 1
        i //= 3
    return d


def weight(A, B, D, i):
    d = digit_ones(i)
    return A ** (2 * (D - d)) * B ** (2 * d)


def parameters(eps, m, delta):
    assert 0 < eps < 1 and m >= 1 and delta > 0
    K = 3
    while eps * (K + 2) >= K - 2:
        K += 1
    E = 3 * K * m + 2
    # (1+1/A)^(2E) <= 1/(1-2E/A); select A by linear bound.
    gap = 1 - eps * F(K + 2, K - 2)
    A = (F(2 * E, 1) / gap).__floor__() + 1
    B = A + 1
    q = F(B * B, A * A)
    assert eps * F(K + 2, K - 2) * q ** E < 1
    R = F((2 * A + B) ** 2, 3 * (2 * A * A + B * B))
    assert 0 < R < 1
    D = max(1, ((max(F(1), delta ** -3) - 1) / (1 / R - 1)).__ceil__())
    # D >= m is a simple sufficient bound for 3**D >= m.
    D = max(D, m)
    assert 1 + D * (1 / R - 1) >= delta ** -3
    return K, A, B, D


def check_small(A, B, D, K, m):
    n, T = 3 ** D, 2 * A * A + B * B
    a = [weight(A, B, D, i) for i in range(n)]
    p = [0, *accumulate(a)]
    assert p[-1] == T ** D
    assert sum(A ** (D - digit_ones(i)) * B ** digit_ones(i)
               for i in range(n)) == (2 * A + B) ** D
    for r in range(D + 1):
        L = 3 ** r
        W = [p[i + L] - p[i] for i in range(0, n, L)]
        for u, w in enumerate(W):
            assert w == T ** r * weight(A, B, D - r, u)
        for u in range(len(W) - 1):
            assert abs(digit_ones(u + 1) - digit_ones(u)) == 1
            assert W[u + 1] * A * A <= W[u] * B * B
            assert W[u] * A * A <= W[u + 1] * B * B
    q = F(B * B, A * A)
    global_bound = F(K + 2, K - 2) * q ** (3 * K * m + 2)
    groups = 0
    for mp in range(1, min(m, n) + 1):
        for k in range(1, n // mp + 1):
            L = 1
            if k >= K:
                while 3 * L * K <= k:
                    L *= 3
                assert K * L <= k < 3 * K * L
                bound = F(k + 2 * L, k - 2 * L) * q ** (3 * K * m + 2)
            else:
                bound = q ** (m * K)
            assert bound <= global_bound
            for h in range(n - mp * k + 1):
                b = [p[h + (j + 1) * k] - p[h + j * k] for j in range(mp)]
                assert max(b) * bound.denominator <= min(b) * bound.numerator
                if k >= K:
                    first, last = h // L, (h + mp * k - 1) // L
                    assert (last - first + 1) * L <= mp * k + 2 * L
                    W = [p[(u + 1) * L] - p[u * L] for u in range(first, last + 1)]
                    lo, hi = min(W), max(W)
                    for w in b:
                        assert (k - 2 * L) * lo <= L * w <= (k + 2 * L) * hi
                groups += 1
    # Check the square-root moment inequality in its squared integer form.
    for delta in [F(1, 20), F(1, 3), F(1, 2), F(3, 4), F(1)]:
        H = sum(w * n * delta.denominator >= delta.numerator * p[-1] for w in a)
        assert H * H * delta.numerator * p[-1] <= (
            delta.denominator * n * (2 * A + B) ** (2 * D))
    return groups


def main():
    checks = 0
    for D in range(1, 6):
        for A, B in [(1, 2), (3, 4), (7, 8)]:
            checks += check_small(A, B, D, 3, 5)
    certs = 0
    for eps in [F(1, 10), F(1, 2), F(4, 5), F(99, 100)]:
        for m in [1, 2, 7, 20]:
            for delta in [F(1, 3), F(1, 10), F(1, 100), F(2)]:
                parameters(eps, m, delta)
                certs += 1
    # Explicit, close-to-uniform actual grouped masses at every offset/width.
    K, A, B, D = parameters(F(1, 2), 5, F(1, 10))
    checks += check_small(A, B, 5, K, 5)
    print(f"PASS: {checks} complete small-depth groupings; {certs + 1} compact parameter certificates")


if __name__ == "__main__":
    main()
