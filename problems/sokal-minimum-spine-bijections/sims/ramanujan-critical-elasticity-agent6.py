#!/usr/bin/env python3
"""Exact polynomial certificate for critical Lambert spectral elasticity."""
from sympy import Poly, expand, symbols

u, r, t = symbols('u r t')
S = r + u*u
A = (1 + 2*u)*S - 4*u*u
# delta = v*d/dv, where u=1-v*cot(v), r=v*v.
dU = S-u
dS = 2*(1+u)*S-4*u*u
dA = A.diff(u)*dU + A.diff(r)*2*r  # derivative after S=r+u^2
# Direct form follows by using u,S as independent coordinates.
assert expand(dA - (2*S*S+(2-4*u+4*u*u)*S+4*u*u-8*u**3)) == 0
N = expand(2*A*dS-S*dA)
assert expand(N-2*(-S**3+2*S*S*u*u+8*S*S*u+S*S-12*S*u**3-14*S*u*u+16*u**4)) == 0
E24 = 24+24*u+12*u*u+4*u**3+u**4
B360 = 360+60*r+7*r*r
P = expand((E24*B360-8640)*N-8640*A*S*S)
D = (u+3)*(1+t)
R = u*(9*(1+t)+3*u*t)
for name, poly, degree, count, minimum in [('N',N,3,32,2),('8640P',P,5,81,126)]:
    p = Poly(poly,r)
    assert p.degree() == degree
    z = Poly(expand(sum(c*R**a[0]*D**(degree-a[0]) for a,c in p.terms())),u,t)
    assert len(z.terms()) == count
    assert all(c.is_Integer and c>0 for c in z.coeffs())
    assert min(z.coeffs()) == minimum
    # A positive term independent of t proves strictness throughout t>=0,u>0.
    assert any(a[1] == 0 and c > 0 for a,c in z.terms())
    print(name, 'degree', (z.degree(u),z.degree(t)), 'nonzero coefficients', count, 'minimum', minimum)
