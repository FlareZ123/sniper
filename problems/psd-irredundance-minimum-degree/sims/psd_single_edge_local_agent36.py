#!/usr/bin/env python3
"""Literal closure and bounded-residual single-subdivision checks."""
from itertools import combinations
import networkx as nx


def bits(a):
    while a:
        x = a & -a
        yield x.bit_length() - 1
        a ^= x


def adjlist(G):
    G = nx.convert_node_labels_to_integers(G)
    return [sum(1 << v for v in G[u]) for u in G]


def components(A, adj):
    while A:
        C = A & -A
        frontier = C
        while frontier:
            reach = 0
            for u in bits(frontier):
                reach |= adj[u]
            frontier = reach & A & ~C
            C |= frontier
        yield C
        A ^= C


def closure(A, adj):
    V = (1 << len(adj)) - 1
    while True:
        new = A
        for C in components(V ^ A, adj):
            for u in bits(A):
                hit = adj[u] & C
                if hit and hit & (hit - 1) == 0:
                    new |= hit
        if new == A:
            return A
        A = new


def matroid_data(adj):
    n = len(adj)
    V = (1 << n) - 1
    cl = [closure(A, adj) for A in range(V + 1)]
    for A in range(V + 1):
        if cl[A] != A:
            continue
        for x in bits(V ^ A):
            for y in bits(cl[A | (1 << x)] ^ A):
                if not cl[A | (1 << y)] >> x & 1:
                    return None
    r = [0] * (V + 1)
    for A in range(1, V + 1):
        x = A & -A
        r[A] = r[A ^ x] + (not bool(cl[A ^ x] & x))
    dual = [A.bit_count() - r[V] + r[V ^ A] for A in range(V + 1)]
    forts = [A for A in range(1, V + 1) if cl[V ^ A] == V ^ A]
    return dual, forts


def witness_sizes(adj, data):
    dual, forts = data
    edges = [(u, v) for u, v in combinations(range(len(adj)), 2) if adj[u] >> v & 1]
    ans = {}
    for u, v in edges:
        X = (1 << u) | (1 << v)
        H = adj[:]
        H[u] ^= 1 << v
        H[v] ^= 1 << u
        sizes = []
        for A in forts:
            if A & X != X or dual[A] == dual[A ^ X]:
                continue
            if any(C & X == X for C in components(A, H)):
                sizes.append(A.bit_count())
        if sizes:
            ans[u, v] = min(sizes)
    return ans


def subdivide(adj, u, v):
    k = len(adj)
    H = adj[:]
    H[u] ^= (1 << v) | (1 << k)
    H[v] ^= (1 << u) | (1 << k)
    H.append((1 << u) | (1 << v))
    return H


def check(G, literal=True):
    adj = adjlist(G)
    data = matroid_data(adj)
    if data is None:
        return None
    d = data[0][-1]
    bad = witness_sizes(adj, data)
    for s in bad.values():
        assert s <= 2 * d + 1, (d, s)
        if d == 3:
            assert s <= 5, s
    if literal:
        for u, v in combinations(range(len(adj)), 2):
            if adj[u] >> v & 1:
                assert (matroid_data(subdivide(adj, u, v)) is None) == ((u, v) in bad)
    return d, bad


if __name__ == '__main__':
    positives = rank3 = bad_count = rank3_bad = 0
    max_by_rank = {}
    for G in nx.graph_atlas_g():
        if not len(G) or not nx.is_connected(G):
            continue
        result = check(G)
        if result is None:
            continue
        d, bad = result
        positives += 1
        bad_count += len(bad)
        rank3 += d == 3
        rank3_bad += len(bad) if d == 3 else 0
        if bad:
            max_by_rank[d] = max(max_by_rank.get(d, 0), max(bad.values()))
    print('connected atlas positives', positives, 'forbidden single edges', bad_count,
          'rank3 positives', rank3, 'rank3 forbidden edges', rank3_bad,
          'max minimal residual by corank', sorted(max_by_rank.items()))
    # Binary polarity with only central class doubled; both twins have index 6,7.
    points = [1, 2, 3, 4, 5, 6, 7, 7]
    G = nx.Graph()
    G.add_nodes_from(range(len(points)))
    G.add_edges_from((i, j) for i, j in combinations(range(len(points)), 2)
                     if points[i] == points[j] or (points[i] & points[j]).bit_count() & 1)
    d, bad = check(G)
    assert d == 3 and bad[6, 7] == 5
    print('sharp rank3 eight-vertex central twin edge minimum residual', bad[6, 7])
    print('PASS')
