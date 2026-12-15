#!/usr/bin/env python3
"""Exact finite check that the primitive-root coefficient modulus survives.

For each admissible internal suffix mass A, set K=3630+A, h=gcd(1089,K),
t=K/h.  Compute Phi_t(2) exactly, then repeatedly divide by gcd(N,K).
The proof in the accompanying Agent 9 review explains why Zsigmondy's
primitive prime divisor survives: t>=11 and every prime divisor of h is
3 or 11, whereas a primitive prime ell satisfies ell>t.
"""
from functools import lru_cache
from math import gcd, isqrt

M = 1089
A_MIN = 2
A_MAX = 484


def divisors(n: int):
    low, high = [], []
    for d in range(1, isqrt(n) + 1):
        if n % d == 0:
            low.append(d)
            if d * d != n:
                high.append(n // d)
    return low + high[::-1]


@lru_cache(maxsize=None)
def cyclotomic_at_two(n: int) -> int:
    # Product_{d|n} Phi_d(2) = 2^n - 1.
    value = (1 << n) - 1
    for d in divisors(n):
        if d < n:
            value //= cyclotomic_at_two(d)
    return value


def strip_k_primes(value: int, k: int) -> int:
    while True:
        g = gcd(value, k)
        if g == 1:
            return value
        value //= g


def main() -> None:
    rows = []
    for A in range(A_MIN, A_MAX + 1):
        K = 3630 + A
        h = gcd(M, K)
        t = K // h
        assert h < M
        assert t >= 11
        N = strip_k_primes(cyclotomic_at_two(t), K)
        assert gcd(N, K) == 1
        assert N > 1, (A, K, h, t)
        rows.append((A, K, h, t, N.bit_length()))

    min_bits = min(row[4] for row in rows)
    minima = [row for row in rows if row[4] == min_bits]
    print(
        f"PASS: {len(rows)} admissible A values; "
        f"t in [{min(row[3] for row in rows)}, {max(row[3] for row in rows)}]; "
        f"minimum surviving N bit length={min_bits}; rows={minima}"
    )


if __name__ == "__main__":
    main()
