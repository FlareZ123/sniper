#!/usr/bin/env python3
"""Exhaustive five-vertex cyclic-support polynomial census (no dependencies)."""
from itertools import combinations, permutations
from fractions import Fraction
from math import comb
from collections import Counter

n=5
E=list(combinations(range(n),2)); idx={e:i for i,e in enumerate(E)}
P=[[idx[tuple(sorted((p[u],p[v])))] for u,v in E] for p in permutations(range(n))]


def edges(mask): return [e for i,e in enumerate(E) if mask>>i&1]

def canonical(mask):
    iset=[i for i in range(len(E)) if mask>>i&1]
    return min(sum(1<<p[i] for i in iset) for p in P)


def components(mask):
    p=list(range(n)); c=n
    def root(x):
        while p[x]!=x: x=p[x]
        return x
    for u,v in edges(mask):
        a,b=root(u),root(v)
        if a!=b: p[a]=b; c-=1
    return c


def identify(mask):
    es=edges(mask); d=Counter(u for e in es for u in e); ds=tuple(sorted(d.values()))
    if ds==(2,2,2,3,3):
        hubs=tuple(sorted(u for u in d if d[u]==3))
        return 'theta123' if hubs in es else 'theta222'
    return {(2,2,2,2,2):'C5',(2,2,2,2,4):'bowtie',
            (2,2,2,4,4):'K23+hub',(2,2,3,3,4):'seven-middle',
            (2,3,3,3,3):'subdiv-K4',(2,3,3,4,4):'K5-adj-pair',
            (3,3,3,3,4):'K5-disjoint-pair',(3,3,4,4,4):'K5-edge',
            (4,4,4,4,4):'K5'}[ds]


def poly(mask,cs):
    """z^e F_B(z-1), exact 17 coefficient vector, ascending."""
    e=mask.bit_count(); out=[0]*17; A=mask
    while True:
        a=A.bit_count(); beta=a-n+cs[A]
        for j in range(beta+1):
            out[e+j]+=(-1)**(e-a+beta-j)*comb(beta,j)
        if A==0: break
        A=(A-1)&mask
    return out


def rank(mat):
    a=[[Fraction(x) for x in row] for row in mat]; r=0
    for j in range(len(a[0])):
        k=next((k for k in range(r,len(a)) if a[k][j]),None)
        if k is None: continue
        a[r],a[k]=a[k],a[r]; d=a[r][j]; a[r]=[x/d for x in a[r]]
        for k in range(len(a)):
            if k!=r and a[k][j]:
                d=a[k][j]; a[k]=[x-d*y for x,y in zip(a[k],a[r])]
        r+=1
    return r


if __name__=='__main__':
    cs=[components(i) for i in range(1<<len(E))]
    reps={canonical(i) for i in range(1<<len(E)) if cs[i]==1 and all(cs[i^(1<<j)]==1 for j in range(len(E)) if i>>j&1)}
    byname={identify(i):(i,poly(i,cs)) for i in reps}
    names=['C5','bowtie','theta123','theta222','K23+hub','seven-middle','subdiv-K4','K5-adj-pair','K5-disjoint-pair','K5-edge','K5']
    assert len(reps)==len(byname)==len(names)==11 and set(byname)==set(names)
    polys=[byname[k][1] for k in names]
    rels=[[0,0,-1,1,0,0,0,0,0,0,0],[0,-3,2,0,1,-2,1,0,0,0,0]]
    assert all(sum(a*p[j] for a,p in zip(r,polys))==0 for r in rels for j in range(17))
    assert rank(list(zip(*polys)))==9
    for k in names:
        i,p=byname[k];print(k,hex(i),edges(i),p)
    print('11 exact types; rank 9; the two displayed independent relations span the kernel.')
