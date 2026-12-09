#!/usr/bin/env python3
"""Exact certified critical vertices in O(n+m+r^2*2^r) word operations.

The parameter r counts vertices which are neither leaves nor supports in
components of order >=3.  Isolates and K2 components are treated separately.
No certified set of any deletion graph is enumerated by critical_vertices.
"""
from collections import Counter
from itertools import combinations
import random


def zeta_sum(a, r):
    out = list(a)
    for i in range(r):
        bit = 1 << i
        for x in range(1 << r):
            if x & bit:
                out[x] += out[x ^ bit]
    return out


def superset_min(a, r):
    out = list(a)
    for i in range(r):
        bit = 1 << i
        for x in range(1 << r):
            if not (x & bit):
                out[x] = min(out[x], out[x | bit])
    return out


def critical_component(adj):
    """Connected graph, vertices 0..n-1, adjacency as sets."""
    n = len(adj)
    if n <= 2:
        return set(range(n))
    L = {v for v in range(n) if len(adj[v]) == 1}
    leaf_of = {}
    for l in L:
        s = next(iter(adj[l]))
        leaf_of.setdefault(s, []).append(l)
    S = set(leaf_of)
    W = {s for s in S if len(leaf_of[s]) == 1}
    R = sorted(set(range(n)) - L - S)
    r = len(R)
    pos = {v:i for i,v in enumerate(R)}
    N = 1 << r
    full = N - 1
    rm = lambda it: sum(1 << pos[v] for v in it if v in pos)
    F = {s:rm(adj[s]) for s in W}
    Rnbr = [rm(adj[v]) for v in R]
    support_count = [len(adj[v] & S) for v in R]
    U = sum(1 << i for i,d in enumerate(support_count) if d == 0)
    private = {}
    for i,v in enumerate(R):
        if support_count[i] == 1:
            s = next(iter(adj[v] & S))
            if s in W:
                private[s] = private.get(s, 0) | (1 << i)
    # At most r distinct exceptional weak supports, each with a private
    # residual vertex.  All other high-degree leaves admit a simpler test.
    assert len(private) <= r
    mark_count = [0]*N
    for s in W:
        mark_count[F[s]] += 1
    penalties = zeta_sum(mark_count, r)
    INF = n + 2
    cost = [INF]*N
    uncovered = [0]*N
    for X in range(N):
        B = 0
        for i in range(r):
            if not ((Rnbr[i] | (1 << i)) & X):
                B |= 1 << i
        uncovered[X] = B
        if not (B & U):
            cost[X] = X.bit_count() + penalties[X]
    m = min(cost)
    assert m < INF
    g = superset_min(cost, r)
    opt_union = 0
    crit = set()
    # For every t, the constrained minimum for a degree-two weak leaf
    # with residual neighbor t, including the new weak mark at t.
    h = [INF]*r
    for X, f in enumerate(cost):
        if f == INF:
            continue
        for i in range(r):
            if (X >> i) & 1:
                h[i] = min(h[i], f + int((Rnbr[i] & X) == Rnbr[i]))
        if f != m:
            continue
        opt_union |= X
        # Private-neighborhood condition for residual v. Such v is in U,
        # so all its neighbors are residual. A neighbor u needs another
        # selected neighbor beyond v, i.e. count >=2.
        one_or_zero = 0
        for j in range(r):
            if support_count[j] + (Rnbr[j] & X).bit_count() < 2:
                one_or_zero |= 1 << j
        candidates = X & U
        while candidates:
            bit = candidates & -candidates
            candidates ^= bit
            i = bit.bit_length() - 1
            if not (Rnbr[i] & X) and not (Rnbr[i] & one_or_zero):
                crit.add(R[i])
    for s in W:
        fs = F[s]
        l = leaf_of[s][0]
        if g[fs] == m:
            crit.add(s)
        if len(adj[s]) == 2:
            if not fs:
                crit.add(l)  # other neighbor is a support
            else:
                i = fs.bit_length() - 1
                assert fs == (1 << i)
                if h[i] < m + 2:
                    crit.add(l)
            continue
        if s in crit:
            crit.add(l)  # first branch: marked optimum
            continue
        has_support_neighbor = bool(adj[s] & S)
        P = private.get(s, 0)
        if not P:
            if has_support_neighbor or (fs & opt_union) or g[fs] <= m + 1:
                crit.add(l)
            continue
        # At most r such supports.  Count other weak-neighbor marks with
        # one subset-zeta transform, rather than scanning their adjacency
        # separately at every X.
        q = [0]*N
        for w in adj[s] & W:
            q[F[w]] += 1
        q = zeta_sum(q, r)
        for X, f in enumerate(cost):
            if f == INF or (P & uncovered[X]):
                continue
            if not has_support_neighbor and not (fs & X):
                continue
            ps = int((fs & X) == fs)
            if f - m <= ps + q[X]:
                crit.add(l)
                break
    return crit


