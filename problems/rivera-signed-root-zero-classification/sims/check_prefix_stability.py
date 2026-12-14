#!/usr/bin/env python3
"""Check genuine finite exponents beyond the start of their third generator."""
from __future__ import annotations

import json
from itertools import combinations

from check_three_free import signed_counts, valuation
from check_two_generators import (factorial_valuation, primes_through,
                                         representative, unit_binomial)


def global_exponent(q: int, p: int, alpha: int, r: int, ell: int, beta: int) -> int:
    k = 1
    for prime in primes_through(q * r - 1):
        if prime == p:
            k *= prime ** (alpha - 1)
        elif prime == ell:
            k *= prime ** (beta - 1)
        else:
            power = 1
            while power * prime < q * r:
                power *= prime
            k *= power
    return k


def main() -> None:
    powers = []
    for p in primes_through(13):
        q, alpha = p, 1
        while q <= 13:
            powers.append((q, p, alpha))
            q *= p
            alpha += 1
    powers.sort()
    cases = checked = post_third = zeros = nonunit_leaders = 0
    for (q, p, alpha), (r, ell, beta) in combinations(powers, 2):
        if p == ell:
            continue
        k = global_exponent(q, p, alpha, r, ell, beta)
        degree = max(200, 3 * q * r)
        third = next(d for d in range(q * r, degree + 1)
                     if k % d != 0 and d % q != 0 and d % r != 0)
        u_values = [unit_binomial(r, b) for b in range(q)]
        bound = 0
        for residue in range(q):
            leaders = []
            for delta in (0, 1):
                b = (pow(r, -1, q) * (residue - delta)) % q
                leaders.append((r * b + delta, b))
            d, b = min(leaders)
            ub = u_values[b]
            t = valuation(ub.numerator, p) - valuation(ub.denominator, p)
            nonunit_leaders += t > 0
            bound = max(bound, 1 + d + q * (t // alpha))
        assert bound <= q * r
        for n, value in enumerate(signed_counts(k, degree)):
            reps = [rep for delta in (0, 1)
                    if (rep := representative(n - delta, q, r)) is not None]
            assert (value == 0) == (not reps), (q, r, n, value)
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
            post_third += n >= third
        cases += 1
    print(json.dumps({
        "status": "PASS",
        "global_exponents_checked": cases,
        "signed_counts_and_valuations_checked": checked,
        "checks_after_third_forbidden_generator": post_third,
        "nonunit_residue_leaders": nonunit_leaders,
        "zero_values_checked": zeros,
        "scope": "all-degree analytic theorem; genuine finite exponent samples beyond prefix",
    }, indent=2))


if __name__ == "__main__":
    main()
