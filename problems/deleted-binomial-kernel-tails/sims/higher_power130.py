#!/usr/bin/env python3
"""Exact certificates for the higher-power binomial-tail companion.

All calculations use integers and fractions.Fraction.  This finite checker
supplements the all-parameter proof; it does not prove an unbounded theorem
by enumerating a bounded range.
"""

import argparse
from fractions import Fraction as Q
from functools import lru_cache
import hashlib
import json
from math import comb, factorial
from pathlib import Path

if not __debug__:
    raise RuntimeError("Run without -O: assertions are part of this checker.")


def direct_coefficient(L, s, k, p, ell):
    r = 2 * L - s
    return sum(
        (Q((-1)**j * comb(ell, j) * (k + j)**p,
           (r - j) * comb(s + j, j)) for j in range(ell + 1)), Q(0))


@lru_cache(None)
def paired_certificate(h, e, d, ell):
    """Manifestly nonnegative simplex expansion, checked against beta moments."""
    assert h >= e >= 0 and d >= 0 and ell >= 0
    integer = 0
    for v in range(e + 1):
        for i in range(h - e + 1):
            for j in range(d + 1):
                weight = (0 if ell % 2 else 2) if i == j == 0 else 1
                A, B, C = h + e - v - i, ell + v + i + j, d - j
                assert min(A, B, C) >= 0
                assert A + B + C + 2 == h + e + d + ell + 2
                integer += (comb(e, v) * comb(h - e, i) * comb(d, j)
                            * weight * factorial(A) * factorial(B) * factorial(C))
    result = Q(integer, factorial(h + e + d + ell + 2))
    beta = sum(
        (Q((-1)**i * comb(ell, i) * factorial(i + e) * factorial(d),
           factorial(i + e + d + 1) * (h + ell - i + 1))
         for i in range(ell + 1)), Q(0))
    assert result == beta and result >= 0
    if ell % 2 == 0 or h > e or d > 0:
        assert result > 0
    else:
        assert result == 0
    return result


@lru_cache(None)
def interior_coefficients(s, k, p):
    assert s >= p + 1 and k >= p
    row = [1]
    for u in range(p):
        new = [0] * (u + 2)
        for e, c in enumerate(row):
            new[e] += (k - 1 - e) * c
            new[e + 1] += (s - 1 - e) * c
        assert all(c >= 0 for c in new)
        row = new
    assert row[0] == (k - 1)**p > 0
    # Compare the positive mixed-basis expansion with the direct diagonal
    # action of T on ordinary monomials, an independent polynomial identity.
    monomial = [0] * s
    for e, c in enumerate(row):
        for v in range(s - e):
            monomial[e + v] += c * (-1)**v * comb(s - 1 - e, v)
    expected = [(-1)**v * comb(s - 1, v) * (k - 1 - v)**p
                for v in range(s)]
    assert monomial == expected
    return tuple(row)


@lru_cache(None)
def boundary_remainder(p):
    assert p >= 2
    n = p - 1
    row = [0] * (n + 1)
    row[n] = 1
    endpoints = []
    for u in range(p):
        endpoints.append(row[0])
        new = [0] * (n + 1)
        for d, c in enumerate(row):
            new[d] += (n - d) * c
            if d:
                new[d - 1] += d * c
        assert all(c >= 0 for c in new)
        row = new
    assert endpoints[:n] == [0] * n
    assert endpoints[n] == factorial(n)
    assert row[0] >= n * factorial(n)
    # The sharper value is optional evidence for the lower bound used in proof.
    assert row[0] == factorial(n) * comb(p, 2)
    for j in range(12):
        moment = sum((Q(c * factorial(j) * factorial(d),
                        factorial(j + d + 1)) for d, c in enumerate(row)), Q(0))
        assert Q((p + j)**p, comb(p + j, j)) == factorial(p) + p * moment
    row[0] -= factorial(n)
    assert all(c >= 0 for c in row)
    if p == 2:
        assert all(c == 0 for c in row)
    return tuple(row)


def run(max_L, max_p):
    interior = boundary = 0
    zeros = []
    for p in range(2, min(max_p, max_L) + 1):
        for L in range(p, max_L + 1):
            for s in range(p, L + 1):
                r = 2 * L - s
                for k in range(p, s + 1):
                    for ell in range(L - s + 1):
                        h = r - ell - 1
                        actual = direct_coefficient(L, s, k, p, ell)
                        if s > p:
                            c = interior_coefficients(s, k, p)
                            assert h >= p
                            certified = s * sum(
                                (ce * paired_certificate(h, e, s - 1 - e, ell)
                                 for e, ce in enumerate(c)), Q(0))
                            assert certified > 0
                            interior += 1
                        else:
                            assert k == p
                            g = boundary_remainder(p)
                            base = Q(factorial(p), (r + 1) * (ell + 1)) * (
                                1 + Q((-1)**ell * (r + 2), comb(r, ell + 1)))
                            assert base >= 0
                            certified = base + p * sum(
                                (gd * paired_certificate(h, 0, d, ell)
                                 for d, gd in enumerate(g)), Q(0))
                            boundary += 1
                        assert actual == certified and actual >= 0
                        if actual == 0:
                            zeros.append([p, L, s, k, ell])
    expected_zeros = [[2, 3, 2, 2, 1]] if max_L >= 3 else []
    assert zeros == expected_zeros
    # A sharp obstruction to removing k>=p with no replacement condition.
    assert Q(2**3 * comb(3, 2), 6 - 2) == 6
    assert Q(3**3 * comb(3, 3), 6 - 3) == 9
    assert 6 - 9 < 0
    return {
        "status": "PASS",
        "scope": "Finite exact checks for the all-parameter companion proof",
        "arithmetic": "Arbitrary-precision integers and fractions.Fraction",
        "max_L": max_L,
        "max_p": min(max_p, max_L),
        "interior_Bernstein_coefficient_certificates": interior,
        "boundary_Bernstein_coefficient_certificates": boundary,
        "distinct_paired_integral_certificates": paired_certificate.cache_info().currsize,
        "distinct_operator_polynomial_identities": interior_coefficients.cache_info().currsize,
        "boundary_operator_identities": boundary_remainder.cache_info().currsize,
        "zero_coefficients_p_L_s_k_ell": zeros,
        "unrestricted_k_obstruction": {"p": 3, "L": 3, "a": 0, "k": 2,
                                       "polynomial": "6*q^2-9*q^3"},
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-L", type=int, default=18)
    parser.add_argument("--max-p", type=int, default=10)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    if args.max_L < 2 or args.max_p < 2:
        parser.error("Require max-L>=2 and max-p>=2.")
    result = run(args.max_L, args.max_p)
    text = json.dumps(result, indent=2, sort_keys=True) + "\n"
    if args.output:
        args.output.write_text(text)
    print(text, end="")


if __name__ == "__main__":
    main()
