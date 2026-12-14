#!/usr/bin/env python3
"""Independent integer recurrence checks of the structural two-generator theorem."""
from __future__ import annotations

import argparse
import json
from fractions import Fraction
from itertools import combinations
from math import gcd

from check_three_free import signed_counts, valuation


def primes_through(n: int) -> list[int]:
    out = []
    for candidate in range(2, n + 1):
        if all(candidate % p for p in out if p * p <= candidate):
            out.append(candidate)
    return out


def factorial_valuation(n: int, p: int) -> int:
    total = 0
    while n:
        n //= p
        total += n
    return total


def unit_binomial(r: int, b: int) -> Fraction:
    value = Fraction(1)
    for j in range(b):
        value *= Fraction(1 + r * j, r * (j + 1))
    return value


def representative(n: int, q: int, r: int) -> tuple[int, int] | None:
    if n < 0:
        return None
    b = (pow(r, -1, q) * n) % q
    a = (n - r * b) // q
    return (a, b) if a >= 0 else None


def make_exponent(n: int, p: int, alpha: int, ell: int, beta: int) -> int:
    value = 1
    for prime in primes_through(n):
        if prime == p:
            value *= prime ** (alpha - 1)
        elif prime == ell:
            value *= prime ** (beta - 1)
        else:
            power = prime
            while power * prime <= n:
                power *= prime
            value *= power
    return value


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--degree", type=int, default=180)
    parser.add_argument("--generator-bound", type=int, default=31)
    args = parser.parse_args()
    assert args.degree >= 2 and 2 <= args.generator_bound <= args.degree
    powers = []
    for p in primes_through(args.generator_bound):
        q, alpha = p, 1
        while q <= args.generator_bound:
            powers.append((q, p, alpha))
            q *= p
            alpha += 1
    powers.sort()
    cases = checked = zeros = beyond_product = 0
    maximum_exponent_bits = 0
    for (q, p, alpha), (r, ell, beta) in combinations(powers, 2):
        if p == ell:
            continue
        assert q < r and gcd(q, r) == 1
        k = make_exponent(args.degree, p, alpha, ell, beta)
        maximum_exponent_bits = max(maximum_exponent_bits, k.bit_length())
        values = signed_counts(k, args.degree)
        u_values = [unit_binomial(r, b) for b in range(q)]
        for b, ub in enumerate(u_values):
            ubv = valuation(ub.numerator, p) - valuation(ub.denominator, p)
            assert 0 <= ubv < alpha * r
        for n, value in enumerate(values):
            reps = [rep for delta in (0, 1)
                    if (rep := representative(n - delta, q, r)) is not None]
            assert (value == 0) == (not reps), (q, r, n, value, reps)
            if reps:
                a, b = max(reps)
                ub = u_values[b]
                expected = (factorial_valuation(n, p) - alpha * a
                            - factorial_valuation(a, p)
                            + valuation(ub.numerator, p)
                            - valuation(ub.denominator, p))
                assert valuation(value, p) == expected, (q, r, n, value, expected)
            checked += 1
            zeros += value == 0
            beyond_product += n >= q * r
        cases += 1
    print(json.dumps({
        "status": "PASS",
        "coprime_prime_power_pairs": cases,
        "generator_bound": args.generator_bound,
        "recurrence_degree": args.degree,
        "signed_counts_and_valuations_checked": checked,
        "checks_at_or_beyond_generator_product": beyond_product,
        "zero_values_checked": zeros,
        "maximum_exponent_bits": maximum_exponent_bits,
        "scope": "analytic theorem for arbitrary two-generator windows; samples checked independently",
    }, indent=2))


if __name__ == "__main__":
    main()
