#!/usr/bin/env python3
"""Exact first Bessel crossing ratio certificate; only fractions and integers."""
from fractions import Fraction as F
from math import factorial

def point_j0(x, n=14):
    q=x*x/4
    s=sum(((-1)**k*q**k/F(factorial(k)**2) for k in range(n+1)),F(0))
    next_term=q**(n+1)/factorial(n+1)**2
    assert n%2==0 and q<(n+2)**2
    return (s-next_term,s)

lo=F(2404825557,10**9)
hi=F(2404825558,10**9)
assert 0<point_j0(lo)[0] and point_j0(hi)[1]<0
# J1 is positive on (0,hi]: alternating series first term x/2
# times (1-x²/8+...), with x²/8<1 and decreasing subsequent terms.
assert hi**2<8
ql,qh=lo**2/4,hi**2/4
N=14
def add(x,y): return (x[0]+y[0],x[1]+y[1])
def mul(x,y):
    v=[a*b for a in x for b in y]
    return (min(v),max(v))
def scale(x,c):
    assert c>=0
    return (x[0]*c,x[1]*c)
c=[(F(0),F(0)) for k in range(N)]
for n in range(1,N+1):
    t=(ql**n/factorial(n)**2,qh**n/factorial(n)**2)
    if n%2==0:t=(-t[1],-t[0])
    for k in range(n):c[k]=add(c[k],t)
# Tail after N: n*q^n/(n!)² has ratio q/(n*(n+1)).
tail=F(N+1)*qh**(N+1)/factorial(N+1)**2 / (1-qh/F((N+1)*(N+2)))
norm=sum(max(abs(x) for x in z) for z in c)
err=2*norm*tail+tail**2
A=B=(F(0),F(0))
for i,x in enumerate(c):
    for j,y in enumerate(c):
        k=i+j
        A=add(A,scale(mul(x,y),F(1,(k+1)*(k+2))))
        B=add(B,scale(mul(x,y),F(1,(k+1)**2)-F(1,(k+2)**2)))
# Errors bounded by err times integral weight <=1; factor 1/2 cancels.
A=(A[0]-err,A[1]+err)
B=(B[0]-err,B[1]+err)
assert A[0]>0
assert 10*B[0]>17*A[1]
assert 100*B[1]<171*A[0]
print("Exact first crossing: 17/10 < B_11/A_11 < 171/100")
