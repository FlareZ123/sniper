#!/usr/bin/env python3
"""Independent finite diagnostics for the decorated triangle theorem.
Universal proof is in im-results/decorated-triangle-agent92.md.
No external dependencies. The abstract label capacities are exact for
products of disjoint-variable ideals, not a random monomial sample.
"""
from functools import lru_cache
from itertools import combinations, product
from fractions import Fraction

T = [(1,2,3),(1,2,4),(1,3,5),(1,4,6),(1,5,6),
     (2,3,6),(2,4,5),(2,5,6),(3,4,5),(3,4,6)]
E = list(combinations(range(1,7),2))
assert all(sum(set(e)<=set(t) for t in T)==2 for e in E)
assert all(sum(set(f)<=set(t) for t in T)>=2
           for n in range(3) for f in combinations(range(1,7),n))
assert all(sum(set(f)<=set(t) for t in T)==1 for f in T)
M = [[sum((-1)**i for i in range(3) if t[:i]+t[i+1:]==e)
      for t in T] for e in E]
rows = [0,1,2,3,5,6,7,9,10,12]
A = [[Fraction(x) for x in M[i]] for i in rows]
det = Fraction(1)
for i in range(10):
    p = next(j for j in range(i,10) if A[j][i])
    if i != p:
        A[i],A[p] = A[p],A[i]
        det = -det
    d = A[i][i]
    det *= d
    A[i] = [x/d for x in A[i]]
    for j in range(i+1,10):
        c = A[j][i]
        A[j] = [x-c*y for x,y in zip(A[j],A[i])]
assert det == -2

# Coordinates are x1,x2,x3 and the available numbers of P1,P2,P3 factors.
gens = ((2,0,0,0,0,0),(0,2,0,0,0,0),(0,0,2,0,0,0),
        (1,1,1,0,0,0),(1,1,0,1,1,0),(1,0,1,1,0,1),
        (0,1,1,0,1,1))
@lru_cache(None)
def pack(a):
    return max([0]+[1+pack(tuple(u-v for u,v in zip(a,g)))
                    for g in gens if all(u>=v for u,v in zip(a,g))])

def formula(a):
    odd = [i for i in range(3) if a[i]%2]
    return sum(a[i]//2 for i in range(3)) + int(
        len(odd)==3 or (len(odd)==2 and all(a[3+i]>=1 for i in odd)))

count=0
for a in product(range(7),repeat=3):
    for u in product(range(4),repeat=3):
        state=a+u
        assert pack(state)==formula(state),state
        count+=1
print('RP2 incidence and determinant -2 PASS; exact abstract packing states',count)
