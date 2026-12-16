#!/usr/bin/env python3
"""Exact rational constants for Director's Class 1 block inverse."""
from fractions import Fraction as F
from math import prod
Q,L=F(2,5),F(1,3)
C=[F(1)]
for j in range(1,5):
    C.append(C[-1]*Q**j/(1-Q**j))
U=C[4]/(1-Q**5/(1-Q**5))
S=sum(C[1:4])+U
assert S<F(803,1000)
assert C[1]*S<F(536,1000)
def a(j):
    return C[j]/((2-Q**j)*prod(1+Q**k for k in range(1,j+1)))
def b(j):
    return C[j]/((1+(1-Q**j)*L)*prod(1+L**(k+1) for k in range(1,j+1)))
H1=sum(max(a(j),a(1)*b(j-1)) for j in range(2,5))+C[1]*U
assert H1<F(177,1000) and a(1)<F(298,1000)
assert F(1,2)+Q/(1+Q)+Q**2/(1+Q**2)<1
assert 1/(2*(1-Q**4))==F(625,1218)<F(514,1000)
bound=F(514,1000)*(1+F(298,1000)+(1+C[1])*F(177,1000)/(1-F(536,1000)))
assert bound==F(28824863,29000000)<1
q,m=F(39,100),16
x=m+1-q
assert q.numerator>m+3
assert 1+(1-q*q)*x-q*q*(1-q)**2*x*x==F(-530883407361,10**12)<0
print("PASS: grouped inverse, first-step, affine contraction and rational witness")
