#!/usr/bin/env python3
"""Exact small instances of the weighted flag-no-square construction.
No external libraries. The arbitrary-rank existence theorem is not a finite scan.
"""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter
from math import prod

def cliques(adj):
    def visit(C, rest):
        yield C
        while rest:
            v=min(rest); rest=rest-{v}
            yield from visit(C|{v}, rest & adj[v])
    yield from visit(frozenset(), set(range(len(adj))))

def graph(n, edges):
    a=[set() for _ in range(n)]
    for u,v in edges:
        a[u].add(v); a[v].add(u)
    return a

def maxima(faces, adj):
    return {f for f in faces if not any(all(v in adj[u] for u in f) for v in set(range(len(adj)))-f)}

def cycle(n=6):
    return [i%2 for i in range(n)], {tuple(sorted((i,(i+1)%n))) for i in range(n)}

def torus(n=6):
    V=[(x,y) for x in range(n) for y in range(n)]; idx={v:i for i,v in enumerate(V)}
    edge=set()
    for x,y in V:
        for dx,dy in [(1,0),(0,1),(1,1)]:
            edge.add(tuple(sorted((idx[x,y],idx[(x+dx)%n,(y+dy)%n]))))
    return [(x+y)%3 for x,y in V], edge

def check(base, weights, fresh):
    col, edges=base; m=len(weights); n=len(col); g=graph(n,edges)
    assert all(col[u]!=col[v] for u,v in edges)
    for u,v in combinations(range(n),2):
        if v not in g[u]:
            assert all(y in g[x] for x,y in combinations(g[u]&g[v],2))
    chambers=maxima(list(cliques(g)),g)
    assert all(len(U)==m for U in chambers)
    panels=Counter(U-{v} for U in chambers for v in U)
    assert set(panels.values())=={2}
    X=set(range(2*n)); D=set(range(2*n,2*n+m+len(fresh))); marks={}
    adj=graph(2*n,[(2*u+b,2*v+c) for u,v in edges for b in range(2) for c in range(2)])
    for P in panels:
        u,v=[next(iter(U-P)) for U in chambers if P<=U]
        assert col[u]==col[v]
        for b in range(2):
            a,c=2*u+b,2*v+1-b
            marks[frozenset((a,c))]=col[u]
            adj[a].add(c); adj[c].add(a)
    atom=[(1-weights[col[v//2]])/2 for v in range(2*n)]+list(weights)+list(fresh)
    old=[frozenset((u,v)) for u,v in combinations(X,2) if v not in adj[u]]
    old += [p|{2*n+i} for p,i in marks.items()]
    assert all(sum(atom[v] for v in R)<=1 for R in old)
    pure=set(); mixed=[set() for _ in range(m)]; oldmins=set(); newmins=set()
    # Direct private-row test on every candidate complement clique; no presumed
    # maximal-facet structure used in finding the old/new minima.
    oldmask=[sum(1<<v for v in R) for R in old]
    newmask=oldmask+[sum(1<<v for v in D)]
    def minimal(T, rows):
        z=sum(1<<v for v in T); private=0
        for R in rows:
            h=z&R
            if not h: return False
            if h&(h-1)==0: private|=h
        return private==z
    for Q in cliques(adj):
        I={2*n+i for p,i in marks.items() if p<=Q}
        T=frozenset((X-Q)|I)
        if minimal(T,oldmask):
            oldmins.add(T)
            if not I: pure.add(Q)
            else:
                assert len(I)==1
                mixed[next(iter(I))-2*n].add(Q)
        for N in ([T] if I else [T|{v} for v in D]):
            if minimal(N,newmask): newmins.add(N)
    assert len(pure)==len(chambers)*2**m
    assert all(len(Q)==m for Q in pure)
    assert all(len(M)==len(pure)//2 and all(len(Q)==m+1 for Q in M) for M in mixed)
    for U in pure:
        assert all(sum(U<Q for Q in M)==1 for M in mixed)
    if n==6:
        # Literal enumeration without even the complement-clique restriction.
        for rows, got in [(oldmask,oldmins),(newmask,newmins)]:
            upper=2*n+m+len(fresh)
            if rows is oldmask: upper=2*n+m
            brute={frozenset(i for i in range(upper) if mask>>i&1)
                   for mask in range(1<<upper)
                   if minimal([i for i in range(upper) if mask>>i&1],rows)}
            assert brute==got
    def W(minima): return sum(prod(atom[v] for v in T) for T in minima)
    L=sum(w/(1-w) for w in weights); e=sum(fresh)
    assert W(newmins)/W(oldmins)==(L+e)/(1+L)
    return len(pure),[len(M) for M in mixed],len(old),len(oldmins),len(newmins)

if __name__=='__main__':
    for base,w,e in [(cycle(),[F(1,5),F(2,7)],[F(1,11)]),
                     (cycle(),[F(2,9),F(7,9)],[]),
                     (torus(),[F(1,8),F(2,9),F(3,10)],[F(1,13)])]:
        print('PASS',w,e,check(base,w,e))
