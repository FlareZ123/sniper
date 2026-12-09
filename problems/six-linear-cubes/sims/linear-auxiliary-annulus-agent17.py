#!/usr/bin/env python3
"""Exact polynomial checks for the 3-adic annulus obstruction.
The valuation and analytic parts are proved in the accompanying manuscript.
"""
import sympy as S
from math import comb
z,q,U,X,b,r,L,alpha,D,l,P,B0,B1,A0=S.symbols('z q U X b r L alpha D l P B0 B1 A0')
F=X**3+b**-6-(X+1)**3/(b**6*r**6)
prod=-X*(X+1)/(b**4*r**2)
assert S.cancel(b**2*r**4*F/(3*prod)-1-((1-b**6*r**6)*X**3-(r**6-1))/(3*X*(X+1)))==0
f=z**3-q*z-1
cs={n:S.expand(S.rem(z**n,f,z)).coeff(z,2) for n in range(1,12)}
assert [S.Poly(cs[n],q,modulus=3).as_expr() for n in range(1,12)]==[0,1,0,q,1,q**2,-q,q**3+1,0,q**4,q**3+1]
for e,expected in [(3,[]),(4,[(9,1)]),(5,[(9,3)])]:
    pairs=[(a,2*e+2-a) for a in range(1,2*e+2) if a>2*e+2-a and S.Poly(cs[a],q,modulus=3).is_zero and S.Poly(cs[2*e+2-a],q,modulus=3).is_zero]
    assert pairs==expected
assert all(not S.Poly(cs[e+1],q,modulus=3).is_zero for e in [3,4,5])
assert [cs[n] for n in range(6,10)]==[q**2,2*q,q**3+1,3*q**2]
assert comb(14,1)%3==2
assert comb(14,2)%3==1
assert S.rem(z*(z*z-q),f,z)==1
for n in range(1,5):
    S.Poly(S.rem((z*z-q)**n,f,z),z,q,domain=S.ZZ)
approx=L-L**2+alpha*L**3
err=S.Poly(approx+approx**2-alpha*approx**3-L,L,alpha)
for (i,j),coeff in err.terms():
    assert i>=3 and (i-3)-j>=0,(i,j,coeff)
R=A0*D**2+P*l*(B0+D*B1)*D-P**2*l*l*(B0+D*B1)
assert S.expand(S.rem(R,D**2,D)-(-P**2*l*l*B0+D*(P*l*B0-P**2*l*l*B1)))==0
for eps in [1,-1]:
    den=(U*U-1)**4
    assert S.cancel((U-eps)**4*(U+eps)/den-1/(U+eps)**3)==0
    w=S.symbols('w')
    assert S.expand((w-2*eps)**8).coeff(w,1)%3!=0
print('PASS: scaled curve; mod-3 monomial table and slopes; degree-four mod-9 coefficients; endpoint expansion and pole mismatch')
