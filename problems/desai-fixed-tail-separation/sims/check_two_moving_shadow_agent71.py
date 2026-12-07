#!/usr/bin/env python3
"""Exact scalar checks for two-moving-shadow-agent71.md (Python 3 + sympy).

The asymptotic dominance and rational-grid arguments are in the manuscript;
this script checks the exact coefficient identities and cubic boundary.
"""
from fractions import Fraction as F
import sympy as s

r, x, y, v, k, D = s.symbols('r x y v k D')
A = 2*(k-1)+3*r
B = -2+9*r
S1, S2, S3 = x-y*v, x+y*v*v, x-y*v**3
# First-order cancellation d1 = v*d2, d2=D, for Delta odd.
Z2a = -(v+v*v)*D+B*S2-9*r*r*S1*S1
Z3a = (v-v**3)*D-2*B*S3+45*r*r*S1*S2-6*r*S3-27*r**3*S1**3
simpl = ((1-v)*(2-15*r)*S2+(4-24*r)*v*S1
         +r*r*S1*(-9*(1-v)*S1+45*S2-27*r*S1*S1))
assert s.expand(Z3a-simpl+(1-v)*Z2a) == 0
p = A*(x-y*v)/(x+y*v**(k+1))
d2 = y*(-A-p*v**k)
params = {x: 1, y: 1, v: s.Rational(1,8), k: 3}
Z2 = Z2a.subs(D,d2).subs(params)
Z3 = Z3a.subs(D,d2).subs(params)
P = 1806777*r*r-2507553*r+384866
Q = (1593577314*r**5-1398445398*r**4-2554727112*r**3
     +6627762651*r*r-2223867532*r+201424908)
assert s.cancel(Z2+P/262208) == 0
assert s.cancel(Z3-s.Rational(3,2)*r*(9-2/r)**2/p.subs(params)
                +Q/(29367296*r*(3*r+4))) == 0
assert s.gcd(P,Q) == 1
assert s.Poly((-2*r**3+r*r+r-2)*P+Q-1,r,modulus=5).is_zero
U = (976061726450424425372046591468510*r**4
     -685112259255912346658323968052182*r**3
     -1685193550847550933506640097915644*r*r
     +3763454637317691749859252746037021*r
     -701003631378829002343590428450102)
V = -1106645948356490278199599310055*r+1341502310752072596393191858661
assert s.expand(U*P+V*Q) == 419515930779230721851528121263971856
for xx,yy,vv,want in [(2,1,F(1,2),F(351,176)),
                      (1,2,F(1,8),F(13359,21856)),
                      (2,1,F(1,8),F(-875841,699136))]:
    z = Z2a.subs(D,d2).subs({x:xx,y:yy,v:s.Rational(vv.numerator,vv.denominator),k:3,r:s.Rational(1,6)})
    assert z == want, (z,want)
# Mixed ratio 2: raw cubic -> (D) on first/second coefficient equations.
gamma,beta,alphaN,chi,p0,V0,D0=s.symbols('gamma beta alphaN chi p0 V0 D0')
raw=gamma-2*beta+D0+p0*chi-p0*V0
expected=(gamma-beta)-p0*(-beta-alphaN-chi)+p0*p0*alphaN
assert s.expand(raw.subs(D0,-V0).subs(V0,-beta-p0*alphaN)-expected)==0
print('PASS: exact equal-order cubic reduction, both boundary polynomials, gcd and Bezout, 3 finite signs, mixed cubic identity')
