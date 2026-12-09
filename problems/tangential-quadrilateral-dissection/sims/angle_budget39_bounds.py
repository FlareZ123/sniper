#!/usr/bin/env python3
"""Exact rational angle table for the 120-bin pentagon crossing certificate."""
from fractions import Fraction as Q
from math import factorial
import sys
M=120
D=10**9

def arctan_bounds(x, n=30):
    p=sum(((-1)**j*x**(2*j+1)/ (2*j+1) for j in range(n)),Q(0))
    q=p+(-1)**n*x**(2*n+1)/(2*n+1)
    return min(p,q),max(p,q)

a,b=arctan_bounds(Q(1,5)); c,d=arctan_bounds(Q(1,239))
plo=16*a-4*d; phi=16*b-4*c
PL=Q(314159265358979323846,10**20)
PH=Q(314159265358979323847,10**20)
assert PL < plo < phi < PH

def trig_bounds(x, odd, n=18):
    # The alternating Taylor tail is decreasing from j >= 1 at
    # 0 <= x <= pi/2. Two adjacent partial sums enclose sin or cos.
    assert 0<=x<=PL/2
    p=sum(((-1)**j*x**(2*j+odd)/factorial(2*j+odd) for j in range(n)),Q(0))
    q=p+(-1)**n*x**(2*n+odd)/factorial(2*n+odd)
    return min(p,q),max(p,q)

def floor(x):return x.numerator//x.denominator
def ceil(x):return -floor(-x)

def sin_upper(k,den):
    # Only use arguments strictly below pi/2 except exact endpoints.
    if 2*k==den:return Q(1)
    return trig_bounds(PH*k/den,1)[1]

def cos_lower(k,den):
    if 2*k==den:return Q(0)
    return trig_bounds(PH*k/den,0)[0]

# Only the first 60 entries are used: e=(beta+gamma) <= 59.
SU=[ceil(D*sin_upper(k,M)) for k in range(M//2)]
CL=[floor(D*cos_lower(k,M)) for k in range(M//2)]
TU=[]
for k in range(M):
    c=cos_lower(k,2*M);s=sin_upper(k,2*M)
    assert c>0
    TU.append(ceil(D*s/c))
assert all(x>=0 for x in SU+CL+TU)
assert all(a<=b for a,b in zip(SU,SU[1:]))
assert all(a>=b for a,b in zip(CL,CL[1:]))
assert all(a<=b for a,b in zip(TU,TU[1:]))
print(M,D)
for v in [SU,CL,TU]:print(*v)
