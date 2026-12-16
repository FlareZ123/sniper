#!/usr/bin/env python3
"""Exhaustive exact mean-weight scan, odd Dickson moduli through 201.

All unit residues p modulo m and every possible q=p^a modulo m (a>=1)
are considered. This is purely finite arithmetic, not a prime or finite
field search. Fractions compare means exactly.
"""
from fractions import Fraction
from math import gcd


def powers(m, p):
    x = p % m
    while True:
        yield x
        if x == 1:
            return
        x = x * p % m


def orbit_means(m, p, q):
    groups = []
    for eps in (1, -1):
        n = gcd(m, q - eps)
        seen = set()
        for j in range(1, (n + 1) // 2):
            if j in seen:
                continue
            orbit = []
            x = j
            while x not in seen:
                seen.add(x)
                orbit.append(x)
                x = p * x % n
                x = min(x, n - x)
            assert x == j
            d = gcd(n, j)
            assert all(gcd(n, y) == d for y in orbit)
            groups.append((Fraction(sum(orbit), len(orbit) * n),
                           n // d, tuple(orbit), eps))
        assert len(seen) == (n - 1) // 2
    return groups


def scan(limit=201):
    tied = {}
    tested = nonempty = 0
    for m in range(3, limit + 1, 2):
        for p in range(1, m):
            if gcd(p, m) != 1:
                continue
            for q in powers(m, p):
                tested += 1
                groups = orbit_means(m, p, q)
                if not groups:
                    continue
                nonempty += 1
                best = min(g[0] for g in groups)
                mins = [g for g in groups if g[0] == best]
                if len(mins) > 1:
                    tied.setdefault(m, (p, q, mins))
    return tested, nonempty, tied


if __name__ == "__main__":
    tested, nonempty, tied = scan()
    assert set(tied) == {37, 111}, tied
    print("All residue cases:", tested)
    print("Cases containing nontrivial pairs:", nonempty)
    print("Tied minima, one witness per modulus:", tied)
    print("PASS")
