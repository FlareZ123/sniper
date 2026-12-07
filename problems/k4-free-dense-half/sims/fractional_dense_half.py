#!/usr/bin/env python3
"""Exact weighted fractional dense-half solver; no numerical acceptance.

Input a simple graph as vertex count, unordered edges, positive rational weights
(default equal). Output the minimum over fractional balanced cuts and a witness.
The theorem in fractional-cut-agent90.md reduces candidates to <=3 split classes.
"""
from fractions import Fraction as F
from itertools import combinations


def optimum(n, edges, weights=None, max_splits=3):
    edges = tuple(sorted(tuple(sorted(e)) for e in edges))
    assert len(set(edges)) == len(edges) and all(0 <= i < j < n for i,j in edges)
    assert n > 0 and max_splits in (1,2,3)
    w = tuple(map(F,weights)) if weights is not None else (F(1,n),)*n
    assert len(w)==n and min(w)>0 and sum(w)==1
    adj = [set() for _ in w]
    for i,j in edges:
        adj[i].add(j); adj[j].add(i)
    d = [sum((w[j] for j in adj[i]), F(0)) for i in range(n)]
    total = sum((w[i]*w[j] for i,j in edges), F(0))
    best = None; witness = None
    V = set(range(n))

    # Enumerate sets of full A vertices disjoint from the split support.
    # S may be empty; its exact internal cost and degree mass are accumulated.
    def subsets(vertices):
        vertices = tuple(vertices)
        def rec(k,S,mass,degree,h):
            if mass > F(1,2): return
            if k == len(vertices):
                yield S,mass,degree,h
                return
            i = vertices[k]
            yield from rec(k+1,S,mass,degree,h)
            gain = w[i]*sum((w[j] for j in S if j in adj[i]),F(0))
            yield from rec(k+1,S+(i,),mass+w[i],degree+d[i]*w[i],h+gain)
        yield from rec(0,(),F(0),F(0),F(0))

    def accept(S,J,x,hs,ds):
        nonlocal best,witness
        if any(not 0 <= t <= w[i] for i,t in zip(J,x)):return
        assert sum((w[i] for i in S),F(0))+sum(x)==F(1,2)
        a=hs+sum((t*sum((w[j] for j in S if j in adj[i]),F(0)) for i,t in zip(J,x)),F(0))
        a+=sum((x[k]*x[l] for k,l in combinations(range(len(J)),2) if J[l] in adj[J[k]]),F(0))
        b=a+total-ds-sum((d[i]*t for i,t in zip(J,x)),F(0))
        val=max(a,b)
        if best is None or val<best:
            y=[F(0)]*n
            for i in S:y[i]=w[i]
            for i,t in zip(J,x):y[i]=t
            best,witness=val,tuple(y)

    # No or one split: every mass-polytope vertex.
    for S,m,ds,hs in subsets(range(n)):
        s=F(1,2)-m
        if s==0:accept(S,(),(),hs,ds)
        else:
            for i in V.difference(S):
                if s<=w[i]:accept(S,(i,),(s,),hs,ds)
    # Two split: equality hyperplane and mass determine a unique point.
    if max_splits>=2:
        for i,j in combinations(range(n),2):
            if d[i]==d[j]:continue
            for S,m,ds,hs in subsets(V-{i,j}):
                s=F(1,2)-m
                if not 0<s<w[i]+w[j]:continue
                z=(total-ds-d[j]*s)/(d[i]-d[j])
                if 0<z<w[i] and 0<s-z<w[j]:accept(S,(i,j),(z,s-z),hs,ds)
    # Three split: only a single edge between extreme-degree vertices.
    # Equality parameter t=x_i; x_j=u-v*t, x_k=s-u+(v-1)*t.
    if max_splits>=3:
        for triple in combinations(range(n),3):
            i,j,k=sorted(triple,key=lambda l:d[l])
            if not d[i]<d[j]<d[k] or k not in adj[i] or j in adj[i] or k in adj[j]:continue
            v=(d[k]-d[i])/(d[k]-d[j])
            for S,m,ds,hs in subsets(V-{i,j,k}):
                s=F(1,2)-m
                if not 0<s<w[i]+w[j]+w[k]:continue
                u=(d[k]*s-(total-ds))/(d[k]-d[j])
                li,lj,lk=(sum((w[l] for l in S if l in adj[a]),F(0)) for a in (i,j,k))
                B=li-v*lj+(v-1)*lk+s-u
                t=-B/(2*(v-1))
                x=(t,u-v*t,s-u+(v-1)*t)
                if all(0<z<w[a] for a,z in zip((i,j,k),x)):
                    accept(S,(i,j,k),x,hs,ds)
    assert best is not None
    # Independent recomputation of the attained value.
    assert sum(witness)==F(1,2)
    assert best==max(sum((witness[i]*witness[j] for i,j in edges),F(0)),
                     sum(((w[i]-witness[i])*(w[j]-witness[j]) for i,j in edges),F(0)))
    return best,witness


def brute_grid(n,edges,weights,denom):
    """Independent exact grid optimum, useful as an upper-bound check."""
    from itertools import product
    W=tuple(int(a*denom) for a in weights)
    assert all(F(a,denom)==b for a,b in zip(W,weights)) and denom%2==0
    best=None
    for x in product(*(range(a+1) for a in W)):
        if sum(x)!=denom//2:continue
        a=sum(x[i]*x[j] for i,j in edges)
        b=sum((W[i]-x[i])*(W[j]-x[j]) for i,j in edges)
        v=max(a,b)
        if best is None or v<best:best=v
    return F(best,denom**2)


def selftest():
    # Exact C5-wheel construction at the source extremal masses.
    wheel=[(i,(i+1)%5) for i in range(5)]+[(i,5) for i in range(5)]
    assert optimum(6,wheel,[F(5,57)]*5+[F(32,57)])[0]==F(425,6498)
    # K4-free witness showing three split classes can be essential.
    es=[(0,2),(0,3),(0,4),(1,2),(1,4),(2,4)]
    ws=[F(a,59) for a in (4,7,17,14,17)]
    v,x=optimum(5,es,ws)
    v2,_=optimum(5,es,ws,2)
    assert v==F(215,6962) and v2==F(3281,104430) and v<v2
    assert sum(0<a<b for a,b in zip(x,ws))==3
    strict_witness=x
    # Deterministic small graphs: exact grid upper checks.
    import random
    rng=random.Random(90)
    tests=0
    for n in range(2,7):
        pairs=list(combinations(range(n),2))
        masks=range(1<<len(pairs)) if n<=4 else [rng.randrange(1<<len(pairs)) for _ in range(100)]
        for mask in masks:
            edges=[e for k,e in enumerate(pairs) if mask>>k&1]
            ws=[rng.randint(1,4) for _ in range(n)]
            w=[F(a,sum(ws)) for a in ws]
            val,x=optimum(n,edges,w)
            den=2*sum(ws)
            gv=brute_grid(n,edges,w,den)
            assert val<=gv
            tests+=1
    print('PASS',tests,'small weighted graph/grid cases; exact source wheel')
    print('K4-free three-split strict example:',v,v2,strict_witness)

if __name__=='__main__':selftest()
