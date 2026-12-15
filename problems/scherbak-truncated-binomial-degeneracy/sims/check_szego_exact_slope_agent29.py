#!/usr/bin/env python3
"""Exact rational certificate for rank-three b<C_*a when a>=196."""
from fractions import Fraction as F
from math import factorial
from functools import lru_cache
m=F(14)
assert F(11,4)/m+F(4,3)<F(5,2)
assert sum((F(1,2)**j/factorial(j) for j in range(5)), F(0))>F(100,61)
assert F(7,5)*(F(61,100)+1/m)<F(24,25)
assert F(23,30)-F(7,10)/m-F(7,15)/m**2>F(71,100)
assert 4+6/m+4/m**2+1/m**3<F(9,2)
assert F(71,100)-F(9,2)*F(4,5)**2/6>F(1,5)
assert F(48,25)/(1-F(48,25)/3)<F(100,17)
assert 5<F(100,17)
assert F(100,17)/m<F(3,7)
assert F(31,10)*(1-(F(31,20)/m)**2/6)>3
assert (1/(1-2/m)+F(2,5))/2<F(79,100)
assert 1/(1+F(4,5)/m)>F(47,50)
N=140
blocks=[]
for j in range(270):
    l=F(j,N); r=F(j+1,N)+F(1,14)
    t=F(79,100)*r*r
    assert 0<t<=F(79,25)<24
    E=sum(((-t)**k/F(factorial(k)) for k in range(24)),F(0))
    assert E>0
    blocks.append((l,r,F(47,50)*l*E/N))
@lru_cache(None)
def cos_upper(x):
    assert 0<=x<=F(31,5) and x*x < 25*26
    a=1/F(factorial(24)); x=-x*x
    for k in range(11,-1,-1):
        a=a*x+1/F(factorial(2*k))
    return a
u=F(4,5); hi=F(31,10); cells=0
while u<hi:
    v=min(hi,u+F(1,40))
    est=sum((w*max(F(0),1-max(cos_upper(u*l),cos_upper(v*r))) for l,r,w in blocks),F(0))
    assert est>F(17,100)*v, (u,v)
    u=v; cells+=1
assert cells==92 and len(blocks)==270
print('PASS: 92 rational angle intervals, 270 lower-integration intervals, exact scalar margins')
