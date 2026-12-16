#!/usr/bin/env python3
"""Exact scalar certificate for the order-one beta/shadow boundary.
Requires Python 3 and sympy; no floating-point arithmetic.
The analytic scaling limit and exact coefficient extraction are proved in
sparse-support-shadow-agent71.md, Sections 3--6.
"""
import sympy as s
from fractions import Fraction as F

p, xi, z, u = s.symbols('p xi z u')
T = s.symbols('T')
exponent = T*s.Rational(2,9)*(1-3*p)+T*T*s.Rational(4,27)
assert s.expand(exponent.subs(T,s.Rational(3,4))) == s.Rational(1,4)-p/2
assert s.expand(exponent.subs(T,-s.Rational(3,2))) == p
R = s.exp(p*(3*p-2)*xi/4)*(s.exp((s.Rational(1,4)-p/2)*xi)+z*s.exp(p*xi))/(s.exp(xi/4)+z)
assert s.simplify(s.diff(R,p).subs(p,0)-xi*(-s.exp(xi/4)+z/2)/(s.exp(xi/4)+z))==0
f = R.subs(p,1)
g = -2*(1+z)/(2-z)*s.diff(R,p).subs(p,0)/xi
F_lim = (1+z)/(2-z)*(2*s.exp(xi/4)-z)/(1+z*s.exp(5*xi/4))
assert s.simplify(g/f-F_lim)==0
assert s.simplify((1-s.Rational(3,2)*z/(1+z))*F_lim-(2*s.exp(xi/4)-z)/(2*(1+z*s.exp(5*xi/4))))==0

d = u/4-s.Rational(3,2)
xi_sub = u*z/(1+d*z)
residual = (1+d*z)*(1+z*s.exp(5*xi_sub/4))-s.exp(xi_sub/4)+z/2
jet = s.series(residual,z,0,4).removeO().expand()
P = u*u+36*u-48
Q = u*u-336*u+216
assert jet.coeff(z,0)==jet.coeff(z,1)==0
assert s.expand(32*jet.coeff(z,2)-P)==0
assert s.expand(384*jet.coeff(z,3)+u*Q)==0
assert s.expand(P-Q-372*u+264)==0
assert P.subs(u,s.Rational(22,31)) == F(-21092,961)
assert s.gcd(P,u*Q)==1
print('PASS: beta index derivative, formal scaling quotients, order-one quadratic/cubic coefficients, exact incompatible quadratics')
