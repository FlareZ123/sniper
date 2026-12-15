#!/usr/bin/env python3
"""Finite regressions for the explicit semidirect-product witnesses."""
from itertools import product
from math import isqrt
def mul(a,b,p):
    m,i=a;n,j=b
    return (m+n,((i if n%2==0 else -i)+j)%p)
def primes(n):
    return [p for p in range(3,n+1,2) if all(p%d for d in range(2,isqrt(p)+1))]
for p in primes(97):
    A=[(1,i) for i in range(p)]
    C={mul(a,b,p) for a,b in product(A,repeat=2) if a!=b}
    assert C=={(2,i) for i in range(1,p)}
    assert len(C)==p-1<min(p,2*p-3)
    for m in (-3,-2,-1,0,1,2,3):
        for i in range(p):
            x=(m,i);inv=(-m,(-i if m%2==0 else i)%p)
            assert mul(x,inv,p)==mul(inv,x,p)==(0,0)
def T(v):x,y=v;return (-y,x+y)
def add(a,b):return tuple(x+y for x,y in zip(a,b))
for v in product(range(-10,11),repeat=2):
    assert add(T(T(v)),v)==T(v)
print("Semidirect witnesses: all odd primes through 97; torsion-free matrix identity on 441 vectors; PASS")
