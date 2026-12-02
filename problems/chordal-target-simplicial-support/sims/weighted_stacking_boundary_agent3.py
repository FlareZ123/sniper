#!/usr/bin/env python3
"""Exact arithmetic diagnostics for weighted-demand stacking and sharp gap family.
Python 3 standard library only. See weighted-stacking-boundary-agent3.md.
"""
from fractions import Fraction
from heapq import heappop, heappush
import random


def distances(adj):
    n = len(adj)
    ds = []
    for r in range(n):
        d = [None] * n
        d[r] = 1
        heap = [(1, r)]
        while heap:
            h, u = heappop(heap)
            if h != d[u]:
                continue
            for v, c in adj[u].items():
                x = h * c
                if d[v] is None or x < d[v]:
                    d[v] = x
                    heappush(heap, (x, v))
        assert all(x is not None for x in d)
        ds.append(d)
    return ds


def private_tree(adj, ds, F, w):
    n = len(adj)
    h = [min(ds[f][v] for f in F) for v in range(n)]
    R = {f for f in F if ds[f][w] == h[w]}
    pred = [[] for _ in range(n)]
    for u in range(n):
        for v, c in adj[u].items():
            if h[u] * c == h[v]:
                pred[v].append(u)

    def paths(roots, z):
        if z in roots:
            assert roots == {z}
            return z, [[z]]
        cover = {u: {f for f in roots if ds[f][u] == h[u]}
                 for u in pred[z]}
        cover = {u: s for u, s in cover.items() if s}
        selected = sorted(cover)
        assert set().union(*(cover[u] for u in selected)) == roots
        for u in selected[:]:
            others = [v for v in selected if v != u]
            if set().union(*(cover[v] for v in others)) == roots:
                selected.remove(u)
        p = selected[0]
        private = roots - set().union(*(cover[u] for u in selected if u != p))
        g, out = paths(private, p)
        out = [path + [z] for path in out]
        for f in sorted(roots-private):
            u = next(u for u in selected if u != p and f in cover[u])
            path = [u]
            while path[-1] != f:
                path.append(next(x for x in pred[path[-1]] if ds[f][x] == h[x]))
            out.append(path[::-1] + [z])
        return g, out

    g, pp = paths(R, w)
    # Keep the entire private path even if weighted arcs skip vertices.
    P = next(p for p in pp if p[0] == g)
    parent = dict(zip(P, P[1:]))
    for p in pp:
        for u, v in zip(p, p[1:]):
            parent.setdefault(u, v)
    T = set(parent) | {w}
    assert all((ds[g][v] == h[v]) == (v in P) for v in T)
    assert all(ds[f][v] > h[v] for f in F-R for v in T)
    assert all(h[u] * adj[u][v] == h[v] for u, v in parent.items())
    return h, R, g, parent, T, P


