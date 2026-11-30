#!/usr/bin/env python3
"""Exact finite corroboration for composite-modulus residue scan results."""
from fractions import Fraction
from math import gcd
import argparse


def phi(n):
    return sum(gcd(k, n) == 1 for k in range(1, n + 1))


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
        D = sum(
            (Fraction(phi(d), d) for d in range(1, p + 1) if p % d == 0),
            Fraction(),
        )
        mean = Fraction(sum(values), p)
        assert mean <= 9 or (mean - 9) ** 2 <= 1088 * p * D, (p, mean, D)
    print(
        f"PASS: exact residue scans, extremum, and mean-bound inequality "
        f"for p=3..{args.max_modulus}"
    )


if __name__ == "__main__":
    main()
