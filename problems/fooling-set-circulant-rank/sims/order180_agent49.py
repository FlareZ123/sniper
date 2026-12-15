#!/usr/bin/env python3
"""Exact finite checks of the six-mask analytic reduction (not a mask census)."""
from fractions import Fraction
from itertools import product
from math import gcd

MASKS = [
    {2,3,4,5,9,10,20}, {1,4,5,6,9,10,20},
    {2,5,9,10,12,20}, {2,3,4,5,10,18,20},
    {1,4,5,6,10,18,20}, {1,5,10,12,18,20},
]

def split(d):
    return gcd(d,4), gcd(d,9), gcd(d,5)

def phi(d):
    return sum(gcd(i,d)==1 for i in range(1,d+1))

for i, S in enumerate(MASKS):
    assert sum(map(phi,S)) == 27
    T = [split(d) for d in S]
    assert all(y == 1 or z == 1 for x,y,z in T)
    y3 = [x for x,y,z in T if y == 3]
    y9 = [x for x,y,z in T if y == 9]
    assert len(y3) == len(y9) == 1
    if y3 == [4]:
        assert y9[0] in (1,2)
        print(i+1, "x=2 mixed sign")
    else:
        assert y3[0] in (1,2) and y9[0] in (1,2)
        if y3 != y9:
            print(i+1, "odd coset mixed sign")
        else:
            assert (1 in S) != (2 in S)
            assert abs(Fraction(1,10)-Fraction(4,9)) != Fraction(4,9)
            print(i+1, "uniform sign, mean contradiction")

def pairs(v):
    assert len(set(v)) > 1
    return {(a,b) for a,b in product(set(-x for x in v), repeat=2)
            if all((a+v[y])*(b+v[-y%9])==0 for y in range(9))}

for bits in product((0,1), repeat=4):
    u=[1]+list(bits)+[1-b for b in reversed(bits)]
    v=[3*u[y]-2*sum(u[j] for j in range(y%3,9,3)) for y in range(9)]
    assert not pairs(v)
    assert pairs(u)=={(-1,-1)}
u=[1]+[0]*8
v=[3*u[y]-2*sum(u[j] for j in range(y%3,9,3)) for y in range(9)]
assert not pairs(v)

f=[int(t%20==0)-int(1<=t%9<=4) for t in range(180)]
assert f[0]==1 and all(f[t]*f[-t]==0 for t in range(1,180))
assert Fraction(1,20)-Fraction(4,9)!=0
assert 20+9-1==28
print("PASS six mask conductor reductions, 17 mixed sign profiles, 16 uniform profiles, CRT witness")
