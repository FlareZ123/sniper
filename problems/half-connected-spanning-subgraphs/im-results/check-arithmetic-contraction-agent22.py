#!/usr/bin/env python3
"""Exact regression of the independent-neighborhood contraction sandwich.
Analytic Matveev and multiscale arguments are proved separately.
"""
from fractions import Fraction as Q
from itertools import combinations
from random import Random

def reliability(n,edges):
    # Distinct list entries are independent edges; loops and multiplicity allowed.
    a=[1]*(1<<n); c=[0]*(1<<n)
    for mask in range(1,1<<n):
        a[mask]=1<<sum((mask>>u&1) and (mask>>v&1) for u,v in edges)
        root=mask&-mask
        c[mask]=a[mask]
        x=(mask-1)&mask
        while x:
            if x&root:c[mask]-=c[x]*a[mask^x]
            x=(x-1)&mask
    return Q(c[-1],1<<len(edges))

def check(d,core,neigh,J):
    r=len(neigh); parent=list(range(d))
    def root(i):
        while i!=parent[i]:i=parent[i]
        return i
    for j in J:
        u=neigh[j][0]
        for v in neigh[j][1:]:parent[root(v)]=root(u)
    blocks={}
    for i in range(d):blocks.setdefault(root(i),[]).append(i)
    blocklist=list(blocks.values())
    ren={v:i for i,B in enumerate(blocklist) for v in B}
    edges=list(core)+[(v,d+j) for j,N in enumerate(neigh) for v in N]
    R=reliability(d+r,edges)
    K=[(ren[u],ren[v]) for u,v in core]
    nK=len(blocklist)
    for j,N in enumerate(neigh):
        if j in J:continue
        K += [(ren[v],nK) for v in N]
        nK+=1
    A=Q(1)
    for j in J:A*=1-Q(1,1<<len(neigh[j]))
    P=A*reliability(nK,K)
    cuts=[]
    for B in blocklist:
        for s in range(1,1<<(len(B)-1)):
            S={B[i+1] for i in range(len(B)-1) if s>>i&1}
            T=set(B)-S
            cuts.append(sum(bool(set(neigh[j])&S) and bool(set(neigh[j])&T) for j in J))
    assert cuts and min(cuts)>=1
    assert 0<=P-R<=sum(Q(1,1<<q) for q in cuts)
    assert P-R<=Q(1<<d,1<<(min(cuts)+1))
    if R==Q(1,2):assert P>R
    return R==Q(1,2)

if __name__=='__main__':
    rng=Random(221130);hits=0
    for t in range(500):
        d=rng.randrange(2,6);r=rng.randrange(1,6)
        core=[e for e in combinations(range(d),2) if rng.randrange(2)]
        neigh=[tuple(sorted(rng.sample(range(d),rng.randrange(2,d+1)))) for _ in range(r)]
        J={j for j in range(r) if rng.randrange(2)} or {rng.randrange(r)}
        hits+=check(d,core,neigh,J)
    print('500 exact heterogeneous-contraction sandwiches passed; half-connected cases:',hits)
