#!/usr/bin/env python3
"""General corank-only simultaneous subdivision compression diagnostics."""
from collections import Counter
from itertools import combinations
import networkx as nx
from psd_single_edge_local_agent36 import adjlist, bits, components, matroid_data
from psd_support_compression_agent36 import (mask, rank_oracle, cyclic, basis,
    cyclic_extension, endpoints, graph_minus, witness, compress_fixed)


def L(d):
    g = 1
    for r in range(1, d + 1):
        g = 4 if r == 1 else 3 * g + 4 * r * r + 4 * r - 5
    return g - 1


def path_edges(P):
    return {tuple(sorted(e)) for e in zip(P, P[1:])}


def runs(P, U):
    out = []
    for x in P:
        if x in U:
            if not out or not out[-1]:
                out.append([x])
            else:
                out[-1].append(x)
        elif out and out[-1]:
            out.append([])
    return [R for R in out if R]


def check_path_decomposition(G, P, rank):
    X = set(P)
    r = rank(X)
    H = graph_minus(G, X, path_edges(P))
    comps = list(map(set, nx.connected_components(H)))
    if len(comps) <= 1:
        return []
    assert len(comps) <= 2 * r
    interiors = []
    all_runs = []
    for U in comps:
        B = {u for u in U if any(v in X - U for v in G[u])}
        T = U - B
        t = rank(T)
        interiors.append(T)
        assert t < r
        # Explicit disjoint-bases certificate in (N|U)/T.
        qr = lambda Y: rank(T | Y) - t
        B1 = basis(B, qr)
        B2 = basis(B - B1, qr)
        assert B <= B1 | B2 and len(B) <= 2 * (rank(U) - t)
        for b in B:
            w = next(v for v in G[b] if v in X - U)
            D = set(G[w]) & U
            assert D <= B and len(D) <= 2 and rank((U - D) | {b}) > rank(U - D)
        R = runs(P, T)
        assert len(R) <= len(B) + 1
        all_runs.extend(R)
    assert sum(rank(T) for T in interiors) == rank(set().union(*interiors)) <= r
    return all_runs


def long_path_obstruction(G, P, rank):
    """Construct an obstruction from a selected path longer than L(rank(P))."""
    X = set(P)
    r = rank(X)
    assert len(P) > L(r) and len(P) == len(X) and r >= 1
    if r == 1:
        Q = P[:4]
        assert witness(G, set(Q), path_edges(Q), rank)
        return set(Q), path_edges(Q)
    if not cyclic(X, rank):
        i = next(i for i, v in enumerate(P) if rank(X - {v}) < r)
        parts = [P[:i], P[i + 1:]]
    else:
        H = graph_minus(G, X, path_edges(P))
        if nx.is_connected(H):
            assert witness(G, X, path_edges(P), rank)
            return X, path_edges(P)
        parts = check_path_decomposition(G, P, rank)
    Q = next(Q for Q in parts if len(Q) > L(rank(set(Q))))
    assert rank(set(Q)) < r
    return long_path_obstruction(G, Q, rank)


def dominating_core(H):
    Q = set()
    independent = set()
    for U in nx.connected_components(H):
        D = {min(U)}
        S = set(D)
        while True:
            covered = D | set().union(*(set(H[x]) for x in D))
            uncovered = U - covered
            if not uncovered:
                break
            w = next(w for w in sorted(uncovered) if set(H[w]) & covered)
            u = min(set(H[w]) & covered)
            assert u not in D and not (set(H[w]) & D)
            D.update((u, w))
            S.add(w)
        assert nx.is_connected(H.subgraph(D)) and len(D) == 2 * len(S) - 1
        assert not H.subgraph(S).number_of_edges()
        Q |= D
        independent |= S
    assert not H.subgraph(independent).number_of_edges()
    return Q, independent


def tree_longest_path(J):
    a = min(J)
    u = max(nx.single_source_shortest_path_length(J, a).items(), key=lambda x: x[1])[0]
    v = max(nx.single_source_shortest_path_length(J, u).items(), key=lambda x: x[1])[0]
    return nx.shortest_path(J, u, v)


def compress_any(G, A, I, rank):
    """Given an arbitrary valid witness, construct a corank-only bounded one."""
    assert witness(G, A, I, rank)
    # Singleton fort components are isolated globally and dual loops; remove them.
    A = {v for v in A if G.degree(v)}
    d = rank(A)
    assert d >= 1 and witness(G, A, I, rank)
    J = nx.Graph(I)
    cycles = nx.cycle_basis(J)
    if cycles:
        P = cycles[0]
        if len(P) > L(d):
            Z, I1 = long_path_obstruction(G, P[:L(d) + 1], rank)
        else:
            I1 = path_edges(P + [P[0]])
            Z = compress_fixed(G, A, I1, rank)
    else:
        c = nx.number_connected_components(J)
        assert c <= d
        long_path = next((P for U in nx.connected_components(J)
                          if len(P := tree_longest_path(J.subgraph(U))) > L(d)), None)
        if long_path is not None:
            Z, I1 = long_path_obstruction(G, long_path[:L(d) + 1], rank)
        else:
            H = graph_minus(G, A, I)
            Q, independent = dominating_core(H)
            # I is a forest, so an H-independent set 2-colors in G.
            colors = nx.bipartite.color(G.subgraph(independent))
            for k in (0, 1):
                U = {v for v, col in colors.items() if col == k}
                assert not G.subgraph(U).number_of_edges() and rank(U) == len(U)
            assert len(independent) <= 2 * d and len(Q) <= 4 * d
            K = cyclic_extension(A, set(), rank, span=True)
            root_neighbors = [(min(U), min(J[min(U)])) for U in nx.connected_components(J)]
            T = Q | K | endpoints(root_neighbors)
            assert len(T) <= 8 * d
            Z = set(T)
            for root, other in root_neighbors:
                U = nx.node_connected_component(J, root)
                for x in T & U:
                    P = nx.shortest_path(J, root, x)
                    assert len(P) <= L(d)
                    Z.update(P)
            I1 = {e for e in I if set(e) <= Z}
            assert endpoints(I1) == Z & endpoints(I)
            assert nx.number_connected_components(nx.Graph(I1)) == c
    assert I1 <= set(I) and Z <= A and witness(G, Z, I1, rank)
    assert len(Z) <= 8 * d * L(d) and len(I1) <= 8 * d * L(d)
    return Z, I1


