#!/usr/bin/env python3
"""Exact arithmetic margins for the a=5 annulus; not a formalization of complex analysis."""
from fractions import Fraction as F
B=128
T=26
assert 3**(B+2*T+1)<5**B
assert F(11*T,4*B)<F(3,5)
assert F(4*B,T*(B-4))<F(1,2)
assert F(3,2)*B*(B-4)>5*(F(B,2)+1)*(F(B,2)+2)
assert B*B-54*B-40>0
assert 3*B*B>25*(F(B,2)+3)
assert F(5*(B+1),2*B-4)<F(13,5)
assert F(100*B,B*B-25)<F(4,5)
assert F(1)+F(13,5)+F(4,5)<F(9,2)
assert 1+5+F(4,5)<7
for H, bound in [(64,F(9,2)),(128,F(7))]:
    prod=F(1)
    total=F(0)
    for j in range(2,12):
        prod*=F((B+3)*(B-j),B*(B+1))*F(H,H+j+1)
        if j%2:
            total+=F(1,2)*(j-2-F(125,B*B))*prod
    assert total>bound,(H,total,bound)
    print("paired lower margin",H,total-bound)
assert F(1,9)+F(1,B+1)<F(1,8)
assert 2*(B+1)*64<(B+3)**2
assert F(3,4)*(F(2,3)-F(3,16))==F(23,64)
low=F(1,5)-F(4,5*B)-F(9,5*T)
up=F(1,B+1)+F(2*B+3,3*(B+1))*F(64,23)*F(1,16)
assert low==F(259,2080) and up==F(1105,8901)
assert up<low and F(9,B)<low
pairs=[(b,c) for b in range(6,128) for c in range(b+1,5*(b+4))]
assert len(pairs)==34770 and max(c for b,c in pairs)==654
print("PASS exact a=5 bounds, residual count",len(pairs),"tail margin",low-up)
