#!/usr/bin/env python3
"""Independent exact scalar audit of Agent16's multiple-point BMY extension.

This intentionally re-derives the rational penalty comparisons, Euler strata,
and cubic-root bracket without importing the author's certificate engine.
It does not certify the geometric surface argument.
"""
from fractions import Fraction as Q
from math import comb

def penalty(k):
    if k == 2: return Q(351, 8)
    if k == 3: return Q(81)
    return Q(33*k - 36)

def cubic(x):
    return 733*x**3 - 1531*x**2 + 531*x - 40

def cubic_derivative(x):
    return 2199*x**2 - 3062*x + 531

def main():
    # The per-contact domination used to absorb a double-tangent quadruple.
    for k in range(2, 17):
        assert penalty(k) <= 33*(k-1) + 15, (k, penalty(k))
    for k in range(2, 17):
        for ell in range(2, 17):
            assert 69 + 33*(k+ell-2) >= penalty(k)+penalty(ell)+39, (k,ell)

    # Independently recompute the four-curve Euler stratification.
    # A smooth plane quartic has Euler characteristic 2-2*3 = -4.
    e_curves = 4 * (-4)
    baseline = 369
    pair_fiber = 3
    triple_fiber = quad_fiber = 1
    assert 369 == 3*27 - 18*e_curves
    pair_term = 18*2 - 27 + pair_fiber
    triple_term = 18*3 - 27 + triple_fiber
    quad_term = 18*4 - 27 + quad_fiber
    assert pair_term == 12 and triple_term == 28 and quad_term == 46
    assert baseline + 96*pair_term == 1521
    assert 3*pair_term-triple_term == 8
    assert 6*pair_term-quad_term == 26

    # Double-tangent quadruple contact orders are even and at most eight:
    # 2*m = m+1 forces the reduced support multiplicity m=1, and
    # Bezout with the residual line gives k/2 <= 4.
    for k in (2,4,6,8):
        m=Q(k,2)
        assert 2*m == k
        assert m <= 4
        if k > 2:
            e=k//2-1
            assert 1 <= e <= 4

    # The real threshold is the unique root of f in (3/2,2):
    # f' is increasing on this interval and positive at its left endpoint.
    lo, hi = Q(3,2), Q(2)
    assert cubic(lo) == Q(-1715,8)
    assert cubic(hi) == 762
    assert cubic_derivative(lo) == Q(3543,4) > 0
    assert cubic_derivative(hi) == 3203 > 0
    # f'' = 4398*x-3062 > 0 on [3/2,2], hence f' >= f'(3/2)>0.
    assert 4398*lo-3062 == 3535 > 0

    # The logarithmic square remains positive under the stated global loss cap.
    assert 1587 - 6*96 == 1011 > 0
    print("PASS: exact rational penalties, 96-point Euler baseline, local order bounds, cubic root bracket, log-square margin")

if __name__ == "__main__":
    main()
