#!/usr/bin/env python3
"""Exact low-coefficient certificate and recurrence checks for gcd(k,35)=1."""
from __future__ import annotations

import argparse
import json
from fractions import Fraction
from itertools import product
from math import gcd

from check_three_free import signed_counts, valuation


def saturated_h(k: int, p: int, degree: int) -> list[Fraction]:
    lengths = []
    for d in range(1, degree + 1):
        unit = d
        while unit % p == 0:
            unit //= p
        if k % unit == 0:
            lengths.append(d)
    h = [Fraction(1)]
    for n in range(1, degree + 1):
        h.append(-sum((h[n - d] for d in lengths if d <= n), Fraction(0)) / n)
    return h


def rational_valuation(value: Fraction, p: int) -> int:
    assert value
    return valuation(value.numerator, p) - valuation(value.denominator, p)


def threshold(k: int) -> int:
    if k % 4:
        return 0
    if k % 72:
        return 1
    return 2


def certify_low_table() -> int:
    cases = 0
    for a, b, e11, e13 in product((1, 2, 3), (1, 2), (0, 1), (0, 1)):
        k = 2**a * 3**b * 11**e11 * 13**e13
        h = saturated_h(k, 5, 14)
        u, v, w, e = (int(k % x != 0) for x in (4, 8, 9, 13))
        assert h[0] == 1 and h[1] == -1
        assert h[2] == h[3] == 0
        assert h[4] == Fraction(u, 4)
        assert h[7] == Fraction(1, 7)
        assert h[8] == Fraction(v, 8) + Fraction(u, 32) - Fraction(1, 7)
        if not u:
            assert h[9] == Fraction(w, 9) - Fraction(v, 8)
        if k % 72 == 0:
            assert h[14] == Fraction(4, 49) - Fraction(e, 13)
        bs = (0, 0, 1, 1, threshold(k))
        for r, br in enumerate(bs):
            assert all(h[5 * j + r] == 0 for j in range(br))
            assert rational_valuation(h[5 * br + r], 5) == 0
        cases += 1
    return cases


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-k", type=int, default=6000)
    parser.add_argument("--degree", type=int, default=150)
    args = parser.parse_args()
    table_cases = certify_low_table()
    cases = [k for k in range(1, args.max_k + 1) if gcd(k, 35) == 1]
    cases += [2**a * 3**b * 11**2 * 13**2 * 17 * 19 * 23 * 29
              for a, b in product((1, 2, 3, 5, 9), (1, 2, 4, 7))]
    cases = sorted(set(cases))
    checked = checked_valuations = zeros = 0
    for k in cases:
        values = signed_counts(k, args.degree)
        for n, value in enumerate(values):
            predicted = n in (2, 3, 4, 9) and k % (n * (n - 1)) == 0
            assert (value == 0) == predicted, (k, n, value)
            checked += 1
            zeros += int(value == 0)
            if k % 6 == 0:
                a, r = divmod(n, 5)
                br = (0, 0, 1, 1, threshold(k))[r]
                assert (a < br) == (value == 0)
                if value:
                    expected = br + sum(valuation(j, 5) for j in range(a - br + 1, a + 1))
                    assert valuation(value, 5) == expected, (k, n, value, expected)
                    checked_valuations += 1
    print(json.dumps({
        "status": "PASS",
        "low_divisor_signatures_exhausted": table_cases,
        "maximum_low_certificate_degree": 14,
        "recurrence_exponents": len(cases),
        "recurrence_degree": args.degree,
        "signed_counts_checked": checked,
        "five_adic_valuations_checked": checked_valuations,
        "zero_values_checked": zeros,
        "scope": "all k>=1 coprime to35; all n; analytic first-unit lemma",
    }, indent=2))


if __name__ == "__main__":
    main()
