#!/usr/bin/env python3
"""Exact bounded checks of Agent130's finite-difference divisibility theorem.

Uses Python's standard library only. Coefficients are in ascending order.
Finite output corroborates formulas and implementations; it does not replace
the all-degree analytic proof. No floating-point arithmetic is used.
"""

from fractions import Fraction
from itertools import product
from math import ceil, comb, factorial, prod
import json


def trim(p):
    p = tuple(p)
    while len(p) > 1 and p[-1] == 0:
        p = p[:-1]
    return p


def evaluate(p, x):
    value = 0
    for coefficient in reversed(p):
        value = value * x + coefficient
    return value


def remainder(q, p):
    r = list(map(Fraction, q))
    while len(r) >= len(p) and any(r):
        coefficient = r[-1] / p[-1]
        shift = len(r) - len(p)
        for i, value in enumerate(p):
            r[shift + i] -= coefficient * value
        while len(r) > 1 and r[-1] == 0:
            r.pop()
    return trim(r)


def divides_integer(x, y):
    return y == 0 if x == 0 else y % x == 0


def forward_difference(values):
    values = list(values)
    while len(values) > 1:
        values = [b - a for a, b in zip(values, values[1:])]
    return values[0]


def reciprocal_coefficients(p, length):
    reverse = tuple(reversed(p))
    coefficients = [Fraction(1, reverse[0])]
    for k in range(1, length):
        value = sum(
            reverse[i] * coefficients[k - i]
            for i in range(1, min(k, len(reverse) - 1) + 1)
        )
        coefficients.append(-value / reverse[0])
    return coefficients


def quotient_series_coefficients(p, q, length):
    reciprocal = reciprocal_coefficients(p, length)
    reverse_q = tuple(reversed(q))
    return [
        sum(
            reverse_q[i] * reciprocal[k - i]
            for i in range(min(k, len(reverse_q) - 1) + 1)
        )
        for k in range(length)
    ]


def polynomial_corpus(max_degree, radius):
    for degree in range(max_degree + 1):
        for prefix in product(range(-radius, radius + 1), repeat=degree):
            for leading in range(-radius, radius + 1):
                if leading:
                    yield prefix + (leading,)


