#!/usr/bin/env python3
"""Exact arithmetic supporting A94's a=4 b>=100 analytic reduction.
No floating point or ambient-degree scan; this is not end-to-end formalization."""
from fractions import Fraction as F
def paired(h):
    u=F(1); total=F(0)
    for j in range(2,12):
        u*=F(103*(100-j),100*101)*F(h,h+j+1)
        if j>=3 and j%2:
            total+=(F(j-2)-F(64,10000))*u/2
    return total
assert paired(50)>4 and paired(100)>6
assert F(404,197)<F(21,10)
assert F(6400,9984)<F(2,3)
assert F(31,10)+F(2,3)<4
assert 5+F(2,3)<6
assert 100**2-21*100-16>0
assert 3*100**2>8*100+48
assert F(9*2*101,4*103**2)<F(9,196) # (J delta / 2)^2 < (3/14)^2
assert F(1,101)+F(56,19)*F(203,303)*F(1,14)<F(31,200)
assert 3**141<5**100
assert 3*11**18<12**18
pairs=[(b,c) for b in range(5,100) for c in range(b+1,9*b) if c*(b-4)<5*b*(b-1)]
assert len(pairs)==21351 and max(c for b,c in pairs)==510
shards=[(5,30),(31,50),(51,70),(71,85),(86,99)]
assert [sum(lo<=b<=hi for b,c in pairs) for lo,hi in shards]==[2340,3563,5153,4905,5390]
print("PASS exact analytic margins; residual 21351 pairs, c<=510, five exhaustive shards")
