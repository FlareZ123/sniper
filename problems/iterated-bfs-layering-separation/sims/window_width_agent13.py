"""Independent exact path/cycle recursion and finite transfer/pruning checks."""
from functools import lru_cache
from itertools import combinations
import random
import networkx as nx


@lru_cache(None)
def rank(kind, n, width, starred):
    if n == 0:
        return 0
    if n <= 2 or (kind == 'cycle' and n == 3):
        return 0 if starred else n
    G = nx.path_graph(n) if kind == 'path' else nx.cycle_graph(n)

    def child(H):
        vals = []
        for U in nx.connected_components(H):
            m = len(U)
            assert m == 1 or H.subgraph(U).number_of_edges() == m - 1
            vals.append(rank('path', m, width, starred))
        return max(vals, default=0)

    choices = [child(G.subgraph(set(G) - {v})) for v in G]
    for v in G:
        dist = nx.single_source_shortest_path_length(G, v)
        ecc = max(dist.values())
        if ecc < width:
            continue
        choices.append(max(child(G.subgraph(u for u in G if j <= dist[u] < j + width))
                           for j in range(ecc + 1)))
    return 1 + min(choices)


def D(n):
    return n.bit_length()


def S(n):
    r = 0
    while 3 * (1 << r) - 1 < n:
        r += 1
    return r


def check_ranks():
    count = 0
    for width in range(1, 13):
        for starred in (False, True):
            T = S if starred else D
            cap = 1 + T(width)
            for n in range(1, 27):
                assert rank('path', n, width, starred) == min(T(n), cap)
                count += 1
            for n in range(4, 27):
                q = min(n - 1, 2 * width - (n % 2 == 0))
                assert rank('cycle', n, width, starred) == 1 + min(T(q), cap)
                count += 1
    return count


def transfer(X, p):
    G = nx.Graph()
    cell = {}
    labels = {}
    sockets = {}
    for x in X:
        for y in X[x]:
            v = ('s', x, y)
            G.add_node(v)
            cell[v] = x
            labels[v] = 0
            sockets[x, y] = v
    serial = 0
    def path(u, v, a, b):
        nonlocal serial
        serial += 1
        prev = u
        for i in range(1, 2 * p):
            w = ('i', serial, i)
            G.add_edge(prev, w)
            cell[w] = a if i < p else b
            labels[w] = min(i, 2 * p - i)
            prev = w
        G.add_edge(prev, v)
    for x in X:
        ys = list(X[x])
        for y, z in zip(ys, ys[1:]):
            path(sockets[x, y], sockets[x, z], x, x)
    for x, y in X.edges:
        path(sockets[x, y], sockets[y, x], x, y)
    return G, cell, labels


def boundary(G, A):
    return {v for u in A for v in G[u] if v not in A}


def check_transfer():
    rng = random.Random(13)
    checks = 0
    for X in (nx.complete_graph(6), nx.cycle_graph(8), nx.complete_bipartite_graph(4, 4)):
        N = len(X)
        h = min(len(boundary(X, A)) / len(A)
                for i in range(1, N // 2 + 1) for A in map(set, combinations(X, i)))
        assert h >= 0.5
        for p in (1, 2, 4):
            G, cell, labels = transfer(X, p)
            n = len(G)
            M = 128 * p
            assert nx.is_connected(G) and nx.is_bipartite(G)
            assert max(dict(G.degree()).values()) <= 3
            assert max(nx.core_number(G).values()) <= 2
            assert all(G.degree(v) <= 2 for v in G if v[0] == 'i')
            cross = [(u, v) for u, v in G.edges if cell[u] != cell[v]]
            assert len(cross) == X.number_of_edges()
            assert len({u for edge in cross for u in edge}) == 2 * len(cross)
            for x in X:
                F = [v for v in G if cell[v] == x]
                assert len(F) <= M and nx.is_connected(G.subgraph(F))
            for m in range(1, p + 1):
                for j in range(p + 1):
                    H = G.subgraph(v for v in G if j <= labels[v] < j + m)
                    assert not len(H) or nx.is_forest(H)
            for trial in range(100):
                if trial % 2:
                    full = set(rng.sample(list(X), rng.randrange(N + 1)))
                    A = {v for v in G if cell[v] in full}
                    A ^= set(rng.sample(list(G), rng.randrange(1, min(n, 10))))
                    if len(A) > n // 2:
                        A = set(G) - A
                else:
                    A = set(rng.sample(list(G), rng.randrange(1, n // 2 + 1)))
                F = {x for x in X if all(v in A for v in G if cell[v] == x)}
                E = {x for x in X if all(v not in A for v in G if cell[v] == x)}
                P = set(X) - F - E
                b = len(boundary(G, A))
                other = len(boundary(X, F) & E) if len(F) <= N // 2 else len(boundary(X, E) & F)
                assert b >= len(P) + other
                assert 3 * M * b >= len(A)
                checks += 1
    return checks


def check_pruning():
    # Clique with one leaf per center has expansion >=1/2:
    # a nonempty center subset of size <=p/2 has >=p/2 outside centers;
    # a larger center subset has >=p-b boundary vertices, where b is
    # the number of selected leaves and a+b<=p. Leaves alone expand 1:1.
    p = 512
    G = nx.complete_graph(p)
    G.add_edges_from((i, p + i) for i in range(p))
    n = len(G)
    d = n // 256
    U = set(G)
    R = set()
    for v in range(d):
        U.remove(v)
        assert not boundary(G.subgraph(U), {p + v})
        U.remove(p + v)
        R.add(p + v)
        assert len(boundary(G, R) & U) <= len(R) / 4
        assert len(U) >= 61 * n / 64
        assert nx.eccentricity(G.subgraph(U), p + v + 1) == 3
    return d


if __name__ == '__main__':
    print('PASS rank comparisons:', check_ranks(), flush=True)
    print('PASS sampled transfer subsets:', check_transfer(), flush=True)
    print('PASS online center deletions:', check_pruning(), flush=True)