def main():
    counts = {
        "polynomial_pairs": 0,
        "proper_degree_pairs": 0,
        "coefficient_balanced_pairs": 0,
        "exact_bound_checked": 0,
        "series_coefficients_checked": 0,
        "scalar_denominator_checks": 0,
        "divisibility_hypothesis_passes": 0,
        "nontrivial_positive_degree_divisibility_passes": 0,
        "wider_certificate_pairs": 0,
        "e_less_than_d_rejections": 0,
        "exponential_range_pairs": 0,
        "higher_difference_checks": 0,
        "central_binomial_checks": 0,
    }
    # 124 divisors and 624 numerators; both signs retained.
    divisors = list(polynomial_corpus(2, 2))
    numerators = list(polynomial_corpus(3, 2))
    examples = []
    for p in divisors:
        d = len(p) - 1
        A = sum(map(abs, p))
        a = abs(p[-1])
        C = max(Fraction(1), Fraction(A - a, a))
        for q in numerators:
            counts["polynomial_pairs"] += 1
            e = len(q) - 1
            B = sum(map(abs, q))
            N = (d + 1) * A + (e + 1) * B
            if d == 0:
                continue
            if e < d:
                n = A + B + 1
                assert n <= N
                assert abs(evaluate(p, n)) > abs(evaluate(q, n)) > 0
                assert not divides_integer(evaluate(p, n), evaluate(q, n))
                counts["e_less_than_d_rejections"] += 1
                continue
            counts["proper_degree_pairs"] += 1
            m = e - d + 1
            n0 = N - e
            assert n0 > C
            coefficients = quotient_series_coefficients(p, q, m + 3)
            for k, coefficient in enumerate(coefficients):
                assert abs(coefficient) <= Fraction(B, a) * C**k
                counts["series_coefficients_checked"] += 1
            first_bound = Fraction(B * factorial(m), a) * C**m / prod(
                n0 + k - C for k in range(m + 1)
            )
            if first_bound < 1:
                counts["wider_certificate_pairs"] += 1
            for start in range(n0, n0 + d):
                values = [
                    Fraction(evaluate(q, n), evaluate(p, n))
                    for n in range(start, start + m + 1)
                ]
                actual = forward_difference(values)
                bound = Fraction(B * factorial(m), a) * C**m / prod(
                    start + k - C for k in range(m + 1)
                )
                assert abs(actual) <= bound
                counts["exact_bound_checked"] += 1
            if A <= a * (B + 1):
                counts["coefficient_balanced_pairs"] += 1
                assert C <= B
                for k in range(m + 1):
                    assert n0 + k - C > B * (k + 1)
                    counts["scalar_denominator_checks"] += 1
                assert first_bound < Fraction(1, a * (m + 1)) < 1
            if B >= 2 and A <= a * (2**B + 1):
                counts["exponential_range_pairs"] += 1
                D = ceil(C)
                total = N - d + 1 - D
                order = total // 2
                u = total - order
                start = N - d - order + 1
                assert order >= m and start > C
                denominator = u * comb(total, order)
                assert denominator == total * comb(total - 1, order)
                assert denominator >= 2 ** (total - 1)
                scalar_bound = Fraction(B, a) * C**m / denominator
                assert scalar_bound < 1
                counts["central_binomial_checks"] += 1
                # Deterministic bounded sample of actual higher differences;
                # all other pairs still receive the exact scalar proof check.
                if (
                    counts["higher_difference_checks"] < 64
                    and counts["proper_degree_pairs"] % 97 == 0
                    and order <= 40
                ):
                    values = [
                        Fraction(evaluate(q, n), evaluate(p, n))
                        for n in range(start, start + order + 1)
                    ]
                    assert abs(forward_difference(values)) <= scalar_bound
                    counts["higher_difference_checks"] += 1
            if first_bound >= 1:
                continue
            # Test the original literal interval, including zero divisors.
            if all(
                divides_integer(evaluate(p, n), evaluate(q, n))
                for n in range(N + 1)
            ):
                counts["divisibility_hypothesis_passes"] += 1
                assert remainder(q, p) == (0,)
                counts["nontrivial_positive_degree_divisibility_passes"] += 1
                if len(examples) < 6 and d == 2 and len(q) >= 3:
                    examples.append({"P": p, "Q": q, "N": N})

    # Long-degree, sparse inputs test the all-degree mechanism independently
    # of the low-degree exhaustive corpus. These need not satisfy divisibility.
    long_cases = 0
    for degree in (8, 17, 40):
        for p in ((1, 1), (2, -3, 4), (0, 0, 1), (1, 0, 0, -2, 3)):
            q = (1,) + (0,) * (degree - 1) + (-1,)
            d, e = len(p) - 1, degree
            A, B, a = sum(map(abs, p)), 2, abs(p[-1])
            C = max(Fraction(1), Fraction(A - a, a))
            m = e - d + 1
            n0 = (d + 1) * A + (e + 1) * B - e
            values = [
                Fraction(evaluate(q, n), evaluate(p, n))
                for n in range(n0, n0 + m + 1)
            ]
            bound = Fraction(B * factorial(m), a) * C**m / prod(
                n0 + k - C for k in range(m + 1)
            )
            assert abs(forward_difference(values)) <= bound
            if A <= a * (B + 1):
                assert bound < 1
            long_cases += 1

    # Boundary scalar checks at the larger exponential coefficient range.
    # They verify the exact integer inequalities independently of polynomials.
    exponential_boundary_cases = 0
    for B in range(2, 9):
        for a in (1, 2, 5):
            for d in (1, 2, 3):
                for e in (d, d + 1, d + 5, 4 * d + 10):
                    for A in (a, a * (B + 1), a * (2**B + 1)):
                        C = max(Fraction(1), Fraction(A - a, a))
                        N = (d + 1) * A + (e + 1) * B
                        m = e - d + 1
                        S = N - d + 1 - ceil(C)
                        K = S // 2
                        u = S - K
                        assert C <= 2**B and S >= 2 * m
                        assert N - d - K + 1 > C
                        assert u * comb(S, K) >= 2 ** (S - 1)
                        assert Fraction(B, a) * C**m < u * comb(S, K)
                        exponential_boundary_cases += 1

    print(json.dumps({
        "status": "PASS",
        "arithmetic": "Python integers and fractions.Fraction only",
        "scope": "bounded exact implementation checks, not a proof of the infinite theorem",
        "divisor_count": len(divisors),
        "numerator_count": len(numerators),
        "counts": counts,
        "long_degree_sparse_cases": long_cases,
        "exponential_boundary_scalar_cases": exponential_boundary_cases,
        "sample_divisibility_pairs": examples,
    }, indent=2))


if __name__ == "__main__":
    main()
