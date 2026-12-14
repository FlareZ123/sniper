#!/usr/bin/env python3
"""Exact algebraic checks for perimeter-rhombus-rigidity-agent4.md.

Run with Python 3 and SymPy.  These checks certify the displayed identities,
not the analytic implicit-function and compactness arguments in the paper.
No numerical optimizer is used in a PASS decision.
"""
import json
import platform
import sympy as sp


def main():
    c, h, K, B, t = sp.symbols("c h K B t", real=True)
    D = 1 - t**2
    rows = [
        [K, B, -K, B],
        [B*h*(1-2*c), B*c*(2*c-1), K*c-B*h, K*h+B*c],
        [0, B*(1-2*c), 0, B*(1+2*c)],
        [K*c+B*h, K*h-B*c, -B*h*(2*c+1), B*c*(2*c+1)],
    ]
    grad = sp.Matrix(rows)
    jac = sp.Matrix([list(grad[i, :] - grad[0, :]) for i in [1, 2, 3]])
    minor = sp.factor(jac[:, [0, 1, 3]].det())
    expected = (2*B*c**2-2*B+K*h)*(4*B**2*c**2*h+4*B*K*c**2-K**2*h)
    checks = {}

    def check(name, expr):
        value = sp.factor(expr)
        if value != 0:
            raise AssertionError((name, value))
        checks[name] = "PASS"

    check("tie_jacobian_minor", minor-expected)
    sub = {K: 2/D, B: 1/t, h: 2*t**3/D**2}
    # Eliminate c^2 before the substitutions, using c^2=1-h^2.
    c2 = sp.symbols("c2")
    reduced = sp.Poly(expected, c).as_expr().subs(c**4, c2**2).subs(c**2, c2)
    reduced = reduced.subs(c2, 1-h**2).subs(sub)
    positive = 16*(2*t**3/D**2)*(3*t**2-1)**2*(2*t**4-t**2+1)/(t*D**8)
    check("positive_minor_factorization", reduced-positive)

    small = sp.factor(jac[:2, [0, 1]].det())
    S = 2*B*c*h+K*c+K
    check("three_tie_minor", small-B*(2*c-1)*S)
    C = (1-2*c)*S
    X = 2*B*h-K
    aprime = -2*c*h*X/C
    bprime = -(4*B**2*c**2*h-2*B**2*c*h+B*K*c+B*K-K**2*h)/(B*(2*c-1)*S)
    vel = sp.Matrix([aprime, bprime, 0, -1])
    # Tangent formulas simplify on the circle.  Reduce the numerator by its
    # polynomial equation; this is an identity proof on c^2+h^2=1.
    def circle_reduce(expr):
        num = sp.together(expr).as_numer_denom()[0]
        return sp.rem(sp.Poly(num, h), sp.Poly(h*h+c*c-1, h)).as_expr()
    check("first_tie_tangent", circle_reduce((jac*vel)[0]))
    check("second_tie_tangent", circle_reduce((jac*vel)[1]))
    check("fourth_cost_gap", circle_reduce((jac*vel)[2]-expected/(B*C)))
    check("a_prime_lower_bound_identity", C-2*c*X-(1+2*c)*(K*(1-c)-2*B*c*h))

    hh = 2*t**3/D**2
    check("strict_support_factorization",
          t**4-(1-hh**2)*D**2-(3*t**2-1)*(2*t**4-t**2+1)/D**2)
    check("strict_angle_factorization",
          D**2/(1+t**2)**2-(1-hh**2)
          -4*t**2*(3*t**2-1)*(2*t**4-t**2+1)/(D**4*(1+t**2)**2))

    ell = 2/D+2*hh/t
    check("symmetric_cost", ell-2*(1+t**2)/D**2)
    check("hessian_sum", ell+2*hh/t**3-2*(3+t**2)/D**2)
    R = D**3/(2*t**2*(3+t**2))
    check("apex_sum_height_derivative", R-(D/t**2)/(ell+2*hh/t**3))
    check("apex_sum_separation_derivative", -2*hh*R-(-4*t/D)/(ell+2*hh/t**3))

    print(json.dumps({
        "python": platform.python_version(),
        "sympy": sp.__version__,
        "checks": checks,
        "check_count": len(checks),
        "scope": "Exact symbolic identities; analytic geometry and IFT are in the manuscript.",
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