def critical_vertices(adj):
    """Any finite simple undirected graph, adjacency as a list of sets."""
    seen = set()
    ans = set()
    for root in range(len(adj)):
        if root in seen:
            continue
        stack = [root]
        seen.add(root)
        C = []
        while stack:
            v = stack.pop()
            C.append(v)
            for w in adj[v]:
                if w not in seen:
                    seen.add(w)
                    stack.append(w)
        ix = {v:i for i,v in enumerate(C)}
        A = [{ix[w] for w in adj[v]} for v in C]
        ans.update(C[i] for i in critical_component(A))
    return ans


def brute_original_profile(adj):
    """Independent exact one-pass all-vertex profile via lifted candidates."""
    n = len(adj)
    nbr = [sum(1 << w for w in a) for a in adj]
    full = (1 << n) - 1
    c = n
    b = [n+1]*n
    for D in range(1 << n):
        outside = full ^ D
        selected = [u for u in range(n) if (D >> u) & 1]
        unselected = [u for u in range(n) if not ((D >> u) & 1)]
        bad = [u for u in selected if (nbr[u] & outside).bit_count() == 1]
        if len(bad) >= 2:
            continue
        private = 0
        for u in unselected:
            A = nbr[u] & D
            if A == 0:
                break
            if A & (A-1) == 0:
                private |= A
        else:
            k = D.bit_count()
            if not bad:
                c = min(c,k)
                possible = D & ~private
            else:
                possible = (1 << bad[0]) & ~private
            while possible:
                bit = possible & -possible
                possible ^= bit
                v = bit.bit_length()-1
                b[v] = min(b[v],k)
    return c, [x-1 for x in b]


def direct_cert(adj):
    n=len(adj)
    nbr=[sum(1<<w for w in a) for a in adj]
    full=(1<<n)-1
    for k in range(n+1):
        for sub in combinations(range(n),k):
            D=sum(1<<v for v in sub)
            outside=full^D
            if all((nbr[v]&outside).bit_count()!=1 if (D>>v)&1 else nbr[v]&D for v in range(n)):
                return k
    raise AssertionError('full set always certified')


def direct_profile(adj):
    c=direct_cert(adj)
    vals=[]
    for v in range(len(adj)):
        V=[w for w in range(len(adj)) if w!=v]
        ix={w:i for i,w in enumerate(V)}
        vals.append(direct_cert([{ix[w] for w in adj[u] if w!=v} for u in V]))
    return c,vals


def test():
    import networkx as nx
    rng = random.Random(31)
    graphs=list(nx.graph_atlas_g())
    for n in range(8,13):
        for _ in range(50):
            p=rng.choice([.12,.22,.35,.5,.75])
            g=nx.gnp_random_graph(n,p,seed=rng.randrange(1<<30))
            graphs.append(g)
    checks=0
    for G in graphs:
        adj=[set(G[v]) for v in range(len(G))]
        c, vals=brute_original_profile(adj)
        assert critical_vertices(adj)=={v for v,x in enumerate(vals) if x<c}, (G.edges(),c,vals,critical_vertices(adj))
        # Independent check of the lifted-candidate identity on the atlas
        # and a subset of larger cases (the new compressed solver is the
        # object of this check, not another author-formula census).
        if len(G)<=7 or rng.random()<.05:
            assert (c,vals)==direct_profile(adj)
        checks+=len(G)
    # Large multiplicities and many weak supports, very small residual core.
    for r in range(1,8):
        for k in [10,100,1000]:
            A=[set() for _ in range(r+2*k)]
            def edge(x,y):
                A[x].add(y);A[y].add(x)
            for s in range(k):
                u=r+2*s; l=u+1
                edge(u,l)
                for t in range(r):
                    if (s+t)%3!=0 or r==1:
                        edge(u,t)
            critical_vertices(A)
    print(f'PASS {len(graphs)} finite graphs; {checks} marked vertex tests; 21 large multiplicity stress graphs')


if __name__=='__main__':
    test()
