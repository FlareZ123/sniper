"""General PSD-matroid recognition and cubic rank-three criterion."""
import networkx as nx
from itertools import combinations, product
from functools import lru_cache
from collections import Counter
from psd_matroid_corank_agent14 import closure_table, matroid_check, twin_quotient, criteria


def psd_closure(G, S):
    n = len(G)
    W = {v for v in range(n) if not (S >> v) & 1}
    B = set(G) - W
    while True:
        targets = set()
        for C in nx.connected_components(G.subgraph(W)):
            for b in B:
                A = set(G[b]) & C
                if len(A) == 1:
                    targets.update(A)
        if not targets:
            return sum(1 << v for v in B)
        W -= targets
        B |= targets


def recognize_dual(G, close=None):
    """Return exact corank if PSD closure is matroidal, else None + witness."""
    n = len(G)
    full = (1 << n) - 1
    if close is None:
        close = lambda S: psd_closure(G, S)

    @lru_cache(None)
    def independent(W):
        return close(full ^ W) == full

    def masks(k):
        for T in combinations(range(n), k):
            yield sum(1 << v for v in T)

    I = 0
    for v in range(n):
        if independent(I | (1 << v)):
            I |= 1 << v
    r = I.bit_count()
    for W in masks(r + 1):
        if independent(W):
            return None, ('rank', I, W)
    for k in range(r + 1):
        for I in masks(k):
            if not independent(I):
                continue
            for x in range(n):
                x = 1 << x
                if I & x:
                    continue
                F = I | x
                if independent(F):
                    continue
                C = x
                for y in range(n):
                    y = 1 << y
                    if I & y and independent(F ^ y):
                        C |= y
                if independent(C):
                    return None, ('circuit', I, x, C)
    if r:
        seen = set()
        for B in masks(r - 1):
            if not independent(B):
                continue
            H = B
            for v in range(n):
                if not independent(B | (1 << v)):
                    H |= 1 << v
            if H in seen:
                continue
            seen.add(H)
            for x in range(n):
                x = 1 << x
                if H & x:
                    continue
                blue = close(full ^ (H | x))
                if not blue & x:
                    return None, ('extra_fort', H, x, full ^ blue)
    return r, None


def cubic_corank(G):
    """Exact PSD-matroid corank <=3 of nonempty connected G, else None."""
    if len(G) == 1:
        return 0
    Q, m = twin_quotient(G)
    J = nx.complement(Q)
    q = len(Q)
    if q == 1:
        return 1
    A = [set(J[v]) for v in range(q)]
    if max(map(len, A)) <= 1:
        return None if any(m[v] > 1 and not A[v] for v in J) else 2
    H = [set() for _ in J]
    for a, b in combinations(J, 2):
        c = A[a] & A[b]
        if len(c) > 1:
            return None
        if c:
            H[a].add(b)
            H[b].add(a)
    for a, b in combinations(Q, 2):
        if b in A[a]:
            continue
        ea = len(A[b]) > int(b in H[a])
        eb = len(A[a]) > int(b in H[a])
        if (ea and not eb and m[a] > 1) or (eb and not ea and m[b] > 1):
            return None
    for a, b, c in combinations(Q, 3):
        hab, hac, hbc = b in H[a], c in H[a], c in H[b]
        count = hab + hac + hbc
        if count == 0:
            return None
        if (b in A[a]) + (c in A[a]) + (c in A[b]) > 1:
            continue
        if count < 3 and all(m[x] >= 2 for x, e in [(a, hbc), (b, hac), (c, hab)] if e):
            return None
    return 3


def projective_polarity(p):
    pts = [(1, a, b) for a, b in product(range(p), repeat=2)]
    pts += [(0, 1, a) for a in range(p)] + [(0, 0, 1)]
    def dot(u, v):
        return sum(x*y for x,y in zip(u,v)) % p
    G = nx.Graph()
    G.add_nodes_from(range(len(pts)))
    G.add_edges_from((i,j) for i,j in combinations(G,2) if dot(pts[i],pts[j]))
    absolute = {i for i in G if not dot(pts[i],pts[i])}
    conflicts = [(a,b) for a in absolute for b in G if b not in absolute and not G.has_edge(a,b)]
    return G, absolute, conflicts


def inflate(G, D):
    copies = {v: [v] for v in G}
    k = len(G)
    for v in sorted(D):
        copies[v].append(k)
        k += 1
    H = nx.Graph()
    H.add_nodes_from(range(k))
    for a in copies.values():
        H.add_edges_from(combinations(a,2))
    for u,v in G.edges():
        H.add_edges_from(product(copies[u],copies[v]))
    return H


if __name__ == '__main__':
    census = Counter(); failures = Counter()
    for G in nx.graph_atlas_g():
        T = closure_table(G); n = len(G)
        actual = n-min(S.bit_count() for S,C in enumerate(T) if C==(1<<n)-1) if matroid_check(G,T) else None
        r,w = recognize_dual(G, close=T.__getitem__)
        assert r == actual, (G,r,actual,w)
        census[r] += 1
        if w is not None: failures[w[0]] += 1
        if n and nx.is_connected(G):
            assert cubic_corank(G) == criteria(G), (G,cubic_corank(G),criteria(G))
    print('atlas general:', sum(census.values()), 'coranks:', dict(census), 'failures:', dict(failures), 'PASS')
    from random import Random
    rng = Random(1414); random_count = 0
    for n in (8,9,10):
        for _ in range(100):
            G = nx.gnp_random_graph(n,rng.uniform(.15,.95),seed=rng.randrange(1<<32))
            T = closure_table(G)
            actual = n-min(S.bit_count() for S,C in enumerate(T) if C==(1<<n)-1) if matroid_check(G,T) else None
            r,w = recognize_dual(G,close=T.__getitem__)
            assert r == actual, (G,r,actual,w)
            if nx.is_connected(G):
                assert cubic_corank(G) == (actual if actual is not None and actual<=3 else None)
            random_count += 1
    print('random direct cases',random_count,'PASS')
    for p in (2,3,5,7,11,13):
        G,A,K = projective_polarity(p)
        assert cubic_corank(G)==3 and K
        assert cubic_corank(inflate(G,A))==3
        assert cubic_corank(inflate(G,set(G)-A))==3
        assert cubic_corank(inflate(G,set(K[0]))) is None
        if p<=3:
            T=closure_table(G)
            assert matroid_check(G,T)
            assert min(S.bit_count() for S,C in enumerate(T) if C==(1<<len(G))-1)==len(G)-3
        print('projective p',p,'vertices',len(G),'absolute',len(A),'inflation conflicts',len(K),'PASS')
