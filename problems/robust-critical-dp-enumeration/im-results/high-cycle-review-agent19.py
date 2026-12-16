#!/usr/bin/env python3
"""Independent exact high-cycle decomposition for the Agent22 nine-vertex graph.
Python 3 standard library. No imported author/Agent35 code or output tables.
"""
from itertools import permutations, product
from collections import Counter
E = [(int(s[0]), int(s[1])) for s in '04 08 01 03 14 12 16 26 27 36 37 38 45 58 56 67'.split()]

def count_direct(q, omitted=None, twisted=None):
    n=0
    for x in product(range(q),repeat=9):
        if all((u,v)==omitted or x[v] != (twisted[1][x[u]] if twisted and (u,v)==twisted[0] else x[u]) for u,v in E):
            n+=1
    return n

def high(q,tau):
    return [(a,b,c,d) for a,b,c,d in product(range(q),repeat=4) if a!=b and a!=c and b!=d and tau[c]!=d]

def pair(q,x,p,s,r):
    a,b,c,d=x
    return sum(i!=b and i!=p[d] and j!=c and j!=s[d] and j!=r[i] for i,j in product(range(q),repeat=2))

def path(q,x,u,v,w,z):
    a,b,c,d=x
    return sum((q-len({a,u[b],w[t]}))*(q-len({a,v[c],z[t]})) for t in range(q) if t!=d)

def run3():
    q=3; I=tuple(range(q)); P=list(permutations(I)); bad=[]; calls=0; shapes=[]
    for tau in P:
        H=high(q,tau)
        R=Counter(); L=Counter()
        for p,s,r in product(P,repeat=3):
            mask=sum((pair(q,x,p,s,r)>0)<<k for k,x in enumerate(H))
            R[mask]+=1
        for u,v,w,z in product(P,repeat=4):
            mask=sum((path(q,x,u,v,w,z)>0)<<k for k,x in enumerate(H))
            L[mask]+=1
        total=sum(R.values())*sum(L.values()); calls+=total
        nbad=sum(n*m for A,n in R.items() for B,m in L.items() if not (A&B))
        shapes.append((tau,len(H),len(R),len(L),nbad))
        # Uniqueness by count plus explicit all-identity zero witness.
        assert nbad==(tau==I)
    assert all(not(pair(q,x,I,I,I)*path(q,x,I,I,I,I)) for x in high(q,I))
    assert calls==6**8
    print('tau, high states, pair masks, path masks, bad:',shapes)
    print('normalized full covers:',calls,'bad: 1')
    assert count_direct(3)==0
    dcounts=[count_direct(3,omitted=e) for e in E]
    assert min(dcounts)>0
    print('edge-deletion counts:',dcounts)
    assert count_direct(4)==1512
    assert count_direct(4,twisted=((4,5),(1,0,2,3)))==1488
    assert count_direct(4,twisted=((4,5),(1,0,3,2)))==1464
    print('ordinary / transposition / double transposition: 1512 / 1488 / 1464')
    print('PASS')
if __name__=='__main__': run3()
