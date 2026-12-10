#!/usr/bin/env python3
"""Exact threshold basis for a binary incidence matrix plus extra rows.
Goemans--Ramakrishnan pair-pinned mincut collection; all arithmetic integral.
Finite tests compare entire short-word spans, not just threshold values.
"""
from collections import deque
from itertools import product
import random


def basis(words):
    p = {}
    for w in words:
        x = w
        while x:
            j = x.bit_length() - 1
            if j in p:
                x ^= p[j]
            else:
                p[j] = x
                break
    return p


def reduces(w, p):
    while w:
        j = w.bit_length()-1
        if j not in p:
            return False
        w ^= p[j]
    return True


def mincut(n, edges, pins):
    """Inclusion-minimal source side of minimum ordinary cut with pins.
    Integer capacities; Edmonds--Karp (polynomial), parallel edges combined.
    Labels are 0/1; source side has label 1.
    """
    s,t = n,n+1
    adj = [dict() for _ in range(n+2)]
    def arc(u,v,c):
        adj[u][v] = adj[u].get(v,0)+c
        if u not in adj[v]: adj[v][u] = 0
    for u,v in edges:
        if u != v:
            arc(u,v,1); arc(v,u,1)
    cap = len(edges)+1
    for v,b in pins.items():
        if b: arc(s,v,cap)
        else: arc(v,t,cap)
    while True:
        pred={s:None}; Q=deque([s])
        while Q and t not in pred:
            u=Q.popleft()
            for v,c in adj[u].items():
                if c>0 and v not in pred:
                    pred[v]=u; Q.append(v)
        if t not in pred:
            S=sum(1<<v for v in pred if v<n)
            assert all(((S>>v)&1)==b for v,b in pins.items())
            return S, sum(((S>>u)^(S>>v))&1 for u,v in edges)
        v=t; flow=cap
        while v!=s:
            u=pred[v]; flow=min(flow,adj[u][v]); v=u
        v=t
        while v!=s:
            u=pred[v]; adj[u][v]-=flow; adj[v][u]+=flow; v=u


def failed(n, edges, x):
    return [i for i,(u,v,b) in enumerate(edges) if (((x>>u)^(x>>v))&1)!=b]


def word(n, edges, x):
    return sum(1<<i for i in failed(n,edges,x))


def split(n, edges, x):
    bad = set(failed(n,edges,x))
    return [(u,v) for i,(u,v,b) in enumerate(edges) if i not in bad], [(edges[i][0],edges[i][1]) for i in sorted(bad)]


def pin_patterns(B):
    V=sorted(set(v for e in B for v in e))
    for z in product((0,1),repeat=len(V)):
        pins=dict(zip(V,z))
        yield pins,sum(pins[u]==pins[v] for u,v in B)


def feasible(n,edges,k):
    """Iterative compression by pinning endpoints of <=k+1 bad edges."""
    x=0
    for j in range(1,len(edges)+1):
        E=edges[:j]
        if len(failed(n,E,x))<=k: continue
        G,B=split(n,E,x)
        assert len(B)==k+1
        for pins,badcost in pin_patterns(B):
            if badcost>k: continue
            z,cost=mincut(n,G,pins)
            if badcost+cost<=k:
                x ^= z
                assert len(failed(n,E,x))<=k
                break
        else:
            return None
    return x


def collect(n,edges,k,seed=None):
    """When a seed has <=k failures, collect a span-generating family
    of all short words. With seed supplied and k=None, collect all
    bottleneck-filtration generators without a cutoff.
    """
    x=feasible(n,edges,k) if seed is None else seed
    if x is None: return set()
    G,B=split(n,edges,x)
    out=set()
    for pins,badcost in pin_patterns(B):
        if k is not None and badcost>k: continue
        F=[v for v in range(n) if v not in pins]
        A=sum(1<<v for v,b in pins.items() if b)
        Z=[A,A+sum(1<<v for v in F),mincut(n,G,pins)[0]]
        for u in F:
            for v in F:
                if u==v: continue
                P={**pins,u:1,v:0}
                Z.append(mincut(n,G,P)[0])
        for z in Z:
            w=word(n,edges,x^z)
            if k is None or w.bit_count()<=k: out.add(w)
    return out


def augmented(n,uv,extra,k):
    """Column j is incidence of uv[j] plus bits extra[j] in l extra rows."""
    m=len(uv)
    l=max(extra,default=0).bit_length()
    out=set()
    for a in range(1<<l):
        E=[(u,v,(a&b).bit_count()&1) for (u,v),b in zip(uv,extra)]
        out.update(collect(n,E,k))
    return out


def literal(n,edges):
    return set(word(n,edges,x) for x in range(1<<n))


def verify_span(A,B):
    p=basis(A); q=basis(B)
    assert len(p)==len(q) and all(reduces(w,p) for w in B) and all(reduces(w,q) for w in A)


def filtration(A,B,m):
    for k in range(m+1):
        verify_span([w for w in A if w.bit_count()<=k],[w for w in B if w.bit_count()<=k])


def main():
    rng=random.Random(310251)
    cases=0; thresholds=0; maxcalls=0
    for _ in range(400):
        n=rng.randrange(1,8); m=rng.randrange(0,13)
        E=[(rng.randrange(n),rng.randrange(n),rng.randrange(2)) for _ in range(m)]
        L=literal(n,E); opt=min(w.bit_count() for w in L)
        s=feasible(n,E,opt)
        assert s is not None and word(n,E,s).bit_count()==opt
        if opt: assert feasible(n,E,opt-1) is None
        Q=collect(n,E,None,seed=s)
        assert Q<=L
        filtration(Q,L,m)
        k=rng.randrange(m+1)
        A=collect(n,E,k)
        verify_span(A,[w for w in L if w.bit_count()<=k])
        cases+=1; thresholds+=m+2
    print('PASS signed systems:',cases,'; exact span thresholds:',thresholds,'(loops and multiplicities included)')
    count=0
    for _ in range(160):
        n=rng.randrange(1,7); m=rng.randrange(0,10); l=rng.randrange(4)
        uv=[(rng.randrange(n),rng.randrange(n)) for _ in range(m)]
        extra=[rng.randrange(1<<l) for _ in range(m)]
        k=rng.randrange(m+1)
        L=set()
        for a in range(1<<l):
            L.update(literal(n,[(u,v,(a&b).bit_count()&1) for (u,v),b in zip(uv,extra)]))
        C=augmented(n,uv,extra,k)
        verify_span(C,[w for w in L if w.bit_count()<=k]); count+=1
    print('PASS augmented incidence:',count,'random exact threshold spans, <=3 extra rows')

if __name__=='__main__':
    main()
