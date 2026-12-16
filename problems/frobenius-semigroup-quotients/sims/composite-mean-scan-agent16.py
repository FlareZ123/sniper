#!/usr/bin/env python3
"""Exact finite checks for composite-modulus residue scan estimates."""
from fractions import Fraction
from math import gcd, isqrt
import argparse


def phi(n):
    return sum(gcd(k, n) == 1 for k in range(1, n + 1))


def divisors(n):
    return [d for d in range(1, n + 1) if n % d == 0]


def omega(n):
    count = 0
    q = 2
    while q * q <= n:
        if n % q == 0:
            count += 1
            while n % q == 0:
                n //= q
        q += 1
    return count + int(n > 1)


def squarefree(n):
    q = 2
    while q * q <= n:
        if n % (q * q) == 0:
            return False
        q += 1
    return True


def scan_index(p, r):
    target = (r * r - r - 1) % p
    for i in range(p):
        if (target - i * r) % p <= i:
            return i
    raise AssertionError((p, r))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-modulus", type=int, default=500)
    args = parser.parse_args()
    for p in range(3, args.max_modulus + 1):
        values = [scan_index(p, r) for r in range(p)]
        m = p // 2
        assert max(values[1:-1]) == m, (p, max(values[1:-1]), m)
        assert values[1] == m, (p, values[1], m)

        ds = divisors(p)
        D = sum((Fraction(phi(d), d) for d in ds), Fraction())
        mean = Fraction(sum(values), p)
        assert mean <= 9 or (mean - 9) ** 2 <= 1088 * p * D, (p, mean, D)

        if squarefree(p):
            w = omega(p)
            pairs = {
                (values[r], (r * r - r - 1 - values[r] * r) % p)
                for r in range(p)
            }
            nonzero_pairs = {
                (values[r], (r * r - r - 1 - values[r] * r) % p)
                for r in range(1, p)
            }
            assert len(pairs) * (2**w) >= p, (p, len(pairs), w)
            assert len(nonzero_pairs) * (2**w) >= p - 1, (
                p, len(nonzero_pairs), w
            )
            S = isqrt(p // (2**w))
            if S >= 6:
                t = S - 2
                assert sum(value <= t for value in values) <= p // 2
                assert (4 * mean) ** 2 >= Fraction(p, 2**w)

        # Check the local quadratic-root bound on a growing finite sample.
        root_i = min(16, int(p**0.5))
        root_factor = 4 * (2 ** omega(p))
        for i in range(root_i + 1):
            for j in range(i + 1):
                delta = (i + 1) ** 2 + 4 * (j + 1)
                roots = sum(
                    (r * r - (i + 1) * r - (j + 1)) % p == 0
                    for r in range(p)
                )
                assert roots * roots <= root_factor**2 * gcd(delta, p), (
                    p, i, j, roots, delta
                )

        # Check the divisor-pair counting lemma for t up to sqrt(p).
        for t in range(1, min(16, int(p**0.5)) + 1):
            for d in ds:
                count = sum(
                    ((i + 1) ** 2 + 4 * (j + 1)) % d == 0
                    for i in range(t + 1)
                    for j in range(i + 1)
                )
                assert Fraction(count) <= 16 * (Fraction(t * t, d) + t), (
                    p, t, d, count
                )

    print(
        f"PASS: exact scans, extremum, mean-bound comparison, squarefree branch/mean bounds, sampled "
        f"quadratic-root bounds, and divisor-pair bounds for "
        f"p=3..{args.max_modulus}"
    )


if __name__ == "__main__":
    main()
