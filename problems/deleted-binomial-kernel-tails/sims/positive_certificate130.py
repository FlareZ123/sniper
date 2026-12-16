#!/usr/bin/env python3
"""Independent exact checks for the MO511146 Bernstein certificate.

This program uses integer arithmetic and fractions only. It is finite supporting
evidence; the general identity and positivity are proved in ../results/strict-tail-positivity-agent130.md.
It imports neither the author's checker nor a symbolic-algebra package.
"""

from fractions import Fraction
from math import comb, factorial, prod
import argparse
import json


def direct_beta(L, s, k, ell):
    r = 2 * L - s
    return sum(
        (Fraction((-1) ** j * comb(ell, j) * (k + j) ** 2,
                  (r - j) * comb(s + j, j)) for j in range(ell + 1)),
        Fraction(0),
    )


def simplex_integer(L, s, ell, e):
    """The positive integer W_e; s>=3, 0<=ell<=L-s, 0<=e<=2."""
    h = 2 * L - s - ell - 1
    n = h - e
    d = s - 1 - e
    assert n >= 0 and d >= 0
    result = 0
    fac = [factorial(t) for t in range(2 * L + 1)]
    for v in range(e + 1):
        for i in range(n + 1):
            for j in range(d + 1):
                weight = 1
                if i == 0 and j == 0:
                    weight = 0 if ell % 2 else 2
                if not weight:
                    continue
                A = h + e - i - v
                B = ell + i + j + v
                C = d - j
                assert min(A, B, C) >= 0 and A + B + C + 2 == 2 * L
                result += (comb(e, v) * comb(n, i) * comb(d, j) * weight
                           * fac[A] * fac[B] * fac[C])
    return result


def certificate_beta(L, s, k, ell, W=None):
    assert 3 <= s <= L and 2 <= k <= s and 0 <= ell <= L - s
    if W is None:
        W = [simplex_integer(L, s, ell, e) for e in range(3)]
    coeff = [(k - 1) ** 2, (s - 1) * (2 * k - 3), (s - 1) * (s - 2)]
    return Fraction(s * sum(c * w for c, w in zip(coeff, W)), factorial(2 * L))


def boundary_beta(L, ell):
    r = 2 * L - 2
    return Fraction(2, (r + 1) * (ell + 1)) * (
        1 + Fraction((-1) ** ell * (r + 2), comb(r, ell + 1)))


def source_Y(N, a, b):
    """Literal source formulas, including the separately specified boundary."""
    central = comb(2 * N, N)
    if b <= N:
        B = Fraction(central * 2 ** (2 * N - a - b + 1) * (b - a) ** 2
                     * comb(N, a) * comb(N, b), (N + 1 - a) * (N + 1 - b))
    else:
        assert b == N + 1
        B = Fraction(central * 2 ** (N - a) * comb(N, a) * (N + 1 - a), N + 1)
    return B * prod(2 * N + 2 - i for i in range(N + 2) if i not in (a, b))


def normalized_Y(L, a, b):
    central = comb(2 * L - 2, L - 1)
    total_product = prod(range(L, 2 * L + 1))
    scale = Fraction(central * 2 ** (2 * L - a - 1) * comb(L, a) * total_product,
                     L ** 2 * (2 * L - a))
    value = Fraction((b - a) ** 2 * comb(L, b), 2 ** b * (2 * L - b))
    return scale * value


def run(max_L, source_max_N):
    cases = 0
    lower_bound_cases = 0
    boundary_cases = 0
    boundary_zeros = []
    for L in range(2, max_L + 1):
        for s in range(3, L + 1):
            for ell in range(L - s + 1):
                W = [simplex_integer(L, s, ell, e) for e in range(3)]
                assert all(w >= 0 for w in W)
                for k in range(2, s + 1):
                    a = direct_beta(L, s, k, ell)
                    b = certificate_beta(L, s, k, ell, W)
                    assert a == b and a > 0, (L, s, k, ell, a, b)
                    h = 2 * L - s - ell - 1
                    lower = Fraction(2 * s * (k - 1) ** 2 * factorial(h)
                                     * factorial(ell) * factorial(s - 1), factorial(2 * L))
                    assert a >= lower > 0
                    cases += 1
                    lower_bound_cases += 1
        for ell in range(L - 1):
            a = direct_beta(L, 2, 2, ell)
            b = boundary_beta(L, ell)
            assert a == b and a >= 0, (L, ell, a, b)
            boundary_cases += 1
            if a == 0:
                boundary_zeros.append([L, ell])

    source_cases = 0
    source_tails = 0
    for N in range(1, source_max_N + 1):
        for a in range(N + 1):
            for b in range(a + 1, N + 2):
                assert source_Y(N, a, b) == normalized_Y(N + 1, a, b)
                source_cases += 1
            for k in range(2, N + 2 - a):
                tail = sum(((-1) ** (b - a - k) * source_Y(N, a, b)
                            for b in range(a + k, N + 2)), Fraction(0))
                assert tail > 0
                source_tails += 1
    expected_zeros = [[3, 1]] if max_L >= 3 else []
    assert boundary_zeros == expected_zeros
    return {
        "status": "pass",
        "arithmetic": "Python integers and fractions.Fraction; no floating point",
        "max_L": max_L,
        "s_ge_3_exact_certificate_cases": cases,
        "strict_lower_bound_cases": lower_bound_cases,
        "s_eq_2_exact_formula_cases": boundary_cases,
        "s_eq_2_zero_coefficients": boundary_zeros,
        "literal_source_max_N": source_max_N,
        "literal_source_normalization_cases": source_cases,
        "literal_source_positive_tail_cases": source_tails,
        "scope": "Finite evidence for the general proved identity, not a proof by exhaustive checking.",
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-L", type=int, default=24)
    parser.add_argument("--source-max-N", type=int, default=12)
    args = parser.parse_args()
    if args.max_L < 2 or args.source_max_N < 1:
        parser.error("Require max-L>=2 and source-max-N>=1")
    print(json.dumps(run(args.max_L, args.source_max_N), indent=2))
