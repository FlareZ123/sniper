#!/usr/bin/env python3
"""Dependency-free exact check of the order-five isolated eight-permutation flat."""
from itertools import permutations
from fractions import Fraction

P = tuple(tuple(map(int,s)) for s in (
    "53124","23451","52314","25413","15342","34521","34152","12543"))
def vec(p):
    return [int(p[i]==j+1) for i in range(5) for j in range(5)]
def det(a):
    a=[[Fraction(x) for x in row] for row in a]
    d=Fraction(1)
    for k in range(len(a)):
        i=next((i for i in range(k,len(a)) if a[i][k]),None)
        if i is None:return 0
        if i!=k:a[i],a[k]=a[k],a[i];d=-d
        z=a[k][k];d*=z
        for i in range(k+1,len(a)):
            t=a[i][k]/z
            for j in range(k,len(a)):a[i][j]-=t*a[k][j]
    return d

V=list(map(vec,P))
assert all(sum(row) in (0,2) for row in zip(*V))
rows=(0,1,2,4,6,7,10,12)
assert det([[v[i] for v in V] for i in rows])==2

def constraints(p):
    a=vec(p)
    def x(i,j):return a[5*(i-1)+j-1]
    return (all(x(i,j)==0 for i,j in ((1,4),(2,1),(3,2),(4,3),(5,5)))
            and all(x(i,j)==x(k,l) for i,j,k,l in ((1,1,4,4),(1,2,3,4),(1,3,2,4),(1,5,5,4))))
def last(p):
    a=vec(p)
    return a[7]+a[15]==a[1]+a[4]
Q={p for p in permutations(range(1,6)) if constraints(p)}
assert len(Q)==10
assert Q-set(P)=={(1,3,5,4,2),(3,4,5,1,2)}
assert {p for p in Q if last(p)}==set(P)
print("8 independent permutation columns, determinant 2, even sum, isolated flat.")
