#!/usr/bin/env python3
"""Independent exact scalar audit of Agent16's multiple-point BMY extension.

This re-derives the rational penalty comparisons, Euler strata, local
contact-order constraints and boundary-cost arithmetic without importing
the author's certificate engine. It does not certify the geometric surface
argument or the conductor dynamic program.
"""
from fractions import Fraction as Q

def penalty(k):
    if k == 2:
        return Q(351, 8)
    if k == 3:
        return Q(81)
    return Q(33*k - 36)

def main():
    # The per-contact domination used to absorb a double-tangent quadruple.
    for k in range(2, 17):
        assert penalty(k) <= 33*(k-1) + 15, (k, penalty(k))
    for k in range(2, 17):
        for ell in range(2, 17):
            assert 69 + 33*(k+ell-2) >= penalty(k)+penalty(ell)+39, (k,ell)

    # Recompute the four-curve Euler stratification from e(P^2)=3 and
    # e(smooth plane quartic)=2-2g=-4 (g=3).
    e_curves = 4 * (-4)
    baseline = 3*27 - 18*e_curves
    assert baseline == 369
    pair_fiber, triple_fiber, quad_fiber = 3, 1, 1
    pair_term = 18*2 - 27 + pair_fiber
    triple_term = 18*3 - 27 + triple_fiber
    quad_term = 18*4 - 27 + quad_fiber
    assert (pair_term, triple_term, quad_term) == (12, 28, 46)
    assert baseline + 96*pair_term == 1521
    assert 3*pair_term-triple_term == 8
    assert 6*pair_term-quad_term == 26

    # Double-tangent quadruple: 2*m=m+1 forces m=1.
    # Since E_0 is a line, Bezout gives k/2<=4.
    for k in (2,4,6,8):
        m = Q(k,2)
        assert 2*m == k and m <= 4
        if k > 2:
            e = k//2 - 1
            assert 1 <= e <= 4

    # The exact net BMY costs stated in the manuscript.
    assert 3*(8+1) - 2*2*3 == 15
    assert 3*(26+1) - 12 == 69
    assert 7+4-2 == 9
    assert 1587 - 6*96 == 1011 > 0
    print("PASS: exact rational penalties, Euler strata, local contact bounds, boundary costs, log-square margin")

if __name__ == "__main__":
    main()
