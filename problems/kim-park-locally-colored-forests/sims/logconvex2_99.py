#!/usr/bin/env python3
"""Exact scalar bounds and finite log-convexity signs for signed rooted forests/trees."""
from fractions import Fraction as Q
from math import factorial
from growth99 import counts

def exp_lo(x, k=12):
    assert x>=0
    return sum((x**j/Q(factorial(j)) for j in range(k+1)),Q(0))

def exp_hi(x,k=12):
    assert 0<=x<k+2
    return exp_lo(x,k)+x**(k+1)/Q(factorial(k+1))/(1-x/Q(k+2))

R=Q(3,10)
a=(Q(1),Q(1),Q(2),Q(5),Q(13),Q(995,2))
b=(Q(0),Q(1),Q(1),Q(3),Q(7),Q(935,4))
def poly(c,x): return sum(t*x**j for j,t in enumerate(c))
def deriv(c,x): return sum(j*t*x**(j-1) for j,t in enumerate(c) if j)
def Dhi(x):
    return x*poly(a,x*x)/2+sum(b[j]*(sum(x**(j*k)/k for k in range(2,5))+x**(5*j)/(5*(1-x**j))) for j in range(1,6))
def Dlo(x):
    return x*poly(a[:5],x*x)/2+sum(poly(b[:5],x**k)/k for k in range(2,5))
def Dphi(x):
    return poly(a,x*x)/2+x*x*deriv(a,x*x)+sum(j*b[j]*x**(2*j-1)/(1-x**j) for j in range(1,6))

assert exp_hi(Q(603,1600))<Q(3,2)
assert poly(a,Q(1,5))==Q(3,2)
assert poly(b,Q(1,5))==Q(7,20)
assert Q(6,5)*R*R/Q(1,5)<1
assert exp_hi(1+2*Dhi(Q(1,4)))<4
assert exp_lo(1+2*Dlo(Q(13,50)))>Q(50,13)
assert 2*R*Dphi(R)<Q(3,4)
assert R*exp_hi(2*Dhi(R))<Q(12,25)
assert exp_hi(Dhi(R)+Q(1,2))<3
assert (Q(36,25)+R*poly(a,R*R))/2<3
assert exp_hi(Q(1))<3
assert Q(36,25)<Q(3,2)
assert Q(1,2)*(1-(Q(18,25)**2)/6)>Q(1,3)
assert Q(5,6)>Q(12,16)**2
assert exp_hi(Q(5))<160
assert Q(13,50)*(1+Q(4,32))<R
assert Q(5,6)**2>Q(1,2)
# Relative determinant error 54*(13/15)^(n-1), moment gap 1/(2*2560^2*n^5).
N=348
assert 54*2*2560**2*N**5*Q(13,15)**(N-1)<1
assert (1+Q(1,N))**5*Q(13,15)<1
print('all rational branch, majorant, contour and determinant-cutoff bounds PASS; N=',N)
f,t=counts(N,2)
assert tuple(f[:5])==(1,1,2,5,13)
assert tuple(t[:5])==(0,1,1,3,7)
assert all(f[n-1]*f[n+1]>f[n]**2 for n in range(1,N))
bad={n:t[n-1]*t[n+1]-t[n]**2 for n in range(2,N) if t[n-1]*t[n+1]<=t[n]**2}
assert bad=={3:-2,5:-21,7:-21}
print('forest strict finite comparisons',N-1,'PASS; tree finite comparisons',N-2,'exact exceptions',bad)
