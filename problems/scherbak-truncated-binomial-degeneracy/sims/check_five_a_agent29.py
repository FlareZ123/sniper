#!/usr/bin/env python3
"""Exact finite certificate for the b<5a analytic reduction (Agent29).
All arithmetic is rational. The circle grid is a proof via the explicit
Lipschitz extension, not floating-point sampling."""
from fractions import Fraction as F
from math import factorial

# Universal raw-loss floor 3/14 and strengthened b>=5a annulus.
assert F(17,14)**2/4<F(37,100)
assert (1-2*F(37,100))*F(21,25)>F(3,14)
for x in (F(4,5),F(2)):
    assert x-F(37,50)-F(3,28)*x**3>0
assert F(1,5)*(1+F(1,5))/(1-F(1,5))**2==F(3,8)
assert F(4,7)*F(3,8)==F(3,14)
assert F(1,3)*(1+F(2,15)-F(1,3))==F(4,15)
assert F(4,27)*F(6,5)**3<F(4,15)
assert (1-2*F(4,15))*F(21,25)==F(49,125)>F(3,8)
for x in (F(4,5),F(1)):
    assert x-F(8,15)-F(3,16)*x**3>0
assert F(7,15)>F(2,5)

# Refined binomial radius.
assert F(5,16)-F(1,2)+F(1,30)+F(25,352)<0
q=F(5,4)
# Taylor upper bound for exp(5/4): j>=9 ratios <=1/8 after first omitted.
assert sum(q**j/factorial(j) for j in range(9))+F(8,7)*q**9/factorial(9)<F(7,2)
assert 6*7**15<8**15 and F(16,11)+4<6

s=F(4,5)
def coeff(a,H=None):
    p=[F(1)]
    for j in range(1,a):
        p.append(p[-1]*F(a-j,a)*(F(H,H+j) if H is not None else 1))
    return p
p=coeff(10,41)
D=1-(1-s)*sum(x*s**j for j,x in enumerate(p))
assert D<F(1,2)
print("D(10,41;4/5)<1/2, exact margin", F(1,2)-D)

# Complex rational pairs.
def add(x,y):
    return x[0]+y[0],x[1]+y[1]
def mul(x,y):
    return x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0]
def norm2(x):
    return x[0]**2+x[1]**2
def value(p,u):
    v=(F(0),F(0))
    for c in reversed(p):
        v=add(mul(v,u),(c,F(0)))
    return v

N=512
assert F(1,4)-F(56,2*N)>F(3,16)
assert F(6,5)*F(2,15)==F(4,25)<F(3,16)
count=0
for a in range(3,10):
    inf=coeff(a)
    low=coeff(a,4*a+1)
    E=sum((x-y)*s**j for j,(x,y) in enumerate(zip(inf,low)))
    assert E<F(2,15)
    for k in range(N+1):
        # z=(1-v^2+2iv)/(1+v^2), v=k/N, plus opposite quadrant;
        # conjugation covers the two remaining quadrants.
        den=N*N+k*k
        for sign in (-1,1):
            u=(sign*s*F(N*N-k*k,den),sign*s*F(2*k*N,den))
            H=value(inf,u)
            A=norm2(add((F(1),F(0)),mul(u,H)))
            B=norm2(H)
            C=A-F(4,25)*B-F(1,16)
            assert C>0 and C*C>B/25
            count+=1
    print("first-index",a,"exact boundary margin and perturbation PASS")
print("PASS",count,"rational circle points, rigorous Lipschitz extension")
