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
# Small exceptional orders: reuse the exact canonical and Schur routines.
import importlib
m=importlib.import_module('second-extremal-agent49')
reps={(0,)}
for n in range(2,6):
    reps={m.canonical(h) for g in reps for h in m.extensions(g)}
    if n not in (4,5):continue
    R={4:F(12,5),5:F(131,50)}[n]
    C=m.canonical(tuple((1<<((i-1)%n))|(1<<((i+1)%n)) for i in range(n)))
    cases=[m.domination(g) for g in reps if m.connected(g) and not m.is_star(g) and g!=C]
    assert all(m.disk(c,R) for c in cases)
    print(n,len(cases),len(set(cases)),R,m.domination(C))
assert F(12,5)**2<6
A=F(5)/F(131,50)**2
assert -A**3+5*A*A-10*A+5<0
print('PASS')
