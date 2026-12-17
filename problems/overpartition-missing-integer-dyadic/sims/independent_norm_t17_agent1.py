#!/usr/bin/env python3
"""Independent t=17 norm-row parity check, outside the t<=15 census."""
from collections import defaultdict
from itertools import product
from math import gcd, isqrt

T = 17
NORM = 1 << (T + 2)
PRIMES = (3, 5, 11)
SECTORS = tuple(product((1, -1), repeat=3))
EXPECTED = (1, 1, 1, 0, 0, 1, 0, 0)


def factorization(n):
    factors = []
    p = 2
    while p * p <= n:
        if n % p == 0:
            exponent = 0
            while n % p == 0:
                n //= p
                exponent += 1
            factors.append((p, exponent))
        p += 1
    if n > 1:
        factors.append((n, 1))
    return factors


def sector(m):
    return tuple(
        1 if pow((-m) % p, (p - 1) // 2, p) == 1 else -1
        for p in PRIMES
    )


def main():
    parity = {s: 0 for s in SECTORS}
    prime_witnesses = []
    seen = set()
    rows = 0
    one_prime_rows = 0
    for v in range(1, isqrt(NORM // 7) + 1, 2):
        v2 = v * v
        for u in range(1, isqrt(NORM - 7 * v2) + 1, 2):
            numerator = NORM - u * u
            if numerator % v2:
                continue
            m = numerator // v2
            if m < 7 or m % 8 != 7 or m in seen:
                continue
            seen.add(m)
            rows += 1
            factors = factorization(m)
            if len(factors) != 1 or m == 7:
                continue
            one_prime_rows += 1
            s = sector(m)
            parity[s] ^= 1
            if len(factors) == 1 and factors[0][1] == 1:
                prime_witnesses.append((m, u, v, s))

    actual = tuple(parity[s] for s in SECTORS)
    print("t=17 cumulative norm rows:", rows)
    print("t=17 one-prime exact-order rows:", one_prime_rows)
    print("t=17 exact-order parity:", actual)
    print("prime fundamental witnesses:", sorted(prime_witnesses)[:20])
    assert actual == EXPECTED, (actual, EXPECTED)
    assert any(m == 524287 and u == 1 and v == 1 for m, u, v, _ in prime_witnesses)
    print("PASS: direct t=17 norm enumeration agrees with the exact-order sector formula.")


if __name__ == "__main__":
    main()
