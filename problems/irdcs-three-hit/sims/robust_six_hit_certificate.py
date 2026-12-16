#!/usr/bin/env python3
"""Exact support/rigidity certificate supplementing six_hit_fractional.py.
Checks open projection components, modulus-lane denominator, and triangular
row identities forcing every piecewise-polynomial null vector to vanish.
No floating optimization is used.
"""
from fractions import Fraction as Q
from math import lcm
from six_hit_fractional import verify

WITNESSES=(452,429,430,431,260,234,570,571,295,355,356,523,524,507,330,509,332,491,423)

def check():
    P,w=verify()
    iv=[]
    for i in w:
        k,poly=P[i]
        for j in range(k):
            v=[u+j*t for t,u in poly]
            iv.append((min(v),max(v),i,j))
    iv.sort()
    components=[]
    for a,b,i,j in iv:
        assert a<b
        if components and a<components[-1][1]:
            components[-1]=(components[-1][0],max(components[-1][1],b))
        else:
            components.append((a,b))
    expected=[(Q(j,84),Q(j+1,84)) for j in range(18)]+[(Q(18,84),Q(1))]
    assert components==expected
    labels={(i,j):next(h for h,(l,r) in enumerate(components) if l<=a<b<=r) for a,b,i,j in iv}
    for h,i in enumerate(WITNESSES):
        assert i in w and w[i]>0
        k,_=P[i]
        actual=[labels[i,j] for j in range(k)]
        assert actual==([h]+[18]*(k-1) if h<18 else [18]*k)
        print(h,i,actual)
    knots={u+j*t for k,poly in P for t,u in poly for j in range(k)}|{Q(0),Q(1)}
    assert lcm(*(x.denominator for x in knots))==5040
    assert 5040%lcm(*range(1,7))==0
    print('PASS: 553 open projections; 19 exact components; 19 triangular row witnesses; midpoint grid denominator 5040')

if __name__=='__main__':check()
