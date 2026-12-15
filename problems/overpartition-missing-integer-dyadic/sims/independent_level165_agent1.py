#!/usr/bin/env python3
"""Independent small-order replay of Agent40's eight-sector parity theorem.

This checker does not use modular symbols, Hecke traces, the author's checker,
or Lean's recurrence.  It enumerates the positive odd norm rows directly,
computes proper class numbers by reduced primitive binary quadratic forms,
then performs ordinary divisor Mobius inversion.
"""
from itertools import product
from math import gcd, isqrt

PRIMES = (3, 5, 11)
SECTORS = tuple(product((1, -1), repeat=3))
A = (1, 1, 1, 1, 0, 0, 0, 0)
B = (1, 1, 1, 1, 1, 1, 1, 1)
E = (1, 1, 1, 0, 0, 1, 0, 0)
DELTA = (0, 0, 0, 0, 0, 0, 1, 0)


def legendre(a, p):
    a %= p
    if a == 0:
        return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1


def proper_class_number(m):
    """Count reduced primitive positive forms of discriminant -m."""
    total = 0
    for a in range(1, isqrt(m // 3) + 1):
        for b in range(-a, a + 1):
            numerator = b * b + m
            if numerator % (4 * a):
                continue
            c = numerator // (4 * a)
            if c < a or gcd(gcd(a, abs(b)), c) != 1:
                continue
            # Standard reduced-form boundary convention: b >= 0 if
            # |b| = a or a = c.
            if (abs(b) == a or a == c) and b < 0:
                continue
            total += 1
    return total


def cumulative_norm_rows(t):
    """Return U_e(t) mod 2 and the number of distinct m with h_m | t."""
    target = 1 << (t + 2)
    counts = [0] * 8
    seen = set()
    for u in range(1, isqrt(target) + 1, 2):
        rem = target - u * u
        for v in range(1, isqrt(rem) + 1, 2):
            v2 = v * v
            if rem % v2:
                continue
            m = rem // v2
            assert m % 8 == 7
            assert m not in seen, ("nonunique norm row", t, m)
            seen.add(m)
            sector = tuple(legendre(-m, p) for p in PRIMES)
            assert all(x in (-1, 1) for x in sector)
            counts[SECTORS.index(sector)] += proper_class_number(m)
    return tuple(x % 2 for x in counts), len(seen)


def mobius(n):
    sign = 1
    p = 2
    while p * p <= n:
        if n % p == 0:
            n //= p
            sign = -sign
            if n % p == 0:
                return 0
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        sign = -sign
    return sign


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


def predicted_exact_parity(t):
    if t == 1:
        return DELTA
    factors = factorization(t)
    squarefree = all(e == 1 for _, e in factors)
    result = [E[i] if squarefree else 0 for i in range(8)]
    if len(factors) == 1:
        p, _ = factors[0]
        a = int(p % 8 in (3, 7))
        b = int(p % 8 in (5, 7))
        for i in range(8):
            result[i] ^= (a * A[i]) ^ (b * B[i])
    return tuple(result)


def exact_order_parity(t, cumulative):
    result = [0] * 8
    for d in range(1, t + 1):
        if t % d:
            continue
        mu = mobius(t // d)
        if mu:
            values = cumulative[d][0]
            for i, value in enumerate(values):
                result[i] = (result[i] + mu * value) % 2
    return tuple(result)


def main():
    cumulative = {}
    row_total = 0
    for t in range(1, 16, 2):
        cumulative[t] = cumulative_norm_rows(t)
        row_total += cumulative[t][1]
    assert row_total == 386, row_total

    for t in range(1, 16, 2):
        got = exact_order_parity(t, cumulative)
        want = predicted_exact_parity(t)
        assert got == want, (t, got, want)
        print(f"t={t:2d}: rows={cumulative[t][1]:3d}, exact parity={got}")

    print("PASS: 386 independently enumerated cumulative norm rows;")
    print("      reduced-form class numbers and Mobius inversion match")
    print("      the eight-sector exact-order parity formula for all odd t<=15.")


if __name__ == "__main__":
    main()
