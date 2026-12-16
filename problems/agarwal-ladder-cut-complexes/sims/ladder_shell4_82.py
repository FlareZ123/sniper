#!/usr/bin/env python3
"""Explicit all-n shelling rule from Agent82's proof. Independent BFS oracle."""
from itertools import combinations
import argparse

def bits(S):
    while S:
        x=S&-S; yield x.bit_length()-1; S^=x

def graph(n,t):
    A=[0]*(2*n)
    def e(u,v): A[u]|=1<<v; A[v]|=1<<u
    for i in range(n):
        e(2*i,2*i+1)
        for a in range(2): e(2*i+a,2*((i+1)%n)+(a^(t if i==n-1 else 0)))
    return A

def connected(D,A):
    if not D:return True
    v=D&-D;D^=v;f=v
    while f:
        u=f&-f;f^=u;y=D&A[u.bit_length()-1];f|=y;D^=y
    return not D

def mask(*xs):return sum(1<<x for x in xs)

def shelling(n,t):
    assert n>=5 and t in (0,1)
    N=2*n;A=graph(n,t)
    r,a,b,p=0,1,2,3
    c,q=2*(n-1)+t,2*(n-1)+(1^t)
    Eplus=mask(a,b,c,p);Eminus=mask(a,b,c,q);B0=mask(b,p,c,q)
    exceptions=(B0,Eplus,Eminus)
    DS=[mask(*s) for s in combinations(range(N),4) if not connected(mask(*s),A)]
    assert all(e in DS for e in exceptions)
    def key(D):
        w=min(bits(D));T=D^(1<<w);W=A[w]&T;nr=W.bit_count()
        square= int(w==r and nr==2 and bool(W&(1<<a)))
        return (w,nr,square,tuple(bits(T)))
    order=sorted((D for D in DS if D not in exceptions),key=key)+list(exceptions)
    assert set(order)==set(DS) and len(order)==len(DS)
    return order,A

def check(n,t):
    order,A=shelling(n,t);N=2*n;U=(1<<N)-1
    # R is set of potential earlier added vertices in complementary coordinates.
    # Earlier A must contain at least one vertex of R; a bitset intersection
    # detects all earlier counterexamples without O(facets^2) explicit pairs.
    earlier=set();contains=[0]*N;prev=0;exchanges=0
    for j,D in enumerate(order):
        R=0
        for y in bits(U^D):
            if any(D^(1<<x)^(1<<y) in earlier for x in bits(D)):
                R|=1<<y
        bad=prev
        for y in bits(R):bad &= ~contains[y]
        if bad:
            i=(bad&-bad).bit_length()-1
            raise AssertionError((n,t,i,j,tuple(bits(order[i])),tuple(bits(D)),tuple(bits(R))))
        exchanges+=R.bit_count()
        earlier.add(D)
        for x in bits(D):contains[x]|=1<<j
        prev|=1<<j
    return len(order),exchanges

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-n',type=int,default=16);a=p.parse_args()
    total=0
    for n in range(5,a.max_n+1):
        for t in (0,1):
            f,e=check(n,t);total+=f;print(n,t,f,e,flush=True)
    print('PASS',total,'facets')
