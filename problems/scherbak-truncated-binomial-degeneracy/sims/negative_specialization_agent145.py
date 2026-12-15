#!/usr/bin/env python3
"""Exact diagnostics for the negative-specialization theorem and one gap exception.

The proof is analytic/algebraic, not inferred from the finite checks below.
The (a,b,c)=(2,10,12) shifted-resultant check is a complete exact certificate.
"""
from itertools import combinations
from math import gcd, factorial
from fractions import Fraction
import sympy as sp

d, u, z = sp.symbols('d u z')
D=[sp.Integer(1)]; Q=[sp.Integer(0)]
for m in range(1,13):
    Q.append(sp.expand(m*(D[-1]-u*Q[-1])))
    D.append(sp.expand(D[-1]*(d-m)))

def differences(a,b,c):
    return (sp.expand(Q[b]-sp.div(D[b],D[a],d)[0]*Q[a]),
            sp.expand(Q[c]-sp.div(D[c],D[b],d)[0]*Q[b]))

def dotR(m):
    return sum((sp.harmonic(m+1)-1-sp.harmonic(j))*u**(m-j)
               for j in range(m+1))/(m+1)

count=0
for a,b,c in combinations(range(9),3):
    A,B=differences(a,b,c)
    H=gcd(gcd(a+1,b+1),c+1)
    U=sp.Poly(sum(u**j for j in range(H)),u,domain=sp.QQ)
    a0=sp.Poly(A.subs(d,-1),u,domain=sp.QQ)
    b0=sp.Poly(B.subs(d,-1),u,domain=sp.QQ)
    assert sp.gcd(a0,b0).monic()==U**2,(a,b,c)
    # The harmonic derivative is checked against the literal quotient derivative.
    for m in (a,b,c):
        R=1+(1-u)*Q[m]/D[m]
        assert sp.Poly(sp.diff(R,d).subs(d,-1)-dotR(m),u).is_zero
    J=(c-b)*(dotR(b)-dotR(a))-(b-a)*(dotR(c)-dotR(b))
    assert sp.gcd(U,sp.Poly(J,u,domain=sp.QQ)).degree()==0
    assert sp.resultant(a0.exquo(U**2),b0.exquo(U**2))!=0
    count+=1
print('PASS exact negative gcd and derivative checks',count)

# Exact full resultants: both unity-cluster and no-unity-cluster examples.
for a,b,c in [(0,2,4),(1,3,5),(1,3,7),(2,5,8),(2,4,6),(3,7,11)]:
    A,B=differences(a,b,c)
    R=sp.Poly(sp.resultant(A,B,u),d)
    H=gcd(gcd(a+1,b+1),c+1)
    factor=sp.Poly((d+1)**(2*(H-1)),d)
    assert R.exquo(factor).eval(-1)!=0,(a,b,c)
    print('PASS exact resultant order',a,b,c,2*(H-1))

# Missing (8,2) modular witness at first index 2: independent full resultant.
A,B=differences(2,10,12)
R=sp.Poly(sp.resultant(A,B,u),d).primitive()[1]
# Variable sign can change the overall resultant sign; normalize its leading sign.
if R.LC()<0:R=-R
fac=sp.Poly(d**3*(d-1)*(d-2)*sp.prod((d-j)**9 for j in range(3,11)),d)
H=R.exquo(fac)
C=sp.Poly(H.as_expr().subs(d,z+12),z).all_coeffs()
assert H.degree()==22 and len(C)==23 and all(c>0 for c in C)
assert min(C)==557385080207415763
assert C[-1]==1491756698818131773683138560000000000000
print('PASS gap (8,2), a=2: all real d>12; degree 22, 23 positive shifted coefficients')

# Uniform scalar margins used in the quantitative strict convexity estimate.
assert Fraction(1,3)*Fraction(1,2)*Fraction(1,16)*Fraction(1,2)*Fraction(1,4)==Fraction(1,768)
assert Fraction(1,768)*Fraction(1,2)*Fraction(1,2)==Fraction(1,3072)
print('PASS quantitative convexity constants')
