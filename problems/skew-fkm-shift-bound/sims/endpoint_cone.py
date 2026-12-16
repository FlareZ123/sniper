#!/usr/bin/env python3
"""Exact endpoint-cone coordinates for skew order polynomials.

All polynomial coefficients are Fractions in ascending degree order.
The determinant is the Kreweras determinant for Omega(P;t)=PP_{lambda/mu}(t-1).
This module tests the *homogeneous degree-N* shift-word cone only.
"""
from fractions import Fraction
from itertools import permutations
from math import comb, factorial


def poly_mul(a, b):
    out = [Fraction(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def binom_polynomial(c, k):
    """Polynomial binom(t+c, k), with integer c and k."""
    if k < 0:
        return [Fraction(0)]
    out = [Fraction(1)]
    for r in range(k):
        out = poly_mul(out, [Fraction(c - r), Fraction(1)])
    return [v / factorial(k) for v in out]


def skew_order_polynomial(row_lengths, overlaps):
    """Return N! Omega(P_{lambda/mu}; t), and (lambda, mu)."""
    p = tuple(row_lengths)
    x = tuple(overlaps)
    r = len(p)
    if r == 0 or len(x) != r - 1:
        raise ValueError("need r row lengths and r-1 adjacent overlaps")
    if any(v <= 0 for v in p):
        raise ValueError("row lengths must be positive")
    if any(xi <= 0 or xi > min(p[i], p[i + 1])
           for i, xi in enumerate(x)):
        raise ValueError("invalid adjacent overlap")

    lam = [0] * r
    mu = [0] * r
    lam[-1] = p[-1]
    for i in range(r - 2, -1, -1):
        mu[i] = lam[i + 1] - x[i]
        lam[i] = mu[i] + p[i]

    matrix = [
        [
            binom_polynomial(
                lam[i] - mu[j] - 1,
                lam[i] - mu[j] - i + j,
            )
            for j in range(r)
        ]
        for i in range(r)
    ]

    det = [Fraction(0)]
    for perm in permutations(range(r)):
        inversions = sum(
            perm[i] > perm[j]
            for i in range(r)
            for j in range(i + 1, r)
        )
        term = [Fraction((-1) ** inversions)]
        for i in range(r):
            term = poly_mul(term, matrix[i][perm[i]])
        size = max(len(det), len(term))
        det += [Fraction(0)] * (size - len(det))
        term += [Fraction(0)] * (size - len(term))
        det = [a + b for a, b in zip(det, term)]

    n = sum(p)
    det += [Fraction(0)] * (n + 1 - len(det))
    return [factorial(n) * c for c in det], tuple(lam), tuple(mu)


def endpoint_coordinates(coefficients, cap):
    """Coordinates in the basis t^j (t+cap)^(N-j)."""
    if cap <= 0:
        raise ValueError("cap must be positive")
    c = [Fraction(v) for v in coefficients]
    n = len(c) - 1
    return [
        sum(
            Fraction((-1) ** (j - k) * comb(n - k, j - k),
                     cap ** (n - k)) * c[k]
            for k in range(j + 1)
        )
        for j in range(n + 1)
    ]


def first_real_cone_obstruction(coefficients, cap):
    """Return (index, negative_coordinate), or None if all are nonnegative."""
    for j, value in enumerate(endpoint_coordinates(coefficients, cap)):
        if value < 0:
            return j, value
    return None


def _self_test():
    # A one-row chain of length 3: 3! Omega(t) = t(t+1)(t+2).
    chain, _, _ = skew_order_polynomial((3,), ())
    assert chain == [Fraction(0), Fraction(2), Fraction(3), Fraction(1)]
    assert first_real_cone_obstruction(chain, 2) is None

    # A 2x2 rectangle: 4! Omega(t) = 2 t(t+1)^2(t+2).
    rect, _, _ = skew_order_polynomial((2, 2), (2,))
    expected = [0, 0, 4, 6, 2]
    assert rect == list(map(Fraction, expected))
    assert first_real_cone_obstruction(rect, 2) is None

    # Check the endpoint interpolation identity on a non-endpoint word.
    shifts = (Fraction(1, 3), Fraction(4, 3), Fraction(2))
    cap = Fraction(2)
    for t in (Fraction(0), Fraction(1), Fraction(5, 2)):
        lhs = Fraction(1)
        for s in shifts:
            lhs *= t + s
        rhs = Fraction(0)
        from itertools import product
        for choices in product((False, True), repeat=len(shifts)):
            weight = Fraction(1)
            zeros = 0
            for s, choose_endpoint in zip(shifts, choices):
                if choose_endpoint:
                    weight *= s / cap
                else:
                    weight *= 1 - s / cap
                    zeros += 1
            rhs += weight * (t ** zeros) * ((t + cap) ** (len(shifts) - zeros))
        assert lhs == rhs


if __name__ == "__main__":
    _self_test()
    print("endpoint-cone tests passed")
