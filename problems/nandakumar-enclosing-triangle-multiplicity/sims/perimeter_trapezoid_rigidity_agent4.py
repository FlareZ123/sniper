#!/usr/bin/env python3
"""Exact scalar identities in the trapezoid four-minimum rigidity proof.

This checks algebra only. The support geometry, strict inequalities, and
minimum classification are proved in the accompanying manuscript.
"""
import sympy as sp

q, Z = sp.symbols("q Z", positive=True)
H = 2*q**3/(1-q**2)**2
K = 2*(1+q**2)/(1-q**2)**2
J = (1+q**2)/(q**sp.Rational(3, 2)*(1-q**2))

def zero(name, expression):
    assert sp.factor(expression) == 0, name
    print("PASS", name)

zero("scalar stationary cost", K-(2/(1-q**2)+2*H/q))
zero("H strict derivative numerator",
     sp.diff(H, q)-2*q**2*(3+q**2)/(1-q**2)**3)
zero("J logarithmic derivative",
     sp.diff(J, q)/J-(3*q**2-1)*(q**2+3)/(2*q*(1-q**4)))

# J(q)^4 is rational in q^2. Substitute T(z)^2=(1-Z)^2/(1+Z).
J_fourth = lambda x: (1+x)**4/(x**3*(1-x)**4)
T_squared = (1-Z)**2/(1+Z)
P = Z**5-5*Z**4+10*Z**3-Z**2-17*Z+16
ratio = (3*Z-1)**2*P/(Z*(Z-3)**4*(Z-1)**2*(Z+1))
zero("strict separation rational identity",
     J_fourth(T_squared)/J_fourth(Z)-1-ratio)
zero("T lies above the scalar minimum",
     T_squared-sp.Rational(1, 3)-(3*Z-1)*(Z-2)/(3*(Z+1)))
zero("angle feasibility factor",
     q**2*(1+q**2)-(1-q**2)**2-(3*q**2-1))
assert sp.Rational(16)-sp.Rational(17, 3)-sp.Rational(1, 9)-sp.Rational(5, 81) == sp.Rational(823, 81)
print("PASS positive polynomial lower bound 823/81")
print("PASS all seven exact algebraic obligations")
