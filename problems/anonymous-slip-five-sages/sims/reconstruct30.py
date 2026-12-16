#!/usr/bin/env python3
"""Integral reconstruction of position-independent ordered-neighbor sums, n>=5.
Sparse linear forms on seating tuples; no third-party libraries or field division.
"""
from itertools import permutations
from collections import deque, Counter
from functools import lru_cache
import argparse

def add(*terms):
    z={}
    for scale,form in terms:
        for p,a in form.items():
            b=z.get(p,0)+scale*a
            if b:z[p]=b
            elif p in z:del z[p]
    return z

def unit(p):return {p:1}

def gauge(labels,rect):
    """Reconstruct off-diagonal table modulo arbitrary row/column potentials.
    rect(a,b,c,d)=B[a,c]-B[b,c]-B[a,d]+B[b,d].
    The zero-gauge edges form a spanning tree of K_m,m minus the diagonal.
    """
    labels=tuple(labels);r,s,t,u=labels[:4];m=len(labels);assert m>=4
    B={}
    for j in labels:
        if j!=r:B[r,j]={}
    for i in labels:
        if i!=s:B[i,s]={}
    B[s,t]={};B[t,r]={}
    for i in labels:
        for j in labels:
            if i==j or (i,j) in B or i==s or j==r:continue
            B[i,j]=rect(i,r,j,s)
    for j in labels:
        if j not in (r,s,t):B[s,j]=rect(s,r,j,t)
    for i in labels:
        if i not in (r,s,t):B[i,r]=rect(i,t,r,s)
    # Last non-tree edge, with u distinct from r,s,t.
    B[s,r]=add((1,rect(s,t,r,u)),(1,B[s,u]),(1,B[t,r]),(-1,B[t,u]))
    assert len(B)==m*(m-1)
    return B

def reconstruct(n):
    assert n>=5;L=tuple(range(n));pairs=list(permutations(L,2));probes=set()
    def H(p):
        assert len(p)==n and set(p)==set(L)
        probes.add(p);return unit(p)
    def pref(*a):return tuple(a)+tuple(x for x in L if x not in a)
    @lru_cache(None)
    def delta(a,b,c,d):return add((1,H(pref(a,b,c,d))),(-1,H(pref(b,a,c,d))))
    I0={}
    for c in L:
        B=gauge([x for x in L if x!=c],lambda a,b,d,e:add((-1,delta(a,b,c,d)),(1,delta(a,b,c,e))))
        for (a,b),z in B.items():I0[a,c,b]=z
    @lru_cache(None)
    def H1(p):return add((1,H(p)),*((-1,I0[p[i:i+3]]) for i in range(n-2)))
    @lru_cache(None)
    def d1(a,b,c):return add((1,H1(pref(a,b,c))),(-1,H1(pref(b,a,c))))
    C0=gauge(L,lambda a,b,c,d:add((-1,d1(a,b,c)),(1,d1(a,b,d))))
    @lru_cache(None)
    def H2(p):return add((1,H1(p)),*((-1,C0[p[i:i+2]]) for i in range(1,n-2)))
    # Connected bipartite graph of disjoint ordered first/last pairs.
    root=(0,pairs[0]);Q=deque([root]);end={root:{}};depth={root:0}
    while Q:
        side,p=Q.popleft()
        for q in pairs:
            v=(1-side,q)
            if v in end or set(p)&set(q):continue
            a,b=(p,q) if side==0 else (q,p)
            seat=a+tuple(x for x in L if x not in a and x not in b)+b
            end[v]=add((1,H2(seat)),(-1,end[side,p]));depth[v]=depth[side,p]+1;Q.append(v)
    assert len(end)==2*n*(n-1) and max(depth.values())<=5
    weights={}
    for p in pairs:
        weights[(-1,)+p]=end[0,p]
        weights[p+(-1,)]=add((1,end[1,p]),(-1,C0[p]))
    for p in permutations(L,3):weights[p]=add((1,I0[p]),(1,C0[p[1:]]))
    assert len(weights)==n*n*(n-1)
    return weights,probes,depth

def views(p):
    p=(-1,)+p+(-1,);return [p[i:i+3] for i in range(len(p)-2)]

def certify(n,limit=0):
    weights,probes,depth=reconstruct(n);L=tuple(range(n));maxl1=maxsupport=nonzero=0;rows=0
    maxweight=max(sum(abs(a) for a in z.values()) for z in weights.values())
    for p in permutations(L):
        r=add((1,unit(p)),*((-1,weights[v]) for v in views(p)))
        d=Counter()
        for q,a in r.items():
            for v in views(q):d[v]+=a
        assert all(x==0 for x in d.values()),(n,p,r,d)
        assert sum(r.values())==0
        l1=sum(abs(x) for x in r.values());assert l1<=10*(1+12*(n-2)+300*(n-3))
        maxl1=max(maxl1,l1);maxsupport=max(maxsupport,len(r));nonzero+=bool(r);rows+=1
        if limit and rows==limit:break
    print(n,'probes',len(probes),'rank',n*n*(n-2),'depth',max(depth.values()),'rows',rows,'nonzero',nonzero,'max support',maxsupport,'max l1',maxl1,'max weight l1',maxweight,flush=True)
    return weights,probes
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('n',nargs='+',type=int);p.add_argument('--limit',type=int,default=0);a=p.parse_args()
    for n in a.n:certify(n,a.limit)
