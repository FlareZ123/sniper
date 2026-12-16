#!/usr/bin/env python3
"""Exact algebra checks for Agent 4's quadrilateral four-minimum theorem.

Run: python sims/quadrilateral_four_agent4.py
Requires SymPy. Uses rational functions and exact radicals, never floating point.
The eight checks pin the decisive new algebra; the support geometry, sign
hypotheses, cyclic incidence theorem, and global classification remain analytic
arguments in im-results/quadrilateral-five-bound-agent4.md and
im-results/perimeter-opposite-edge-lemma-agent4.md. This is not a full formal
verification or an exhaustive numerical search.
"""

import sympy as sp


def zero(name, expression):
    residual = sp.factor(expression)
    if residual != 0:
        raise AssertionError(f"{name}: nonzero residual {residual}")
    print(f"PASS {name}")


def main():
    u, w, s = sp.symbols("u w s", positive=True)
    v = (1 - u*w)/(u + w)
    a0, b0 = s*u*w, s*u*v
    c = s*w**2*(1 + u**2)/(1 + w**2)
    d = s*v**2*(1 + u**2)/(1 + v**2)

    zero("stationary contact gap",
         a0 - c - s*w*(u - w)*(1 - u*w)/(1 + w**2))
    zero("sharp substituted height ratio",
         1 - b0*(a0 - c)/(a0*d) - 2*w/(u + w))

    a, b, cc, dd = sp.symbols("a b c d", positive=True)
    ratio = 1 - b*(a - cc)/(a*dd)
    zero("height ratio derivative in first side",
         sp.diff(ratio, a) + b*cc/(a**2*dd))
    zero("height ratio derivative in second side",
         sp.diff(ratio, b) + (a - cc)/(a*dd))

    t = sp.symbols("t", positive=True)
    zero("one-denominator threshold factorization",
         t*(3 - t) - (1 + t)*(2 - t)**2
         - (t - 1)*(4 + t - t**2))

    p, q, k = sp.symbols("p q k", positive=True)
    half_perimeter = p**2 + q**2 + 2*k*p*q
    first = half_perimeter*p/(p + k*q)
    second = half_perimeter*q/(q + k*p)
    zero("wedge equality containment",
         p**2/first + q**2/second - 1)
    zero("wedge equality perimeter",
         (2*half_perimeter - first - second)**2
         - (first - second)**2 - 4*k**2*first*second)

    point_x = sp.Matrix([sp.Rational(-8, 15), 0])
    point_y = sp.Matrix([sp.Rational(23, 15), 0])
    apex = sp.Matrix([sp.Rational(1, 2), sp.Rational(31, 16)])
    perimeter = (point_y - point_x).norm() + (apex - point_x).norm() \
        + (apex - point_y).norm()
    zero("rational square competitor perimeter", perimeter - sp.Rational(155, 24))
    print("8/8 exact algebra checks passed; geometric proof remains analytic.")


if __name__ == "__main__":
    main()
