#!/usr/bin/env python3
"""Independent exact prism terminal-polynomial jet checks. Usage: python script CSV."""
import csv, sys
from fractions import Fraction as Q
from itertools import combinations
from collections import Counter
DUAL=list(combinations(range(5),2))[:-1]
PRIMAL=[(0,3),(2,5),(0,2),(3,5),(1,4),(0,1),(3,4),(1,2),(4,5)]
def rank(n,edges,s):
    p=list(range(n));k=n
    def root(x):
        while p[x]!=x:x=p[x]
        return x
    for i,(u,v) in enumerate(edges):
        if s>>i&1:
            a,b=root(u),root(v)
            if a!=b:p[a]=b;k-=1
    return s.bit_count()-n+k
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(a,b):return (a[0]*b[0],a[1]*b[0]+a[0]*b[1],a[2]*b[0]+2*a[1]*b[1]+a[0]*b[2])
def power(y,k):return (y**k,k*y**(k-1) if k else Q(0),k*(k-1)*y**(k-2) if k not in (0,1) else Q(0))
RANK=[rank(6,PRIMAL,s) for s in range(512)]
def terminal(L,y):
    S=(Q(0),)*3
    powers=[power(1+y,l) for l in L]
    for s,c in enumerate(RANK):
        a=tuple((-1)**c*x for x in power(y,c-3))
        for i,u in enumerate(powers):
            if not (s>>i&1):a=mul(a,(u[0]-1,u[1],u[2]))
        S=add(S,a)
    f,d,e=S;assert f>0
    return e/f-(d/f)**2
# A simple circuit is a nonempty connected subgraph all of whose active degrees are 2.
CIRCUITS=[]
for s in range(1,512):
    ds=Counter(v for i,e in enumerate(PRIMAL) if s>>i&1 for v in e)
    if set(ds.values())=={2} and RANK[s]==1:CIRCUITS.append(s)
def girth(L):return min(sum(l for i,l in enumerate(L) if s>>i&1) for s in CIRCUITS)
def bipartite(L):
    a=all(sum(l for i,l in enumerate(L) if s>>i&1)%2==0 for s in CIRCUITS)
    b=all(sum(l for l,e in zip(L,DUAL) if v in e)%2==0 for v in range(5))
    assert a==b
    return a
if __name__=='__main__':
    rows=list(csv.DictReader(open(sys.argv[1])));bip=0;gs=Counter();common=0;minv=None;common_fail=[]
    for r in rows:
        L=tuple(int(r[f'w{i}']) for i in range(9)); assert min(L)>0 and sum(L)==59
        z=Q(r['z']);v=terminal(L,1/z-1);assert v>0
        c=terminal(L,Q(1,5));bp=bipartite(L);g=girth(L);gs[g]+=1;bip+=bp;common+=c>0
        if c<=0:common_fail.append(L)
        minv=v if minv is None else min(minv,v)
        print(L, 'z',z,'positive',float(v),'at 1/5',float(c),'girth',g,'bipartite',bp)
    print('total',len(rows),'bipartite',bip,'girth',sorted(gs.items()),'common_1/5',common,'minimum',float(minv),'circuits',len(CIRCUITS),'common_fail',common_fail)
