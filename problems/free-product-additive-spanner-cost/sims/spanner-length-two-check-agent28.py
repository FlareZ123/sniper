#!/usr/bin/env python3
"""Finite exact diagnostics for the length-two rigidity proof."""
from collections import defaultdict
from heapq import heappop, heappush
from random import Random

A, B = 1, 2
SHORT = ((A,), (-A,), (B,), (-B,))
T = (A, B)
TI = (-B, -A)


def mul(u, v):
    z = list(u)
    for x in v:
        if z and abs(z[-1]) == abs(x):
            y = z.pop()
            if y == x:
                z.append(-x)
        else:
            z.append(x)
    return tuple(z)


def edge(u, v):
    return tuple(sorted((u, v)))


def dijkstra(edges, start, target):
    G = defaultdict(list)
    for (u, v), w in edges.items():
        G[u].append((v, w)); G[v].append((u, w))
    pq = [(0, start)]
    dist = {start: 0}
    while pq:
        d, u = heappop(pq)
        if dist[u] != d:
            continue
        if u == target:
            return d
        for v, w in G[u]:
            nd = d+w
            if nd < dist.get(v, 10**9):
                dist[v] = nd; heappush(pq, (nd, v))
    raise AssertionError('disconnected')


def both_strip(N, rng):
    w = (A, B, -A, -B)
    lo, hi = -8, 4*N+8
    g = {0: ()}
    for i in range(hi):
        g[i+1] = mul(g[i], (w[i % 4],))
    for i in range(-1, lo-1, -1):
        g[i] = mul(g[i+1], (-w[i % 4],))
    h = {i: mul(g[i], (-w[i % 4],)) for i in range(lo, hi)}
    V = set(g.values()) | set(h.values())
    assert len(V) == 2*(hi-lo)+1
    expected = {}
    for i in range(lo, hi):
        for x, y in ((g[i], g[i+1]), (g[i], h[i]), (h[i], g[i+1])):
            expected[edge(x, y)] = 'short'
        if i+1 == hi:
            continue
        e = ((g[i], g[i+2]), (h[i], g[i+2]), (h[i], h[i+1]), (g[i], h[i+1]))[i % 4]
        expected[edge(*e)] = 'long'
    actual = {}
    for u in V:
        for s in SHORT+(T,TI):
            v = mul(u, s)
            if v in V:
                actual[edge(u, v)] = 'short' if len(s)==1 else 'long'
    assert actual == expected
    lam = {g[i]: 3*(i//4)+(0,1,1,2)[i%4] for i in g}
    lam.update({h[i]: 3*(i//4)+(0,2,2,3)[i%4] for i in h})
    canon = set()
    canon_short = set()
    for j in range(lo//4, hi//4):
        i = 4*j
        canon.update((edge(g[i],g[i+2]),edge(g[i+2],g[i+3]),edge(g[i+3],g[i+4])))
        if 0<=j<N:
            canon_short.update((edge(g[i+2],g[i+3]),edge(g[i+3],g[i+4])))
    off = defaultdict(list)
    for (u,v), typ in actual.items():
        assert abs(lam[u]-lam[v])<=1
        if abs(lam[u]-lam[v])==1 and edge(u,v) not in canon:
            if lam[u]>lam[v]: u,v=v,u
            off[u].append(v)
    # No off-canonical tight arc ends at a canonical vertex (apart from
    # the truncated endpoint, where there are no extra tight arcs).
    C = {g[i] for i in g if i%4 != 1}
    assert all(v not in C for vs in off.values() for v in vs)
    def depth(u):
        return max((1+depth(v) for v in off[u]), default=0)
    assert max(depth(u) for u in V)<=3
    weights = {e: (1 if typ=='long' else rng.choice((1,2))) for e,typ in actual.items()}
    D = dijkstra(weights,g[0],g[4*N])
    misses = sum(weights[e]==2 for e in canon_short)
    assert D>=3*N and misses<=4*(D-3*N)+3
    return misses


def a_only(N, rng):
    cur=()
    Bcontacts=[]; forced=[]
    for j in range(N):
        Bcontacts.append(mul(cur,(A,)))
        cur=mul(cur,T)
        nex=mul(cur,(A,))
        forced.append(edge(cur,nex)); cur=nex
        Bcontacts.append(mul(cur,(A,)))
        cur=mul(cur,T)
    target=cur
    E={}
    for z in Bcontacts:
        contact=[z,mul(z,(B,)),mul(z,(-B,))]
        for i,x in enumerate(contact):
            c=(x,mul(x,(A,)),mul(x,(-A,)))
            for k in range(3):
                e=edge(c[k],c[(k+1)%3])
                if e not in E:E[e]=rng.choice((1,2))
            E[edge(mul(x,(-A,)),contact[(i+1)%3])]=1
    D=dijkstra(E,(),target)
    assert D==2*N+sum(E[e] for e in forced)
    return sum(E[e]==2 for e in forced)


def main():
    rng=Random(281203)
    mb=ma=0
    for N in range(1,41):
        for _ in range(20):
            mb+=both_strip(N,rng)
            ma+=a_only(N,rng)
    print(f'PASS 800 two-short weighted strips, {mb} missing canonical edges; '
          f'800 one-short weighted cell chains, {ma} missing turns; seed 281203')

if __name__=='__main__':main()
