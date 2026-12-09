#!/usr/bin/env python3
"""Exact rational certificate for the all-index order-two connected digraph theorem."""
import sympy as sp
from itertools import product
from math import comb
from fractions import Fraction
s,z,q,c,delta=sp.symbols('s z q c delta')
a=(s-delta)/2; b=(s+delta)/2; p=1-q
A=1-a; B=1-b; Ap=1-p*a; Bp=1-p*b
def L(t):return 1+t+t**2/2+t**3/6
P=sp.Poly(sp.expand(6*(A*Ap*L(c*(Bp-A))+B*Bp*L(c*(Ap-B))-2*p*Ap*Bp)),delta)
assert all(j%2==0 for (j,),coef in P.terms())
E=sp.Poly(sum(coef*s**j*z**(j//2) for (j,),coef in P.terms()),s,z,q,c)
assert E.degree_list()==(5,2,4,3)
D=(10,4,12,6)
coeff={J:Fraction(int(v.p),int(v.q)) for J,v in E.terms()}
positive=zeros=0
min_positive=None
for I in product(*(range(d+1) for d in D)):
    beta=Fraction(0)
    for J,value in coeff.items():
        if all(j<=i for i,j in zip(I,J)):
            for i,j,d in zip(I,J,D):
                value*=Fraction(comb(i,j),comb(d,j))
            beta+=value
    assert beta>=0,(I,beta)
    if beta:
        positive+=1
        min_positive=beta if min_positive is None else min(min_positive,beta)
    else:zeros+=1
assert (positive,zeros,min_positive)==(4859,146,Fraction(1,560))
print(positive,zeros,min_positive)
# Supplementary exact index checks; not used in the proof.
from math import factorial
def B(n,k):return factorial(n)//factorial(n-k)*(n+1)**(n-k) if 0<=k<=n else 0
count=0
for n in range(1,25):
    for m in range(n,35):
        for d in range(n+m+1):
            assert sum(B(n-1,k)*B(m+1,d-k)-B(n,k)*B(m,d-k) for k in range(d+1))>=0
            count+=1
print(count,'coefficient diagnostics')
