#!/usr/bin/env python3
"""Exact arithmetic for the refined bipartite correspondence packing theorem."""
from fractions import Fraction as F
from math import factorial, comb

CASES = [
    (16,3,F(347,250),F(1,200),F(391706,10**8),F(1505113,10**8)),
    (9,4,F(1223,1000),F(1,80),F(818365,10**8),F(1505578,10**8)),
    (7,5,F(231,200),F(31,2000),F(967592,10**8),F(1498025,10**8)),
    (7,6,F(1143,1000),F(3,250),F(728822,10**8),F(945461,10**8)),
    (7,7,F(27,25),F(19,2000),F(624778,10**8),F(670084,10**8)),
]

def check(r,s,K,x,P,Ppin):
    h,l = K/r,1/(K*r)
    assert 0<l<=F(1,r)<=h and (s-1)*h<=1 and 0<x<1
    for j,U in ((s,P),(s-1,Ppin)):
        V=min(j*h*h,(h+l)*(1-(r-j)*l)-j*h*l)
        assert U>0 and V>0 and U*U>=factorial(j)**2*(V/j)**j
    D=s*(r-1)
    assert P<=x*(1-x)**D
    alpha=r*Ppin/(1-x)**((s-1)*(r-1))
    assert alpha<1
    assert 1/(r-(r-1)*alpha)<=h
    assert (1-alpha)/(r-alpha)>=l
    beta=D*max(P/(k*(1-h)**k*(1-x)**((s-k)*(r-1))) for k in range(1,s+1))
    assert beta<1
    assert (1-h)**s*(1-beta)>=F(1,s)
    for t in range(2,s):
        q=sum((-1)**j*comb(t,j)*(1-j*h)**s for j in range(t+1))
        assert 0<=q<=(1-F(t,s))*(1-x)**(D+1)
    print(f'PASS (r,s)=({r},{s}) alpha={float(alpha):.9f} beta={float(beta):.9f}')

if __name__=='__main__':
    for row in CASES:check(*row)
