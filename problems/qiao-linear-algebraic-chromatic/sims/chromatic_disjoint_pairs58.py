#!/usr/bin/env python3
"""Exact regression of the common-orthogonal quotient and disjoint-pair formula.

Uses the RREF enumerator and Boolean edge-mask transform in the companion
script. Enumerates all graph masks and all disjoint pairs, then compares
against the Mobius formula using counts of TI spaces by exact support and
independent enumeration of the smaller quotient graphical space.
"""
from itertools import combinations
from functools import lru_cache
from chromatic_two_colour58 import rref_spaces, allowable, rank


@lru_cache(None)
def space_data(n,q):
    edges=list(combinations(range(n),2))
    result=[]
    for k in range(n+1):
        data=[]
        for A in rref_spaces(n,k,q):
            support=sum(1<<j for j in range(n) if any(row[j] for row in A))
            data.append((A,allowable(A,edges,q),support))
        result.append(data)
    return edges,result


def zeta(a,m):
    for b in range(m):
        for i in range(len(a)):
            if not (i>>b&1):
                a[i]+=a[i|(1<<b)]


@lru_cache(None)
def ti(n,q,mask):
    _,ss=space_data(n,q)
    return tuple(sum((allow & mask)==mask for _,allow,_ in data) for data in ss)


def quotient(n,edges,mask,support,w):
    adj=[0]*n
    for bit,(i,j) in enumerate(edges):
        if mask>>bit&1:
            adj[i]|=1<<j; adj[j]|=1<<i
    ext=0
    for i in range(n):
        if support>>i&1:
            ext|=adj[i]
    remaining=support
    c=0
    while remaining:
        todo=remaining & -remaining
        remaining^=todo
        c+=1
        while todo:
            i=(todo & -todo).bit_length()-1
            todo^=1<<i
            new=adj[i]&remaining
            remaining^=new; todo|=new
    assert c>=w
    outside=[i for i in range(n) if not ((support|ext)>>i&1)]
    v=len(outside)+c-w
    qm=0
    for bit,(i,j) in enumerate(combinations(range(v),2)):
        if j<len(outside) and adj[outside[i]]>>outside[j]&1:
            qm|=1<<bit
    return v,qm


def test(n,q):
    edges,ss=space_data(n,q)
    m=len(edges); size=1<<m
    dims=[(a,b) for a in range(n+1) for b in range(n+1-a)]
    actual={}
    for a,b in dims:
        counts=[0]*size
        for A,am,_ in ss[a]:
            for B,bm,_ in ss[b]:
                if rank(A+B,q,n)==a+b:
                    counts[am & bm]+=1
        zeta(counts,m); actual[a,b]=counts
    for mask in range(size):
        # TI support counts: independent direct enumeration for this graph.
        expected=dict.fromkeys(dims,0)
        for w,data in enumerate(ss):
            supports={}
            for _,allow,s in data:
                if (allow&mask)==mask:
                    supports[s]=supports.get(s,0)+1
            for s,mult in supports.items():
                v,qm=quotient(n,edges,mask,s,w)
                counts=ti(v,q,qm)
                factor=mult*(-1)**w*q**(w*(w-1)//2)
                for a,b in dims:
                    if w<=min(a,b) and max(a,b)-w<=v:
                        expected[a,b]+=factor*counts[a-w]*counts[b-w]
        for a,b in dims:
            assert actual[a,b][mask]==expected[a,b],(q,n,mask,a,b,actual[a,b][mask],expected[a,b])
    print(f'q={q}, n={n}: {size*len(dims)} pair-count comparisons: PASS',flush=True)
    return size*len(dims)

if __name__=='__main__':
    total=sum(test(n,q) for q,maxn in [(2,5),(3,4),(5,3)] for n in range(maxn+1))
    print(f'Total {total} disjoint-pair comparisons: PASS')