def atlas():
    stats = Counter()
    max_paths = Counter()
    for G in nx.graph_atlas_g():
        if not len(G) or not nx.is_connected(G):
            continue
        adj = adjlist(G)
        data = matroid_data(adj)
        if data is None:
            continue
        dual, forts = data
        d = dual[-1]
        rank = rank_oracle(dual)
        if d == 0:
            continue
        # Nonneighbor flat, including ranks of all possible added elements.
        for v in G:
            W = set(G) - {v} - set(G[v])
            assert all(rank(W | {x}) > rank(W) for x in set(G) - W)
            stats['nonneighbor flats'] += 1
        E = [tuple(sorted(e)) for e in G.edges()]
        idx = {e: i for i, e in enumerate(E)}
        em = [mask(e) for e in E]
        residuals = [(A, len(list(components(A, adj))), sum(1 << i for i, X in enumerate(em) if A & X == X))
                     for A in sorted(forts, key=int.bit_count, reverse=True)]
        bad = []
        good = [0]
        for k in range(1, len(E) + 1):
            new = []
            for S in good:
                for i in range(S.bit_length(), len(E)):
                    J = S | 1 << i
                    if any(B & J == B for B in bad):
                        continue
                    I = {E[x] for x in bits(J)}
                    X = mask(endpoints(I))
                    H = adj[:]
                    for u, v in I:
                        H[u] ^= 1 << v
                        H[v] ^= 1 << u
                    A = next((A for A, ca, es in residuals if J & es == J and
                              X.bit_count() - dual[A] + dual[A ^ X] <= k and
                              len(list(components(A, H))) == ca), None)
                    if A is None:
                        new.append(J)
                    else:
                        bad.append(J)
                        Z, I1 = compress_any(G, set(bits(A)), I, rank)
                        assert I1 == I  # no smaller global obstruction in a minimum support
                        stats['minimal supports'] += 1
                        stats['strict residual shrinkages'] += len(Z) < A.bit_count()
            good = new
            if not good:
                break
        def visit(P, I):
            r = rank(set(P))
            if len(P) >= 2:
                stats['ordered simple paths'] += 1
                if cyclic(set(P), rank) and check_path_decomposition(G, P, rank):
                    stats['nonempty interior decompositions'] += 1
                if not any(B & I == B for B in bad):
                    assert len(P) <= L(r)
                    max_paths[r] = max(max_paths[r], len(P))
                    stats['admissible ordered paths'] += 1
            for x in G[P[-1]]:
                if x not in P:
                    e = tuple(sorted((P[-1], x)))
                    visit(P + [x], I | 1 << idx[e])
        for v in G:
            visit([v], 0)
        stats['nontrivial bases'] += 1
    print('atlas', dict(stats), 'max admissible path vertices by path rank', sorted(max_paths.items()))


def large_examples():
    n = 302
    G = nx.complete_graph(n)
    rank = lambda S: int(bool(S))
    A = set(G)
    for I in (path_edges(list(G)), path_edges(list(G) + [0])):
        Z, I1 = compress_any(G, A, I, rank)
        assert len(Z) == 4 and len(I1) == 3
        print('rank-one long path/cycle', len(I), 'edges ->', len(Z), 'vertices', len(I1), 'edges')
    # A true-twin inflation of the rank-two C4 quotient. Take a cyclic residual
    # of two adjacent inflated classes, and a depth-two selected tree on one.
    m = 150
    cl = [0] * (2 * m + 1) + [1, 1, 2, 3]
    G = nx.Graph()
    G.add_nodes_from(range(len(cl)))
    G.add_edges_from((i, j) for i, j in combinations(range(len(cl)), 2)
                     if cl[i] == cl[j] or (cl[i] - cl[j]) % 4 in (1, 3))
    A = set(range(2 * m + 3))
    rank = lambda S: min(2, len({cl[i] for i in S}))
    I = {(0, 2 * i + 1) for i in range(m)} | {(2 * i + 1, 2 * i + 2) for i in range(m)}
    Z, I1 = compress_any(G, A, I, rank)
    assert len(I) == 300 and len(Z) <= 8 * 2 * L(2)
    print('rank-two depth-two tree', len(A), 'vertices', len(I), 'edges ->', len(Z), 'vertices', len(I1), 'edges')
    print('path bounds', [L(d) for d in range(1, 8)])


if __name__ == '__main__':
    atlas()
    large_examples()
    print('PASS')
