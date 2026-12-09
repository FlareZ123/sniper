#!/usr/bin/env python3
"""Exact diagnostics for the blue-triple residual identity. Not a proof premise."""
from fractions import Fraction
from math import gcd
from itertools import combinations
import argparse
import random


def witness(x, z, y):
    assert 1 <= x < z < y
    g = gcd(x, y)
    h = gcd(g, z)
    u, v = x // g, y // g
    L = x * v
    r = (x + y - z) // h
    assert h * r == x + y - z
    n = L - r
    assert n >= (u - 1) * (v - 1)
    a = 0 if u == 1 else n * pow(v, -1, u) % u
    b, rem = divmod(n - a * v, u)
    c = g // h
    assert rem == 0 and min(a, b, c) >= 0
    residual = Fraction(1) - Fraction(a, x) - Fraction(b, y) - Fraction(c, z)
    expected = Fraction(g * (z - x) * (y - z), h * x * y * z)
    assert residual == expected and residual > 0
    assert a + b + c < y
    assert residual <= Fraction((y - x)**3, 4 * x**3)
    return a, b, c, residual


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--limit', type=int, default=75)
    ap.add_argument('--random', type=int, default=10000)
    args = ap.parse_args()
    n = 0
    for x, z, y in combinations(range(1, args.limit + 1), 3):
        witness(x, z, y)
        n += 1
    rng = random.Random(3403209)
    for _ in range(args.random):
        x = rng.randrange(1, 10**12)
        z = x + rng.randrange(1, 10**6)
        y = z + rng.randrange(1, 10**6)
        witness(x, z, y)
    print(f'PASS {n} exhaustive triples, {args.random} seeded large triples')


if __name__ == '__main__':
    main()
