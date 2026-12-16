#!/usr/bin/env python3
"""Literal random/maximal outerplanar graph check, no external packages.
The theorem is proved for all orders in the manuscript and Lean age lemma;
this script is an independent graph-level regression, not the proof.
"""
from collections import Counter, defaultdict
from itertools import combinations
import random


def age_labels(tris):
    root = tris[0]
    L = {root[0]: {0, 1}, root[1]: {0, 2}, root[2]: {1, 2}}
    typ = {i: i for i in range(3)}
    for i, (u, v, w) in enumerate(tris[1:], 3):
        assert u in L and v in L and w not in L
        a, = L[u] & L[v]
        b, = L[u] - {a}
        c, = L[v] - {a}
        assert len({typ[a], typ[b], typ[c]}) == 3
        if a < min(b, c):
            L[w] = {b, c}
        else:
            L[w] = {a, i}
            typ[i], = set(range(4)) - {typ[a], typ[b], typ[c]}
    return L, typ


def verify(tris):
    L, typ = age_labels(tris)
    H = {tuple(sorted(e)) for T in tris for e in combinations(T, 2)}
    E = H | {(-1, v) for v in L}
    L[-1] = set()
    count = Counter(s for S in L.values() for s in S)
    tfan = Counter(v for T in tris for v in T)
    t = max(tfan.values())
    deg = Counter(v for e in E for v in e)
    K = max(deg[v] for v in L if v != -1)
    assert t == K - 2
    assert max(count.values()) <= 5 + 8*t
    cuts = Counter()
    for u,v in E:
        X = L[u] ^ L[v]
        assert len(X) == 2 and len({typ[s] for s in X}) == 2
        cuts.update(X)
    assert sum(cuts.values()) == 2*len(E)
    assert max(cuts.values()) <= K*(5+8*t)
    return max(count.values()), t, max(cuts.values()), K


def random_triangles(n, rng):
    tris = [(0,1,2)]
    boundary = [(0,1),(0,2),(1,2)]
    for v in range(3,n):
        u,w = boundary.pop(rng.randrange(len(boundary)))
        tris.append((u,w,v))
        boundary += [(u,v),(w,v)]
    return tris


def lower_triangles(K):
    d,e = K-2,K-5
    assert d >= 4 and e >= 1
    center = 0
    W = list(range(1,d+1))
    tris = [(center,W[0],W[1])]
    tris += [(center,W[i-1],W[i]) for i in range(2,d)]
    private = {}
    nxt = d+1
    for i,w in enumerate(W):
        v = W[i+1] if i+1<d else center
        U = []
        for _ in range(e):
            tris.append((w,v,nxt))
            U.append(nxt)
            v = nxt
            nxt += 1
        private[w] = U
    return tris, center, W, private


def verify_lower(K):
    tris,c,W,U = lower_triangles(K)
    H = {tuple(sorted(e)) for T in tris for e in combinations(T,2)}
    V = set(v for T in tris for v in T)
    E = H | {(-1,v) for v in V}
    deg = Counter(v for e in E for v in e)
    assert all(deg[v] <= K for v in V)
    assert all(tuple(sorted((c,w))) in H for w in W)
    assert len({u for us in U.values() for u in us}) == len(W)*(K-5)
    assert all(tuple(sorted((w,u))) in H for w,us in U.items() for u in us)
    L, _ = age_labels(tris)
    L[-1] = set()
    s = max(L[c],key=lambda s:sum(s in L[w] for w in W))
    charge = {(-1,c)}
    for w in W:
        if s not in L[w]: continue
        charge.add((-1,w))
        for u in U[w]:
            charge.add((-1,u) if s in L[u] else tuple(sorted((w,u))))
    assert charge <= E
    assert all((s in L[u]) != (s in L[v]) for u,v in charge)
    lower = 1+((K-1)//2)*(K-4)
    assert len(charge) >= lower
    verify(tris)
    return len(V),len(charge),lower


def main():
    rng = random.Random(7612026)
    maxratio = 0.0
    for n in (3,4,5,8,12,24,48,96,192,384,768,1536):
        for _ in range(100):
            a,t,cut,K = verify(random_triangles(n,rng))
            maxratio=max(maxratio,a/(5+8*t))
    print('random literal graph checks: 1200, max support/bound ratio:',maxratio)
    for K in range(6,101):
        verify_lower(K)
    print('private-edge lower constructions: K=6..100, all pass')
    for K in (6,10,20,50,100):
        print('K, bounded faces, charged cut length, certified lower:',K,*verify_lower(K))

if __name__ == '__main__': main()
