#!/usr/bin/env python3
"""Exact endpoint transform and the no-extra-linear-separator theorem.

A legal degree-N shift word with cap C transforms to a product of affine
factors (C-s)+s*w. The endpoint words (shifts 0 and C only) are the
coordinate rays C**N*w**j. Consequently the real cone is exactly the
nonnegative coefficient orthant in these transformed coordinates.
"""
from itertools import product
from math import comb, factorial
from fractions import Fraction


def multiply_affine(coeffs, a, b):
    out = [0] * (len(coeffs) + 1)
    for i, value in enumerate(coeffs):
        out[i] += a * value
        out[i + 1] += b * value
    return out


def word_transform(shifts, cap):
    coeffs = [1]
    for shift in shifts:
        if not 0 <= shift <= cap:
            raise ValueError("shift outside cap")
        coeffs = multiply_affine(coeffs, cap - shift, shift)
    return coeffs


def transformed_coefficients(q, cap):
    """Coefficients of (1-w)^N Q(C*w/(1-w)), Q(x)=sum q_k*x^k."""
    degree = len(q) - 1
    return [
        sum((-1) ** (j-k) * comb(degree-k, j-k) * cap**k * q[k]
            for k in range(j + 1))
        for j in range(degree + 1)
    ]


def endpoint_word(cap, degree, j):
    assert 0 <= j <= degree
    return [0] * (degree-j) + [cap] * j


def polynomial_coefficients(shifts):
    coeffs = [1]
    for shift in shifts:
        coeffs = multiply_affine(coeffs, shift, 1)
    return coeffs


def test_small_exhaustive():
    cases = 0
    for cap in range(1, 5):
        for degree in range(1, 6):
            for shifts in product(range(cap + 1), repeat=degree):
                q = polynomial_coefficients([cap - s for s in shifts])
                actual = word_transform(shifts, cap)
                assert transformed_coefficients(q, cap) == actual
                assert all(x >= 0 for x in actual)
                cases += 1
            for j in range(degree + 1):
                actual = word_transform(endpoint_word(cap, degree, j), cap)
                expected = [0] * (degree + 1)
                expected[j] = cap**degree
                assert actual == expected
    print(f"PASS: {cases} exhaustive legal words; endpoint rays for all tested (C,N,j).")


def test_dense_d9_m145():
    # Independent exact replay using the frozen determinant and endpoint lift.
    from endpoint_coeff_phase81 import primitive_polynomial, endpoint
    d, m, c = 9, 145, 2
    cap, degree = m + c, 4 * m
    primitive, scale = primitive_polynomial(d, m)
    lifted = endpoint(d, m, c, primitive)
    scale *= Fraction(factorial(degree), factorial(m) ** 4)
    reserve = [scale * value / cap**degree for value in lifted]
    assert lifted[-1] == 0
    assert all(value >= 0 for value in lifted)
    assert all(value >= degree * (cap - 1) for value in reserve[:-1])
    print("PASS: d=9,m=145,C=147 exact endpoint lift is nonnegative.")
    print(f"PASS: all {degree} non-top reserves exceed N(C-1)={degree*(cap-1)}.")
    print("This confirms a real-cone certificate and the stated reserve threshold;")
    print("it is not, by itself, a decomposition into integer shift words.")


if __name__ == "__main__":
    test_small_exhaustive()
    test_dense_d9_m145()
