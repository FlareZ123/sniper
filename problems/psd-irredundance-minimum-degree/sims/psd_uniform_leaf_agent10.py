"""Diagnostics for the uniform PSD closure/connected fort theorem.
Dependency: networkx >= 3. Use Python 3.10+; fixed random seed.
"""
import itertools as it
import random
from collections import Counter
import networkx as nx


def components(G, W):
    return list(nx.connected_components(G.subgraph(W)))


def is_fort(G, W):
    return bool(W) and all(
        len(set(G[v]) & C) != 1 for C in components(G, W) for v in set(G)-set(W)
    )


def uniform_rank(G):
    n = len(G)
    flags = [[is_fort(G, W) for W in it.combinations(G, j)] for j in range(1, n+1)]
    r = next((j for j, f in enumerate(flags) if any(f)), n)
    return n-r if all(all(f) for f in flags[r:]) else None


def predicted_rank(G):
    n = len(G)
    if n == 0 or G.number_of_edges() == 0:
        return n
    if not nx.is_connected(G):
        return None
    if nx.is_tree(G):
        return 1
    if all(d == 2 for _, d in G.degree()):
        return 2
    J = nx.complement(G)
    if J.number_of_edges() == 0:
        return n-1
    if max(dict(J.degree()).values()) <= 1 and sum(d == 0 for _, d in J.degree()) <= 1:
        return n-2
    if nx.is_isomorphic(G, nx.complete_bipartite_graph(3, 3)) or nx.is_isomorphic(G, nx.circular_ladder_graph(3)):
        return 3
    return None


def extend(G, T):
    T = T.copy()
    while len(T) < len(G):
        e = next((u, v) for u in T for v in G[u] if v not in T)
        T.add_edge(*e)
    assert nx.is_tree(T) and set(T) == set(G)
    return T


def star(G, v):
    T = nx.Graph()
    T.add_node(v)
    T.add_edges_from((v, w) for w in G[v])
    return extend(G, T)


def leaf_set(T):
    return {v for v in T if T.degree(v) == 1}


def uncovered(G, T, k):
    L = leaf_set(T)
    # Only k+1 or k+2 selected leaves are ever needed.
    pool = sorted(L)[:k+2]
    for subset in it.combinations(pool, k):
        S = set(subset)
        if all(len(set(G[v])-S) != 1 for v in S):
            W = set(G)-S
            assert nx.is_connected(G.subgraph(W)) and is_fort(G, W)
            return W
    return None


def connected_fort(G, k):
    """Returns a connected fort of size n-k under theorem hypotheses,
    or None exactly for the matching, cycle and six-vertex exceptions.
    No exponential search.
    """
    n = len(G)
    assert k >= 2 and n >= k+2 and nx.is_connected(G) and min(dict(G.degree()).values()) >= k
    if n == k+2:
        U = [v for v in G if G.degree(v) == n-1]
        if len(U) < 2:
            return None
        return set(U[:2])
    if k == 2 and max(dict(G.degree()).values()) == 2:
        return None
    v = max(G, key=G.degree)
    T = star(G, v)
    L = leaf_set(T)
    if len(L) == k:
        assert G.degree(v) == k
        # All degrees k. An edge with at most k-3 common neighbors exists.
        u, v = next((u, v) for u, v in G.edges() if len(set(G[u]) & set(G[v])) <= k-3)
        T = nx.Graph([(u, v)])
        for w in G[u]:
            if w not in T:
                T.add_edge(u, w)
        for w in G[v]:
            if w not in T:
                T.add_edge(v, w)
        T = extend(G, T)
        L = leaf_set(T)
    assert len(L) >= k+1
    W = uncovered(G, T, k)
    if W is not None:
        return W
    assert len(L) == k+1 and k >= 3
    I = set(G)-L
    TI = T.subgraph(I).copy()
    assert nx.is_tree(TI) and len(I) >= 2
    C = {p: set(G[p]) & L for p in I}
    for x in L:
        assert G.degree(x) == k and len(set(G[x]) & L) == k-1 and len(set(G[x]) & I) == 1
    if len(I) == 2:
        assert k == 3 and n == 6
        assert nx.is_isomorphic(G, nx.complete_bipartite_graph(3, 3)) or nx.is_isomorphic(G, nx.circular_ladder_graph(3))
        return None
    ends = leaf_set(TI)
    for p in ends:
        if 2*len(C[p]) < k+1:
            y = next(y for y in L-C[p] if C[p] <= set(G[y]))
            TT = T.copy()
            for x in C[p]:
                TT.remove_edge(p, x)
                TT.add_edge(y, x)
            assert nx.is_tree(TT)
            W = uncovered(G, TT, k)
            assert W is not None
            return W
    assert len(ends) == 2 and sum(len(C[p]) for p in ends) == k+1
    z = next(iter(I-ends))
    assert G.degree(z) >= k and not C[z]
    TT = star(G.subgraph(I), z)
    for x in L:
        p = next(iter(set(G[x]) & I))
        TT.add_edge(p, x)
    assert len(leaf_set(TT)) >= k+2
    W = uncovered(G, TT, k)
    assert W is not None
    return W


def main():
    atlas = nx.graph_atlas_g()
    ranks = Counter()
    count = exceptions = 0
    for G in atlas:
        a, b = uniform_rank(G), predicted_rank(G)
        assert a == b, (nx.to_graph6_bytes(G, header=False), a, b)
        ranks[a] += 1
        if len(G) < 4 or not nx.is_connected(G):
            continue
        for k in range(2, min(len(G)-2, min(dict(G.degree()).values()))+1):
            W = connected_fort(G, k)
            if W is None:
                assert not any(nx.is_connected(G.subgraph(W)) and is_fort(G, W) for W in it.combinations(G, len(G)-k))
                exceptions += 1
            else:
                assert len(W) == len(G)-k and nx.is_connected(G.subgraph(W)) and is_fort(G, W)
                count += 1
    rng = random.Random(168910)
    random_count = 0
    for n in range(7, 61):
        for _ in range(30):
            p = rng.uniform(.12, 1)
            G = nx.fast_gnp_random_graph(n, p, seed=rng.randrange(2**32))
            if not nx.is_connected(G):
                continue
            d = min(dict(G.degree()).values())
            for k in {3, min(n-3, d), min(n-3, max(3, d//2))}:
                if 3 <= k <= d:
                    W = connected_fort(G, k)
                    assert W is not None and len(W) == n-k and is_fort(G, W)
                    random_count += 1
        for d in range(3, min(n-3, 10)+1):
            if n*d%2:
                continue
            G = nx.random_regular_graph(d, n, seed=rng.randrange(2**32))
            if nx.is_connected(G):
                W = connected_fort(G, d)
                assert W is not None and len(W) == n-d and is_fort(G, W)
                random_count += 1
    # Disconnected complements with a common-neighborhood matching are not
    # assumed; the classification checks all possible fort sizes directly.
    print('atlas graphs:', len(atlas), 'uniform rank census:', dict(sorted(ranks.items(),key=lambda x:-1 if x[0] is None else x[0])))
    print('atlas constructive connected forts:', count, 'exceptions:', exceptions)
    print('seeded random/regular constructive forts:', random_count, 'PASS')

if __name__ == '__main__':
    main()