def demand_bound(adj, ds):
    n = len(adj)
    D = []
    for v in range(n):
        gap = min(Fraction(ds[f][v], ds[g][v])-1
                  for f in range(n) for g in range(n) if ds[f][v] > ds[g][v])
        x = Fraction(max(adj[v].values())-1, 1) / gap
        D.append(max(1, (x.numerator + x.denominator - 1)//x.denominator))
    return D


def cover(adj, ds, D, initial):
    n = len(adj)
    W = [sum(d*x for d,x in zip(D,row)) for row in ds]
    C = list(initial)
    actual = list(initial)
    def potential(C, F):
        return sum(C[v]*min(ds[f][v] for f in F) for v in range(n))
    steps = deliveries = removals = ties = 0
    while any(C[v] < D[v] for v in range(n)):
        F = {v for v in range(n) if C[v] > D[v]}
        assert F
        oldV = potential(C,F)
        assert oldV >= max(W[f] for f in F)
        w = min((v for v in range(n) if C[v] < D[v]),
                key=lambda v:(min(ds[f][v] for f in F),v))
        h,R,g,parent,T,P = private_tree(adj,ds,F,w)
        steps += 1
        ties += len(R)>1
        children = {v:[] for v in T}
        for u,v in parent.items():
            children[v].append(u)
        S = {v:C[v]-D[v] if v in R else 0 for v in T}
        b = dict(S)
        out = {}
        for v in sorted(T-{w},key=lambda v:(h[v],v)):
            c = adj[v][parent[v]]
            out[v],b[v] = divmod(b[v],c)
            b[parent[v]] += out[v]
        assert sum(S.values()) == sum(b[v]*h[v] for v in T)
        if b[w]:
            amount = min(b[w],D[w]-C[w])
            flow = {}
            def request(v,k):
                left = max(0,k-S[v])
                for u in children[v]:
                    t = min(left,out[u])
                    if t:
                        flow[u]=t
                        request(u,t*adj[u][v])
                    left -= t
                assert left == 0
            request(w,amount)
            old = list(C)
            for v in sorted(flow,key=lambda v:(h[v],v)):
                u = parent[v]
                t = flow[v]
                c = adj[v][u]
                assert C[v]>=c*t and actual[v]>=c*t
                C[v]-=c*t;C[u]+=t
                actual[v]-=c*t;actual[u]+=t
            assert C[w]==old[w]+amount
            assert all(C[v]==old[v] for v in range(n) if v not in R|{w})
            assert all(D[v]<=C[v]<=old[v] for v in R)
            assert potential(C,F)==oldV
            deliveries += 1
        else:
            B = sum((adj[v][parent[v]]-1)*h[v] for v in T-{w})
            assert sum(S.values())<=B
            assert R!=F
            for f in R:C[f]=D[f]
            assert potential(C,F-R)>=oldV
            removals += 1
        assert all(actual[v]>=C[v] for v in range(n))
        newF={v for v in range(n) if C[v]>D[v]}
        if newF:assert newF<=F and potential(C,newF)>=oldV
        else:assert all(C[v]>=D[v] for v in range(n))
    assert all(actual[v]>=D[v] for v in range(n))
    assert steps<=3*n
    return steps,deliveries,removals,ties


def gap_family(m,q):
    assert m>=2 and q>=2
    # Vertices r_1..r_m, t_1..t_m, z, w, as integer indices.
    L=5*m+2
    M=q**L
    c=[q**(2*m+i) for i in range(1,m+1)] + \
      [q**(L-2*m-i) for i in range(1,m+1)] + [q**m,q]
    n=2*m+2
    z,w=2*m,2*m+1
    # Unit intervals with centres i/(4(m+1)), 1+i/(4(m+1)), 1/2, 2.
    coords=[Fraction(i,4*(m+1)) for i in range(1,m+1)] + \
      [1+Fraction(i,4*(m+1)) for i in range(1,m+1)] + [Fraction(1,2),Fraction(2)]
    adj=[{} for _ in range(n)]
    for u in range(n):
        for v in range(n):
            if u!=v and abs(coords[u]-coords[v])<=1:
                adj[u][v]=c[u]
    for i in range(m):
        assert set(adj[i])==(set(range(m))-{i})|set(range(m,m+i+1))|{z}
        assert set(adj[m+i])==(set(range(m,2*m))-{m+i})|set(range(i,m))|{z,w}
    assert set(adj[z])==set(range(2*m)) and set(adj[w])==set(range(m,2*m))
    ds=distances(adj)
    for i in range(m):
        assert ds[i][w]==M
        for j in range(m):
            assert ds[i][m+j]==c[i]*(1 if i>=j else c[z])
    W=list(map(sum,ds))
    assert max(W[:m])>=M
    assert max(W)<=M+1+2*m*q**(4*m)
    if q>=4:assert max(W)==max(W[:m])
    C=[M-M//q]*m+[0]*(m+2)
    for j in range(m,2*m):
        x=sum(Fraction(C[i],ds[i][j]*c[j]) for i in range(m))
        assert x==1-Fraction(1,q**m) and x<1
    return Fraction(sum(C)+1,max(W)),Fraction(sum(C)+1,max(W[:m]))


def main():
    rng=random.Random(1796192774)
    totals=[0]*4
    count=0
    for mode in ('powers','general'):
        for k in range(120):
            n=rng.randrange(2,11)
            adj=[{} for _ in range(n)]
            q=rng.randrange(2,5)
            def cost():return q**rng.randrange(1,4) if mode=='powers' else rng.randrange(2,10)
            for u in range(n):
                adj[u][(u+1)%n]=cost() # strongly connected directed cycle
                for v in range(n):
                    if u!=v and rng.random()<.30:adj[u][v]=cost()
            ds=distances(adj)
            if mode=='powers':
                D=[(max(row.values())-1)//(q-1)+rng.randrange(3) for row in adj]
            else:D=demand_bound(adj,ds)
            for _ in range(15):
                A=rng.sample(range(n),rng.randrange(1,n+1))
                N=max(sum(D[v]*ds[a][v] for v in range(n)) for a in A)
                cuts=sorted([0,N]+[rng.randrange(N+1) for _ in A[1:]])
                C=[0]*n
                for a,x,y in zip(A,cuts,cuts[1:]):C[a]=y-x
                r=cover(adj,ds,D,C)
                totals=[a+b for a,b in zip(totals,r)]
                count+=1
    print('weighted constructive cases',count,'steps deliveries removals ties',*totals)
    for m in range(2,11):
        for q in (2,4,8,16,64,256):
            a,b=gap_family(m,q)
            if q==256:print('m',m,'q',q,'unrestricted lower',float(a),'restricted lower',float(b))
    print('54 exact gap-family cases PASS')


if __name__=='__main__':main()
