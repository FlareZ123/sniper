#!/usr/bin/env python3
"""Independent exact checks of the rank-two anchored partition criterion."""
from itertools import combinations
from random import Random

def order(adj, vertices):
    p = []
    while vertices:
        src = [i for i in range(len(adj)) if vertices >> i & 1 and adj[i] & vertices == vertices ^ (1 << i)]
        if len(src) != 1:
            return None
        p.append(src[0])
        vertices ^= 1 << src[0]
    return p

def directed(n, code):
    a = [0]*n
    for k,(i,j) in enumerate(combinations(range(n),2)):
        if code >> k & 1:
            a[i] |= 1 << j
        else:
            a[j] |= 1 << i
    return a

def correction(adj, X, t, kappa):
    a = adj[:]
    for i,j in combinations(range(len(a)),2):
        f = ((t>>i&1)*(X>>j&1)) ^ ((X>>i&1)*(t>>j&1)) ^ (kappa*(X>>i&1)*(X>>j&1))
        if f:
            a[i] ^= 1 << j
            a[j] ^= 1 << i
    return a

def criterion(adj,X,anchor,kappa):
    n=len(adj); R=(1<<n)-1; Y=R^X
    tx=sum((1 ^ kappa ^ (adj[anchor]>>x&1))<<x for x in range(n) if X>>x&1 and x!=anchor)
    cx=correction(adj,X,tx,kappa)
    ox,oy=order(cx,X),order(adj,Y)
    if ox is None or oy is None:
        return False
    assert ox[0]==anchor
    gap=[]
    for y in oy:
        row=[(adj[y]>>x&1)^(adj[y]>>anchor&1) for x in ox]
        if row!=sorted(row):
            return False
        gap.append(len(ox)-sum(row) if any(row) else None)
    g=[x for x in gap if x is not None]
    if g!=sorted(g):
        return False
    if g:
        first=next(i for i,x in enumerate(gap) if x is not None)
        last=max(i for i,x in enumerate(gap) if x is not None)
        if any(x is None for x in gap[first:last+1]):
            return False
    return True

def check(adj):
    n=len(adj); N=1<<n; count=0
    for X in range(1,N):
        for k in range(2):
            feasible=0
            for t in range(N):
                o=order(correction(adj,X,t,k),N-1)
                if o is not None:
                    a=next(x for x in o if X>>x&1)
                    feasible|=1<<a
            for a in range(n):
                if X>>a&1:
                    assert criterion(adj,X,a,k)==bool(feasible>>a&1),(adj,X,a,k)
                    count+=1
    return count

if __name__=='__main__':
    total=0
    for n in range(1,5):
        for code in range(1<<(n*(n-1)//2)):
            total+=check(directed(n,code))
    rng=Random(1315408)
    for n,samples in [(5,128),(6,64),(7,16)]:
        for _ in range(samples):
            total+=check(directed(n,rng.getrandbits(n*(n-1)//2)))
    print('PASS anchored partition criterion',total,'exact cases')
