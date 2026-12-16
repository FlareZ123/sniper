#!/usr/bin/env python3
"""Exact rational uniform-gap exclusion of the five six-triple core orbits."""
from itertools import combinations, permutations
from fractions import Fraction as F
from math import factorial
V=tuple(range(5))
E=[e for S in combinations(V,3) for e in permutations(S)]
REPS=[(0,7,14,23,28,38),(0,7,14,23,35,38),(0,7,14,29,33,38),(0,7,14,33,38,59),(0,7,17,32,38,43)]
def comp(n,k):
    if k==1:
        yield (n,);return
    for i in range(n+1):
        for a in comp(n-i,k-1):yield (i,)+a
expected=[(19,F(7,38),F(16,19)),(20,F(2,15),F(4,5)),(19,F(17,114),F(16,19)),(19,F(8,57),F(15,19)),(20,F(19,120),F(17,20))]
for rep,exp in zip(REPS,expected):
    T=[E[e] for e in rep]
    orders=[L for L in permutations(V) if not any(all(L.index(e[j])<L.index(e[j+1]) for j in range(2)) for e in T)]
    N=len(orders);noncore=[];groups={}
    for r in range(5):
        for Q in permutations(V,r):
            for a in comp(4-r,r+1):
                p=F(0)
                for L in orders:
                    rr=[L.index(x) for x in Q]
                    if rr!=sorted(rr):continue
                    t=[-1]+rr+[5];z=F(1)
                    for j,m in enumerate(a):z*=F(t[j+1]-t[j],6)**m/F(factorial(m))
                    p+=z
                p/=N
                if r<4:noncore.append(p)
                else:
                    k=tuple(sorted(Q));groups[k]=max(groups.get(k,F(0)),p)
    M=max(noncore);pmax=sorted(groups.values(),reverse=True)
    assert len(pmax)==5
    bound=4*M+sum(max(0,x-M) for x in pmax[:4])
    assert (N,M,bound)==exp and bound<1
    print(T,'miss',N,'noncore max',M,'core maxima',pmax,'four-edge bound',bound)
