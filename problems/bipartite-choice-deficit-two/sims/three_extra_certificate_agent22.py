#!/usr/bin/env python3
"""Exact coefficient certificates for arbitrary three extras.
Uses only the Python standard library. No LP or numerical approximation.
The 6 squares are fixed, rational weights; see proof for all-size argument.
"""
from fractions import Fraction as Q
from itertools import permutations, product, combinations, combinations_with_replacement
from collections import defaultdict

def add(P,coef,m):P[tuple(sorted(m))]+=coef

def triple_moment():
    # Full bit-mask coordinates o,a,b,d,c,e,f,g = 0,...,7.
    P=defaultdict(int)
    for i,j in product(range(8),repeat=2):add(P,1,(7,i,j))
    # minimal two-covers of all 3 targets
    for a,b in combinations(range(1,7),2):
        if a|b==7:
            for i in range(8):add(P,1,(a,b,i))
    add(P,1,(1,2,4))
    marg=[[s for s in range(8) if s>>j&1] for j in range(3)]
    for a,b,c in product(*marg):add(P,-1,(a,b,c))
    assert all(v>=0 for v in P.values())
    assert sum(v!=0 for v in P.values())==42
    print('triple moment: all 42 nonzero coefficients positive')

def local_cubic():
    S=(1,2,4,3,5,6);idx={s:i for i,s in enumerate(S)}
    # variables a,b,c,d,e,f; group permutes targets
    G=[{i:idx[sum(1<<p[j] for j in range(3) if s>>j&1)] for i,s in enumerate(S)} for p in permutations(range(3))]
    P=defaultdict(Q)
    A=[[i for i,s in enumerate(S) if s>>j&1] for j in range(3)]
    for a in A:
        for i,j,k in product(a,a,range(6)):add(P,Q(5,7),(i,j,k))
    for j,k in combinations(range(3),2):
        a=[i for i,s in enumerate(S) if s>>j&1 and not s>>k&1]
        b=[i for i,s in enumerate(S) if s>>k&1 and not s>>j&1]
        for u,v,w in product(a,b,a+b):add(P,-1,(u,v,w))
    terms=[
        (0,(2,-1,-1,0,1,-3),Q(8167,239904)),
        (0,(2,-3,-1,1,0,-3),Q(121,11424)),
        (0,(2,-2,1,-3,3,-3),Q(995,59976)),
        (0,(3,-3,-1,1,3,-3),Q(191,239904)),
        (0,(3,-3,1,0,2,-3),Q(2801,239904)),
        (3,(0,3,-2,3,1,-2),Q(31,392)),
    ]
    for i,v,w in terms:
        assert w>0
        for g in G:
            for j,k in product(range(6),repeat=2):add(P,-w*v[j]*v[k],(g[i],g[j],g[k]))
    assert all(v>=0 for v in P.values())
    print('local cubic: six group-summed weighted squares; nonnegative residual',len([v for v in P.values() if v]))
    # independent check of constants; exponential-series bound 367/1000 < 1/e < 369/1000
    low=sum(Q(1,__import__('math').factorial(n)) for n in range(6))
    high=low+Q(1,720)*Q(7,6)
    assert Q(1000,369)<low<high<Q(1000,367)
    eps=Q(367,1000)*Q(631,1000)*(41-35*Q(369,1000))/72-Q(5,56)
    assert eps>Q(1,1000)
    print('strict quantitative margin > 1/1000; rational lower',eps)

if __name__=='__main__':
    triple_moment();local_cubic()
    print('PASS arbitrary three-extra coefficient certificates')
