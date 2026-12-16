#!/usr/bin/env python3
"""Exact finite diagnostics for the two-cap ladder G_t; no inference to general t."""
from collections import deque
from itertools import combinations

def graph(t):
    k = t - 2
    assert k >= 1
    V = [(i,s) for i in range(k+1) for s in (-1,0,1)]
    u, v = ("cap",0), ("cap",1)
    V += [u,v]
    E = {a:set() for a in V}
    def add(a,b):
        E[a].add(b); E[b].add(a)
    for i in range(k+1):
        for s in (-1,1):
            add((i,0),(i,s))
        if i < k:
            for s in (-1,0,1):
                add((i,s),(i+1,s))
    for s in (-1,1):
        add(u,(0,s)); add(v,(k,s))
    return V,E,u,v

def distances(V,E):
    D = {}
    for a in V:
        d={a:0}; q=deque([a])
        while q:
            b=q.popleft()
            for c in E[b]:
                if c not in d:
                    d[c]=d[b]+1; q.append(c)
        assert len(d)==len(V)
        D[a]=d
    return D

def interval(D,a,b,c):
    return D[a][c]+D[c][b]==D[a][b]

def medians(V,D,o,a,b):
    return [c for c in V if interval(D,o,a,c)
            and interval(D,o,b,c) and interval(D,a,b,c)]

def run(T=24):
    roots=pairs=0
    for t in range(3,T+1):
        V,E,u,v=graph(t); D=distances(V,E)
        assert len(V)==3*t-1 and D[u][v]==t
        assert all(len(E[a]&E[b])<=2 for a,b in combinations(V,2))
        for r in range(t-1):
            o=(r,0)
            for a,b in combinations(V,2):
                M=medians(V,D,o,a,b)
                if {a,b}=={u,v}:
                    assert set(M)=={(r,-1),(r,1)}
                else:
                    assert len(M)==1, (t,o,a,b,M)
                pairs+=1
            roots+=1
        if t==3:
            # A punctured cube on seven vertices has 9 edges. In this
            # 8-vertex graph every 7-set is obtained by deleting one vertex.
            candidates=[]
            for a in V:
                S=set(V)-{a}
                e=sum(len(E[b]&S) for b in S)//2
                if e==9:
                    candidates.append(a)
                    assert any(interval(D,b,c,a) for b,c in combinations(S,2))
            assert len(candidates)==2
    print(f"PASS: t=3..{T}, {roots} central roots, {pairs} distinct pairs; "
          "K2,3-free and unique bad pair at distance t; t=3 convex obstruction sharpness")

if __name__=="__main__":
    run()
