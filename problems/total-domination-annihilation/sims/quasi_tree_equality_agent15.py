#!/usr/bin/env python3
"""Linear-time bounded-defect equality test for a quasi-tree with known quasi-vertex.
Run this file to replay independent exact checks (requires networkx only for tests).
"""
from functools import lru_cache
from itertools import combinations
import argparse, random
INF = float('inf')


def mul(x, y):
    return x[0]+y[0], min(x[0]+y[1], x[1]+y[0])


def cost(degree, b):
    return int(degree == 1 and not b) + b*max(degree-2, 0)


def profiles(T, forbidden=()):
    """Minimum packing defect, and minimum with each vertex uncovered.
    Messages are indexed by outside-parent bit a, own bit b; degrees are full-tree.
    """
    N = len(T)
    forbidden = set(forbidden)
    parent = [-2]*N
    parent[0] = -1
    order = [0]
    for u in order:
        for v in T[u]:
            if v != parent[u]:
                assert parent[v] == -2
                parent[v] = u
                order.append(v)
    assert len(order) == N
    msg = {}

    def finish(u, b, pair, a):
        if b and u in forbidden:
            return INF
        base = cost(len(T[u]), b)
        return base + (pair[0] if a else min(pair[0]+1, pair[1]))

    for u in reversed(order[1:]):
        p = parent[u]
        M = [[0, 0], [0, 0]]
        for b in (0, 1):
            z = (0, INF)
            for v in T[u]:
                if v != p:
                    z = mul(z, msg[v,u][b])
            for a in (0, 1):
                M[a][b] = finish(u, b, z, a)
        msg[u,p] = M
    holes = [INF]*N
    best = INF
    for u in order:
        nei = T[u]
        out = {v: [[0,0],[0,0]] for v in nei if v != parent[u]}
        for b in (0, 1):
            factors = [msg[v,u][b] for v in nei]
            pre = [(0, INF)]
            for f in factors:
                pre.append(mul(pre[-1], f))
            suf = [(0, INF)]*(len(nei)+1)
            for i in range(len(nei)-1, -1, -1):
                suf[i] = mul(factors[i], suf[i+1])
            if not (b and u in forbidden):
                holes[u] = min(holes[u], cost(len(nei), b)+1+pre[-1][0])
            if u == 0:
                best = min(best, finish(u,b,pre[-1],0))
            for i,v in enumerate(nei):
                if v == parent[u]:
                    continue
                z = mul(pre[i],suf[i+1])
                for a in (0,1):
                    out[v][a][b] = finish(u,b,z,a)
        for v,M in out.items():
            msg[u,v] = M
    return best, holes


def degree_counts(G):
    deg = [len(ns) for ns in G]
    return deg, sum(deg)//2, deg.count(1), deg.count(2)


def bipartite(G):
    col = [-1]*len(G)
    col[0] = 0
    Q = [0]
    for u in Q:
        for v in G[u]:
            if col[v] == col[u]:
                return False
            if col[v] < 0:
                col[v] = col[u]^1
                Q.append(v)
    assert len(Q) == len(G)
    return True


def classify(G, x):
    """Family label or None; input connected simple nontrivial quasi-tree, G-x tree."""
    deg,m,l,b = degree_counts(G)
    n = len(G)
    if all(d == 2 for d in deg):
        return 'cycle' if n % 4 else None
    if not bipartite(G) or (m+l)%2 == 0 or m >= l+2*b:
        return None
    V = [u for u in range(n) if u != x]
    ix = {u:i for i,u in enumerate(V)}
    T = [[ix[v] for v in G[u] if v != x] for u in V]
    S = [ix[u] for u in G[x]]
    h = sum(len(T[s]) > 1 for s in S)
    if h > 1 or len(S) > 3:
        return None
    d,holes = profiles(T)
    d0,_ = profiles(T,S)
    if d+h == 2 and d0 <= d+2 and all(holes[s] == d for s in S):
        return 'II' if h == 0 else 'III'
    return None


def brute_gamma(G):
    """Direct exact open-neighborhood cover, independent of tree packing formula."""
    N = [sum(1<<v for v in ns) for ns in G]
    n = len(N)
    @lru_cache(None)
    def go(mask):
        if not mask:
            return 0
        u = min((i for i in range(n) if mask>>i&1), key=lambda i:len(G[i]))
        return 1+min(go(mask & ~N[v]) for v in G[u])
    return go((1<<n)-1)


def brute_a(G):
    deg,m,_,_ = degree_counts(G)
    s=0
    for i,d in enumerate(sorted(deg)):
        s+=d
        if s>m:
            return i
    raise AssertionError('nontrivial graph')


def add_vertex(T,S):
    G=[list(ns) for ns in T]+[list(S)]
    for s in S:
        G[s].append(len(T))
    return G


def check(T,S):
    G=add_vertex(T,S)
    label=classify(G,len(T))
    truth=brute_gamma(G)==brute_a(G)+1
    assert bool(label)==truth,(T,S,label,truth)
    return label


def brute_profiles(T,forbidden=()):
    n=len(T)
    forbidden=set(forbidden)
    best=INF
    holes=[INF]*n
    for k in range(1<<n):
        if any(k>>i&1 for i in forbidden):
            continue
        hits=[sum(k>>v&1 for v in ns) for ns in T]
        if max(hits)>1:
            continue
        d=sum(h==0 for h in hits)+sum(cost(len(T[u]),k>>u&1) for u in range(n))
        assert d==n+sum(len(ns)==1 for ns in T)-2*k.bit_count()
        best=min(best,d)
        for u,h in enumerate(hits):
            if h==0:
                holes[u]=min(holes[u],d)
    return best,holes


def test(max_tree,random_count):
    import networkx as nx
    counts={}
    tested=0
    witnesses={}
    def tally(lab,H,S):
        if lab:
            counts[lab]=counts.get(lab,0)+1
            witnesses.setdefault(lab,(list(H.edges()),list(S)))
    for n in range(2,max_tree+1):
        start=tested
        for H in nx.nonisomorphic_trees(n):
            T=[list(H[u]) for u in range(n)]
            if n<=8:
                assert profiles(T)==brute_profiles(T)
            for k in range(2,n+1):
                for S in combinations(range(n),k):
                    tally(check(T,S),H,S)
                    tested+=1
        print('tree order',n,'checked',tested-start,'cumulative',tested,'families',counts,flush=True)
    rng=random.Random(20261130)
    for _ in range(random_count):
        n=rng.randint(8,15)
        H=nx.from_prufer_sequence([rng.randrange(n) for _ in range(n-2)])
        T=[list(H[u]) for u in range(n)]
        color=nx.bipartite.color(H)
        A=[u for u in range(n) if color[u]==0]
        B=[u for u in range(n) if color[u]==1]
        P=rng.choice([p for p in (A,B,list(range(n))) if len(p)>=2])
        S=rng.sample(P,rng.randint(2,len(P)))
        tally(check(T,S),H,S)
    print('all tests passed',tested,'exhaustive;',random_count,'random; witnesses',witnesses)


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-tree',type=int,default=10)
    ap.add_argument('--random',type=int,default=2000)
    args=ap.parse_args()
    test(args.max_tree,args.random)
