#!/usr/bin/env python3
"""All finite arithmetic gates for the regular matroid basis bound."""
from fractions import Fraction as F
from math import comb

G = F(45,64)*F(1001,1000)
E = F(5,16)*F(1001,1000)
K = F(7,25)

def term(m,r):
    return comb(m,r)*G**r*E**(m-r) if 0<=r<=m else F(0)

assert 0<G<1 and 0<E<1
assert 2*G*E<1 and G**2+2*G*E<1
assert 2*K**2<K and F(7,2)*K**2<K
assert (3*G)**2*E<F(113,81)
t=1/(4*G*E)-1
assert t>0 and t-t*t/2>F(1,8)
assert E<F(1,3)
assert 1+F(4,3)+F(8,9)+F(32,81)>1/K

base=0
for m in range(29):
    for r in range(m+1):
        assert term(m,r)<=(1 if m<15 else K),(m,r)
        base+=1

interfaces=0
for width,minimum in [(2,2),(3,4)]:
    for m in range(minimum,15):
        for r in range(m+1):
            assert sum(term(m,j) for j in range(r-width+1,r+1))<=1,(width,m,r)
            interfaces+=1

def h2(d):
    return d*d*E**2*G**(d-2)
assert all(h2(d)<1 for d in range(1,7))
assert F(7,5)*G<1
assert G**4<K
for D in range(2,8):
    H=max(h2(d) for d in range(1,D+1))
    assert G**D*H**((58+D-1)//D-1)<K*K,D

print("PASS",base,"finite rank/size cases,",interfaces,"small-interface cases, 6 cographic degree gates and strict scalar gates")
