#!/usr/bin/env python3
"""Exact symbolic certificates for Agent146's new modulus comparison.
The finite Sturm tests are regression evidence only; the complex-analytic
first-contact argument in the manuscript is the universal proof."""
import sympy as s
from fractions import Fraction

b,q,t,m,k,y=s.symbols("b q t m k y")
lhs=m**2*((k+q)**2+q**2*y**2)-q**2*((m-1+k)**2+(m-1)**2*y**2)
rhs=((m-q)*k+q)*((m+q)*k+q*(2*m-1))+q**2*(2*m-1)*y**2
assert s.expand(lhs-rhs)==0

def elimination(L,M):
    # Normalize B_{b-L}=1; all subsequent binomials are obtained by ratios.
    coeff=[s.Integer(1)]
    for i in range(-L+1,M+1):
        coeff.append(s.cancel(coeff[-1]*(q-i)/(b+i)))
    P=sum(coeff[i]*t**(L-1-i) for i in range(L))
    Q=sum(coeff[L+i]*t**(M-1-i) for i in range(M))
    return s.cancel(P*(coeff[L+M]-coeff[L]*t**M)-Q*(coeff[L]-t**L))

K22=b*(b+2)*t**2+(2*b*q-b+q+1)*t+q**2-1
factor22=-2*(b+q)*q*(q+1)/(b**2*(b-1)**2*(b+1)*(b+2))
assert s.cancel(elimination(2,2)-factor22*K22)==0
assert s.expand(s.discriminant(K22,t)-(b+q+1)*(-4*b*q+5*b+q+1))==0
assert s.expand(q**2*b*(b+2)-b**2*(q**2-1)-(b**2+2*b*q**2))==0

a0=3*b*(b-1)*(b+2)
a1=6*b*b*q+12*b
a2=4*b*q*q+6*b*q-4*b+2*q*q+6*q+4
a3=2*(q-1)*(q+1)*(q+2)
K32=a0*t**3+a1*t**2+a2*t+a3
factor32=-(b+q)*q*(q+1)*(q+2)/(b**2*(b-2)**2*(b-1)**2*(b+1)*(b+2))
assert s.cancel(elimination(3,2)-factor32*K32)==0
A,B,C,D=a0*q**3,a1*q**2*b,a2*q*b*b,a3*b**3
U,V=s.symbols("U V")
certificate=s.Poly(s.cancel((A*A-A*C+B*D-D*D)/b**2).subs({b:U+4,q:V+3}),U,V)
rows=[
    [5,80,517,1712,3043,2744,971],
    [80,1268,8140,26864,47776,43292,15428],
    [471,7392,47067,154344,273165,246360,86817],
    [1184,18356,115492,374120,652936,577508,195764],
    [1076,16472,102364,327440,563500,488984,159044],
]
claimed=sum(U**(4-i)*sum(c*V**(6-j) for j,c in enumerate(row)) for i,row in enumerate(rows))
assert certificate.as_expr()==s.expand(claimed)
assert all(c>0 for c in certificate.coeffs())
print("PASS: symbolic contact identity; gap (2,2) and (3,2) elimination; all",len(certificate.coeffs()),"positive shifted cubic coefficients")

# Independent finite exact boundary tests, including the unproved q>m side.
# Re f(exp(i theta))=1+2 sum c_j T_j(cos theta).
X=s.symbols("X")
tests=0
for M in range(2,19):
    for Q in range(1,2*M+1):
        cs=[Fraction(1)]
        for j in range(1,M):
            cs.append(cs[-1]*Fraction(Q*(M-j),M*(Q+j)))
        F=s.Poly(1+2*sum(s.Rational(c.numerator,c.denominator)*s.chebyshevt(j,X)
                        for j,c in enumerate(cs) if j),X)
        assert F.eval(-1)>0 and F.eval(1)>0,(M,Q)
        assert F.count_roots(-1,1)==0,(M,Q)
        tests+=1
print("PASS:",tests,"exact Sturm boundary tests (including exploratory q>m; finite only)")
