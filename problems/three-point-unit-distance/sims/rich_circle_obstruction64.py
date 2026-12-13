#!/usr/bin/env python3
"""Exact regression checks for Agent 64's rich-circle obstruction family."""
from fractions import Fraction
from sympy import Poly, Symbol, factor, Rational

def point(i, t):
    u = i * t
    den = 1 + u * u
    return (Rational(4, 5) * (1 - u * u) / den,
            Rational(8, 5) * u / den)

def verify_symbolic_identity():
    t, i, j = Symbol("t"), Symbol("i"), Symbol("j")
    yi, zi = point(i, t)
    yj, zj = point(j, t)
    lhs = factor((yi - yj)**2 + (zi - zj)**2)
    rhs = factor(Rational(64, 25) * ((i-j)*t)**2 /
                 ((1+(i*t)**2)*(1+(j*t)**2)))
    assert factor(lhs-rhs) == 0

def verify_rational_instances():
    for k in range(2, 15):
        t = Fraction(1, 100*k+1)
        pts = [point(i, Rational(t.numerator, t.denominator))
               for i in range(1, k+1)]
        for yi, zi in pts:
            assert Rational(9,25) + yi**2 + zi**2 == 1
        for i in range(k):
            for j in range(i+1, k):
                yi, zi = pts[i]
                yj, zj = pts[j]
                assert factor((yi-yj)**2 + (zi-zj)**2) < 1

def verify_eisenstein_samples():
    x = Symbol("x")
    k = 2
    M = 100*k+1
    for D in (3,5,7,11,13):
        assert Poly(M**D*x**D-2, x, domain="QQ").is_irreducible

if __name__ == "__main__":
    verify_symbolic_identity()
    verify_rational_instances()
    verify_eisenstein_samples()
    print("symbolic chord identity: PASS")
    print("rational instances k=2..14: PASS")
    print("Eisenstein samples D=3,5,7,11,13: PASS")
