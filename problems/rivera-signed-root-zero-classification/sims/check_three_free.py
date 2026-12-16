#!/usr/bin/env python3
"""Independent exact arithmetic checks of the 3-free signed-root theorem.

This program evaluates the original designated-cycle recurrence, not the
Artin--Hasse factorization used in the proof. Only Python's standard library
is required. Finite checks corroborate the analytic all-parameter theorem.
"""

from __future__ import annotations

import argparse
import json
from math import factorial, lcm


def valuation(value: int, prime: int) -> int:
    assert value != 0
    value = abs(value)
    answer = 0
    while value % prime == 0:
        value //= prime
        answer += 1
    return answer


def signed_counts(k: int, degree: int) -> list[int]:
    values = [1]
    lengths = [d for d in range(1, degree + 1) if k % d == 0]
    factorials = [factorial(n) for n in range(degree + 1)]
    for n in range(1, degree + 1):
        total = 0
        for d in lengths:
            if d > n:
                break
            multiplicity = factorials[n - 1] // factorials[n - d]
            total += (-1 if d % 2 == 0 else 1) * multiplicity * values[n - d]
        values.append(total)
    return values


def least_missing_three_free(k: int) -> int:
    r = 2
    while r % 3 == 0 or k % r == 0:
        r += 1
    return r


def validate_case(k: int, degree: int) -> tuple[int, int]:
    assert k >= 1 and k % 3
    r = least_missing_three_free(k)
    d = r + (2 - r) % 3
    b = (d - 2) // 3
    values = signed_counts(k, degree)
    zero_count = 0
    modulus_lcm = 1
    for n, value in enumerate(values):
        if n and n % 3:
            modulus_lcm = lcm(modulus_lcm, n)
        predicted_zero = n >= 2 and n % 3 == 2 and k % modulus_lcm == 0
        assert (value == 0) == predicted_zero, (k, n, r, value)
        assert predicted_zero == (n % 3 == 2 and n < d), (k, n, r)
        if value == 0:
            zero_count += 1
            continue
        a = n // 3
        expected = 0
        if n % 3 == 2:
            assert a >= b
            expected = b + sum(valuation(j, 3) for j in range(a - b + 1, a + 1))
        actual = valuation(value, 3)
        assert actual == expected, (k, n, r, value, actual, expected)
    return len(values), zero_count


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-k", type=int, default=3000)
    parser.add_argument("--degree", type=int, default=150)
    args = parser.parse_args()
    cases = [k for k in range(1, args.max_k + 1) if k % 3]
    # These lcm exponents deliberately create arbitrarily long zero progressions.
    for length in (8, 11, 20, 35, 50, 80, 110):
        k = 1
        for j in range(1, length + 1):
            if j % 3:
                k = lcm(k, j)
        cases.append(k)
    cases = sorted(set(cases))
    checked = zeros = 0
    for k in cases:
        count, z = validate_case(k, args.degree)
        checked += count
        zeros += z
    print(json.dumps({
        "status": "PASS",
        "method": "exact designated-cycle recurrence",
        "exponents": len(cases),
        "degree": args.degree,
        "checked_counts_and_valuations": checked,
        "zero_values_checked": zeros,
        "max_k_bit_length": max(cases).bit_length(),
        "theorem_scope": "all k>=1 with 3 not dividing k; analytic proof required",
    }, indent=2))


if __name__ == "__main__":
    main()
