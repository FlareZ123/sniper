"""Finite diagnostic of local star-to-triangle replacement and factor-three theorem.
Requires networkx (tested with 3.6.1); the analytic proof does not depend on this.
"""
import itertools as it
import networkx as nx


def conflicts(G, X):
    return {frozenset((a, b)) for a, b in it.combinations(X, 2)
            if G.has_edge(a, b) or set(G[a]) & set(G[b])}


def parameters(G, X):
    xx = tuple(X)
    n = len(xx)
    masks = {sum(1 << i for i, x in enumerate(xx) if v == x or G.has_edge(v, x))
             for v in G}
    inf = n + 1
    dp = [0] + [inf] * ((1 << n) - 1)
    for mask in range(1 << n):
        if dp[mask] != inf:
            for m in masks:
                dp[mask | m] = min(dp[mask | m], dp[mask] + 1)
    bad = [sum(1 << j for j, b in enumerate(xx)
               if a != b and (G.has_edge(a, b) or set(G[a]) & set(G[b])))
           for a in xx]
    pack = max(mask.bit_count() for mask in range(1 << n)
               if all(not (mask & bad[i]) for i in range(n) if mask >> i & 1))
    return dp[-1], pack


def admissible(G, X):
    for x, z in it.combinations(X, 2):
        if not G.has_edge(x, z):
            continue
        if set(G[x]) & set(G[z]):
            return False
        for y in X - {x, z}:
            for a in set(G[x]) & set(G[y]) - {x, y, z}:
                if (set(G[y]) & set(G[z])) - {x, y, z, a}:
                    return False
    return True


def private(G, b):
    return [(x, y) for x, y in it.combinations(G[b], 2)
            if not G.has_edge(x, y) and not ((set(G[x]) & set(G[y])) - {b})]


def reduce(G, X):
    H = G.copy()
    H.remove_edges_from([(a, b) for a, b in H.edges if a not in X and b not in X])
    for b in sorted(set(H) - X):
        while True:
            essential = {x for e in private(H, b) for x in e}
            redundant = set(H[b]) - essential
            if not redundant:
                break
            H.remove_edge(b, min(redundant))
        if not H[b]:
            H.remove_node(b)
    return H


def surgery(G, X):
    H = reduce(G, X)
    assert conflicts(H, X) == conflicts(G, X)
    if not any(H.degree(b) == 3 for b in set(H) - X):
        return False
    d0 = dict(H.degree(X))
    C = conflicts(H, X)
    origins = {b: b for b in set(H) - X}
    new = max(H) + 1
    for b in sorted(set(H) - X):
        if H.degree(b) != 3:
            continue
        edges = private(H, b)
        assert {x for e in edges for x in e} == set(H[b])
        H.remove_node(b)
        for x, y in edges:
            H.add_edges_from([(x, new), (new, y)])
            origins[new] = b
            new += 1
    assert conflicts(H, X) == C
    assert all(H.degree(x) >= d0[x] for x in X)
    assert all(set(H[b]) <= set(G[origins[b]]) for b in set(H) - X)
    S = H.copy()
    for a, b in S.edges:
        S[a][b]['kind'] = 'O' if a in X and b in X else 'B'
    for b in list(set(H) - X):
        if H.degree(b) == 2:
            x, y = H[b]
            assert not S.has_edge(x, y)
            S.remove_node(b)
            S.add_edge(x, y, kind='S')
    assert nx.check_planarity(S)[0]
    for a in S:
        for b, c in it.combinations(S[a], 2):
            if S.has_edge(b, c):
                assert all(S[u][v]['kind'] == 'S' for u, v in [(a, b), (a, c), (b, c)])
    return True


def main():
    count = transformed = 0
    max_ratio = 0
    for G in nx.graph_atlas_g():
        if not G or not nx.check_planarity(G)[0]:
            continue
        vertices = list(G)
        for k in range(1, len(vertices) + 1):
            for X0 in it.combinations(vertices, k):
                X = set(X0)
                if not admissible(G, X):
                    continue
                g, p = parameters(G, X)
                assert g <= 3*p - 1, (G.edges, X, g, p)
                count += 1
                max_ratio = max(max_ratio, g / p)
                transformed += surgery(G, X)
    print(f'{count} admissible marked planar atlas graphs, {transformed} degree-three surgeries, max observed ratio {max_ratio:.6g}')

if __name__ == '__main__':
    main()
