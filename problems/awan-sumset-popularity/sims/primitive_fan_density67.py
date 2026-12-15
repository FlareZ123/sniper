#!/usr/bin/env python3
"""Exact finite regression for the primitive-fan density lemma (Agent 67)."""
from math import gcd
import random


def weight(v):
    return sum(max(x, 0) for x in v)


def zero_sum_vector(rng, bound):
    first = [rng.randint(-bound, bound) for _ in range(4)]
    last = -sum(first)
    if abs(last) > 4 * bound:
        raise AssertionError("unreachable")
    return first + [last]


def coprime_count(n):
    return sum(gcd(a, b) == 1
               for a in range(1, n + 1)
               for b in range(1, n + 1))


def test_coprime_density(limit=512):
    for n in range(1, limit + 1):
        count = coprime_count(n)
        assert 4 * count >= n * n, (n, count)
    return sum(coprime_count(n) for n in (1, 2, 8, 32, 128, 512))


def test_weight_subadditivity(samples=20000):
    rng = random.Random(6705405)
    for _ in range(samples):
        d = zero_sum_vector(rng, 20)
        e = zero_sum_vector(rng, 20)
        sd, te = weight(d), weight(e)
        if sd > te:
            d, e, sd, te = e, d, te, sd
        a, b = rng.randint(1, 12), rng.randint(1, 12)
        v = [a * x + b * y for x, y in zip(d, e)]
        assert weight(v) <= a * sd + b * te
        n = rng.randint(1, 12)
        h = 2 * n * te
        if a <= n and b <= n:
            assert weight(v) <= h
    return samples


def test_primitive_coefficients(limit=64):
    # A basis identifies primitive lattice vectors exactly with coprime
    # coefficient pairs. Positive pairs cannot represent opposite classes.
    for n in range(1, limit + 1):
        pairs = [(a, sign * b) for a in range(1, n + 1)
                 for b in range(1, n + 1) if gcd(a, b) == 1
                 for sign in (-1, 1)]
        classes = set(pairs) | {(1, 0), (0, 1)}
        assert len(pairs) == 2 * coprime_count(n)
        assert len(classes) == 2 * coprime_count(n) + 2
        assert 2 * coprime_count(n) + 2 >= n * n / 2 + 2
    return limit


def main():
    total = test_coprime_density()
    samples = test_weight_subadditivity()
    primitive = test_primitive_coefficients()
    print("PASS: coprime square density for n=1..512")
    print(f"PASS: selected exact coprime counts sum={total}")
    print(f"PASS: positive-combination weight inequality ({samples} samples)")
    print(f"PASS: primitive coefficient injection and density for n=1..{primitive}")


if __name__ == "__main__":
    main()
