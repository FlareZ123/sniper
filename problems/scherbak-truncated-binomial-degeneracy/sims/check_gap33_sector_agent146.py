#!/usr/bin/env python3
"""Exact elimination, root-location and rational estimate certificates for gap (3,3)."""
from fractions import Fraction as F
import sympy as sp

b,q,t,U,V=sp.symbols('b q t U V')
A=b*(b-1)*(b+2)*(b+3)
B=2*b*(b+3)*(q*b+2)
C=3*q*q*b*b+3*q*q*b+2*q*q-3*q*b*b+13*q*b+6*q+2*b*b-6*b+4
D=2*(q-1)*(q+2)*(q*b+q-b+1)
E=(q-2)*(q-1)*(q+1)*(q+2)
K=A*t**4+B*t**3+C*t*t+D*t+E
a=b-3
Bs=[sp.Integer(1)]
for j in range(1,7): Bs.append(sp.cancel(Bs[-1]*(b+q-a-j)/(a+j)))
Pab=Bs[0]*t*t+Bs[1]*t+Bs[2]; Pbc=Bs[3]*t*t+Bs[4]*t+Bs[5]
scalar=-3*q*(b+q)*(q+1)*(q+2)/(b*b*(b-2)**2*(b-1)**2*(b+1)*(b+2)*(b+3))
assert sp.cancel(Pab*(Bs[6]-Bs[3]*t**3)-Pbc*(Bs[3]-t**3)-scalar*K)==0

# Normalize t=q*w/b and divide by b, after multiplying by b^4.
# q=b-4+V, b=200+U. Each polynomial below must have positive constant
# and all nonzero coefficients positive, giving strict positivity on U,V>=0.
p=[sp.Poly(sp.cancel(c/b).subs(q,b-4+V).subs(b,200+U),U,V) for c in [A*q**4,B*q**3*b,C*q*q*b*b,D*q*b**3,E*b**4]]

def cert(p,expected=None):
    cs=p.coeffs()
    assert p.coeff_monomial(1)>0 and min(cs)>0
    ans=(len(cs),int(min(cs)))
    if expected is not None:assert ans==expected,(ans,expected)
    return ans

s=p.copy()
for expected in [((25,4),(30,2)),((90,4),(90,12)),((306,96),(323,96)),((1188,4608),(1188,13824))]:
    cert(s[0]-s[-1],expected[0]);cert(s[0]+s[-1],expected[1]);
    s=[s[0]*s[j]-s[-1]*s[-1-j] for j in range(len(s)-1)]
print('PASS: four exact Schur stages, |w|<1')
# 81 p(z-1/3): strict Hurwitz stability means Re w < -1/3.
a,b,c,d,e=p
shift=[81*a,81*b-108*a,54*a-81*b+81*c,-12*a+27*b-54*c+81*d,a-3*b+9*c-27*d+81*e]
assert [cert(x)[1] for x in shift]==[81,54,135,42,49]
a,b,c,d,e=shift
cert(b*c-a*d,(99,3888)); cert(b*c*d-a*d*d-b*b*e,(208,20412))
print('PASS: shifted quartic Routh-Hurwitz, Re w < -1/3')

s=F(1,10); c=F(51,50)
ma=c*s*(F(5,8)+3*s)
mb=2*c*s*(F(5,8)+4*s)
mc=c*c*s*(F(6,5)+11*s*F(3,4)+40*s*s*F(5,8)+48*s**3)
assert 2*(ma+mb+mc)+16*c*s*s==F(15668373,12500000)<F(4,3)
assert F(8,3)>F(64,25) and F(9,8)**3<F(36,25)
print('PASS: exact boundary-variation estimate and elimination identity')
