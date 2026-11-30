#!/usr/bin/env python3
"""Exact scalar certificate for connected-nonstar extremum, orders 13..18,
and the all-order boundary polynomial endpoints. No floating point."""
from fractions import Fraction as F
from itertools import product
from math import prod
for n,m in [(13,606),(14,642),(15,678),(16,713),(17,747),(18,780)]:
    R=F(m,100);s=R-1
    assert s**(n-3)<R**(n-4) and R>=6
    w=[1,1,s-1];L=[s+1,2,s]
    def Z(leaves,edges):
        return sum(prod(w[x]*L[x]**l for x,l in zip(labels,leaves))
                   for labels in product(range(3),repeat=len(leaves))
                   if all({labels[i],labels[j]}!={1,2} for i,j in edges))
    shapes=[([2,n-4],[(0,1)]),([n-4,0,1],[(0,1),(1,2)]),
            ([1,n-5,1],[(0,1),(1,2)])]
    gaps=[2*s**n-Z(l,e) for l,e in shapes]
    assert min(gaps)>0
    print(n,R,'minimum gap numerator',min(gaps).numerator)
assert 7**16<8**15
p=F(1,8)
assert 1-10*p+18*p*p-12*p**3+2*p**4==F(17,2048)
assert p**5*(1+7*p*p)<F(17,2048)
print('PASS')
