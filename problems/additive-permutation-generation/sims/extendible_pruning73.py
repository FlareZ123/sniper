#!/usr/bin/env python3
"""Exact rational certificate for the finite-depth extendible-entropy loss.
Pure Python; every comparison is integral or Fraction arithmetic.
"""
from fractions import Fraction as F
from math import factorial
N, D, STEPS, DEG = 100, 10**7, 25, 41
FACT = factorial(DEG)
DEN = FACT * D**DEG
COEFF = [0] + [(-1)**(j+1)*(FACT//factorial(j))*D**(DEG-j)
               for j in range(1,DEG+1)]

def ceildiv(a,b):
    return -(-a//b)

def upper_one_minus_exp(v):
    assert 0 <= v <= 13*D
    p = COEFF[-1]
    for c in reversed(COEFF[:-1]):
        p = p*v+c
    return min(D,ceildiv(p*D,DEN))

def message_upper(s):
    q = [D]*N
    for _ in range(STEPS):
        z = q[::-1]+q
        Q = [sum(z[i]*z[2*N-1+j-i] for i in range(j,2*N))
             for j in range(N)]
        v = [ceildiv(s.numerator**2*qj,2*N*D*s.denominator**2) for qj in Q]
        a = [upper_one_minus_exp(x) for x in v]
        assert all(0 <= x <= D for x in a)
        assert all(x>=y for x,y in zip(a,a[1:]))
        q = [ceildiv(max(a[j]*a[k-j] for j in range(k+1)),D)
             for k in (max(0,i-2) for i in range(N))]
        assert all(0 <= x <= D for x in q)
        assert all(x>=y for x,y in zip(q,q[1:]))
    return F(q[0],D)

def exp_bounds(x):
    """Taylor's integral remainder gives odd lower, even upper for exp(-x)."""
    term = F(1); total = term
    for j in range(1,81):
        term *= -x/j
        total += term
    hi = total
    lo = hi + term*(-x/81)
    assert 0 <= lo <= hi <= 1
    return lo,hi

def absent_lower(z):
    half_lo,half_hi = exp_bounds(z/2)
    _,whole_hi = exp_bounds(z)
    return max(F(0),(1-half_hi/2)*4/z*(half_lo-whole_hi))

C=F(221,100)
loss=F(0)
for i in range(75):
    a,b=F(199+2*i,100),F(201+2*i,100)
    r=message_upper(b)**2
    root=1-r+r*absent_lower(b*b*r)
    g=a*a/(a*a+2*C)
    loss+=(b-a)*root*g
    loss=F(loss*10**12//1,10**12)
assert loss>F(7,200)
print('pruning loss lower bound:',float(loss))
c=F(199,100);E=F(179,500);S2=F(188,125)
u=(c-1)/(c+1)
log_lower=2*sum(u**(2*j+1)/(2*j+1) for j in range(4))
prior=c*(2+E-2*log_lower)+S2/(2*c)+5*C*S2/(18*c**3)+C*C*S2/(15*c**5)
assert prior-loss<F(243,100)
print('upper correction coefficient <',float(prior-loss),' < 2.43')
