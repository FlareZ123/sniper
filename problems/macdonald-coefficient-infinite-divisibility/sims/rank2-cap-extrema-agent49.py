#!/usr/bin/env python3
from fractions import Fraction as F
from math import comb
Q=F(5,8)
def fun(n,q):
    return 1+q**n-F(n,n-1)*sum(q**k/F(comb(n-2,k-1)) for k in range(1,n))
expected=[F(-283,12288),F(-13,32768),F(-6369,262144),F(-367471,6291456),F(-10780367,117440512)]
for d,want in zip(range(4,9),expected):
    A=Q+Q**(d-1); B=sum(Q**j for j in range(2,d-1))
    assert A+F(2,d-1)*B-1-Q**d==want<0
    assert F(25,24)<F((d-1)**2,d*(d-3))
A0=Q+Q**8; B0=F(25,24)
assert 1-A0+F(8,9)-B0>0 and (8*(1-A0)-2*B0)/9>0
for n in range(3,8): assert n*Q**(n-1)<F(n,n-1)
assert fun(3,F(1,2))==0
assert fun(4,F(1,2))==F(1,16)>0
assert fun(4,F(11,20))==F(-31357,480000)<0
assert fun(5,F(11,20))==F(254789,4800000)>0
assert fun(5,F(3,5))==F(-232,3125)<0
assert fun(5,F(73,127))==F(-892795000,99115108221)<0
assert fun(6,F(3,5))==F(676,15625)>0
assert fun(6,Q)==F(-4359,262144)<0
assert fun(7,Q)==F(496171,6291456)>0
assert 1-F(8,7)*(Q+Q**7+Q**2/(6*(1-Q)))==F(738667,16515072)>0
print("PASS all exact cap-extremal rational inequalities")
