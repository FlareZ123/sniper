#!/usr/bin/env python3
"""Independent exact divisor-pair check for the integral-spectrum sieve."""
from math import isqrt

def divisor_pairs(square):
    for d in range(1, isqrt(square) + 1):
        if square % d == 0:
            q = square // d
            yield d, q
            if d != q:
                yield q, d

def check():
    pairs = retained = 0
    for t in range(2, 501):
        a = t * (t - 1)
        m = 2 * t - 1
        for mu, q in divisor_pairs(a * a):
            pairs += 1
            plus = (t - 1) * mu + t * q
            minus = t * mu + (t - 1) * q
            diff = abs(mu - q)
            assert ((plus % m == 0) and (minus % m == 0)) == (diff % m == 0)
            assert (plus + minus) % m == 0
            if diff % m == 0:
                retained += 1
                n = mu + 2 * a + q + 1
                k, lam = mu + a, mu - 1
                mp, mn = a + plus // m, a + minus // m
                assert mp > 0 and mn > 0 and mp + mn == n - 1
                assert 4 * a + 1 <= n <= (a + 1) ** 2 + 1
                assert (n, n-k-1, n-2*k+mu-2, n-2*k+lam) == (n, a+q, q-1, q)
    print(f"PASS: {pairs} divisor pairs; {retained} retained rows; t=2..500")

if __name__ == "__main__":
    check()
