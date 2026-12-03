#!/usr/bin/env python3
"""Constructive bounded-residual and bounded-cover simultaneous obstruction checks."""
from collections import Counter
from itertools import combinations
from random import Random
import networkx as nx
from psd_single_edge_local_agent36 import adjlist, bits, components, closure, matroid_data


def mask(S):
    return sum(1 << x for x in set(S))


def rank_oracle(dual):
    return lambda S: dual[mask(S)]


def cyclic(A, rank):
    return all(rank(A - {v}) == rank(A) for v in A)


def basis(A, rank):
    B = set()
    for x in sorted(A):
        if rank(B | {x}) > len(B):
            B.add(x)
    return B


def fundamental(B, x, rank):
    assert x not in B and rank(B | {x}) == len(B)
    return {x} | {b for b in B if rank((B - {b}) | {x}) == len(B)}


def cyclic_extension(A, Z, rank, span=False):
    assert cyclic(A, rank)
    B = basis(A, rank)
    targets = Z | B if span else Z
    covered = set()
    for x in sorted(targets - B):
        covered |= fundamental(B, x, rank)
    for b in sorted((targets & B) - covered):
        x = next(x for x in sorted(A - B) if b in fundamental(B, x, rank))
        covered |= fundamental(B, x, rank)
    assert Z <= covered <= A and cyclic(covered, rank)
    if span:
        assert rank(covered) == rank(A) and len(covered) <= len(Z) + 2 * len(B)
    else:
        assert len(covered) <= len(Z) + len(B)
    return covered


def partition(H, T):
    return {frozenset(set(c) & T) for c in nx.connected_components(H) if set(c) & T}


def minimal_connector(H, T):
    assert T <= set(H)
    target = partition(H, T)
    Z = set(H)
    for v in sorted(Z - T):
        if partition(H.subgraph(Z - {v}), T) == target:
            Z.remove(v)
    assert partition(H.subgraph(Z), T) == target
    assert all(partition(H.subgraph(Z - {v}), T) != target for v in Z - T)
    return Z


def postorder_extras(H, T, C):
    """Block tree orientation: preseed targets of forces from cover vertices."""
    assert C <= T
    extras = set()
    used = set()
    for comp in nx.connected_components(H):
        K = H.subgraph(comp)
        blocks = list(map(set, nx.biconnected_components(K)))
        if not blocks:
            assert set(comp) <= T
            continue
        cuts = set(nx.articulation_points(K))
        assert set(comp) - cuts <= T
        tree = nx.Graph()
        for i, block in enumerate(blocks):
            tree.add_node(('b', i))
            tree.add_edges_from((('b', i), ('v', a)) for a in block & cuts)
        parent = {('b', 0): None}
        order = [('b', 0)]
        for u in order:
            for v in tree[u]:
                if v not in parent:
                    parent[v] = u
                    order.append(v)
        assert len(order) == len(tree)
        for u in reversed(order[1:]):
            if u[0] != 'b':
                continue
            a = parent[u][1]
            if a in T:
                continue
            neighbors = (blocks[u[1]] - {a}) & set(K[a])
            assert neighbors
            b = min(neighbors, key=lambda x: (x in C, x))
            if b in C:
                assert b not in used
                used.add(b)
                extras.add(a)
    assert len(extras) <= len(C)
    return extras


def force_check(G, T):
    # Use an independently implemented literal PSD closure, not block scheduling.
    vs = sorted(G)
    ids = {x: i for i, x in enumerate(vs)}
    adj = [mask(ids[y] for y in G[x]) for x in vs]
    return closure(mask(ids[x] for x in T), adj) == (1 << len(vs)) - 1


def endpoints(I):
    return {x for e in I for x in e}


def graph_minus(G, A, I):
    H = G.subgraph(A).copy()
    H.remove_edges_from(I)
    return H


def witness(G, A, I, rank):
    X = endpoints(I)
    if not I or not X <= A or not cyclic(A, rank):
        return False
    if len(X) - rank(A) + rank(A - X) > len(I):
        return False
    return nx.number_connected_components(graph_minus(G, A, I)) == nx.number_connected_components(G.subgraph(A))


def compress_fixed(G, A, I, rank):
    assert witness(G, A, I, rank)
    X = endpoints(I)
    H = graph_minus(G, A, I)
    Z = minimal_connector(H, X)
    assert force_check(G.subgraph(Z), X)
    assert len(Z) <= len(X) + rank(Z)
    A1 = cyclic_extension(A, Z, rank)
    assert len(A1) <= len(X) + 2 * rank(A)
    assert witness(G, A1, I, rank)
    return A1


def small_cover(I):
    X = sorted(endpoints(I))
    for k in range(len(X) + 1):
        for C0 in combinations(X, k):
            C = set(C0)
            if all(C.intersection(e) for e in I):
                return C
    raise AssertionError('no cover')


def skeleton(I, C):
    J = nx.Graph(I)
    assert nx.is_forest(J) and all(C.intersection(e) for e in I)
    S = set(C)
    for U in nx.connected_components(J):
        T = sorted(U & C)
        assert T
        if len(T) == 1:
            S.add(min(J[T[0]]))
        else:
            for t in T[1:]:
                S.update(nx.shortest_path(J, T[0], t))
    assert len(S) <= 2 * len(C)
    return S


def compress_cover(G, A, I, C, rank):
    assert witness(G, A, I, rank)
    J = nx.Graph(I)
    assert nx.is_forest(J)
    c = nx.number_connected_components(J)
    k = len(C)
    d = rank(A)
    assert c <= d
    K = cyclic_extension(A, set(), rank, span=True)
    assert len(K) <= 2 * d
    S = skeleton(I, C)
    T = K | S
    H = graph_minus(G, A, I)
    Z = minimal_connector(H, T)
    extras = postorder_extras(H.subgraph(Z), T, C)
    assert force_check(G.subgraph(Z), T | extras)
    assert len(Z) <= len(T) + len(C) + rank(Z) <= 3 * d + 3 * k
    I1 = {e for e in I if set(e) <= Z}
    X1 = endpoints(I1)
    assert X1 == Z & endpoints(I) and nx.number_connected_components(nx.Graph(I1)) == c
    assert cyclic(Z, rank) and rank(Z) == rank(A)
    assert witness(G, Z, I1, rank)
    assert len(I1) <= 3 * d + 3 * k - c
    return Z, I1


def atlas():
    counts = Counter()
    max_support = Counter()
    max_min_fort = Counter()
    reductions = Counter()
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
        E = list(G.edges())
        Xs = [mask(e) for e in E]
        # Sort by descending order to give compression a deliberately large witness.
        rs = [(A, len(list(components(A, adj))), sum(1 << i for i, X in enumerate(Xs) if X & A == X))
              for A in sorted(forts, key=int.bit_count, reverse=True)]
        bad = []
        good = [0]
        counts['bases'] += 1
        for k in range(1, len(E) + 1):
            new = []
            for J in good:
                for i in range(J.bit_length(), len(E)):
                    K = J | (1 << i)
                    if any(B & K == B for B in bad):
                        continue
                    inds = list(bits(K))
                    I = {E[x] for x in inds}
                    X = mask(endpoints(I))
                    H = adj[:]
                    for u, v in I:
                        H[u] ^= 1 << v
                        H[v] ^= 1 << u
                    As = [A for A, ca, es in rs if K & es == K and
                          X.bit_count() - dual[A] + dual[A ^ X] <= k and
                          len(list(components(A, H))) == ca]
                    if not As:
                        new.append(K)
                        continue
                    bad.append(K)
                    counts['minimal bad supports'] += 1
                    max_support[d] = max(max_support[d], k)
                    max_min_fort[d] = max(max_min_fort[d], min(A.bit_count() for A in As))
                    A = set(bits(As[0]))
                    A1 = compress_fixed(G, A, I, rank)
                    reductions['fixed'] += len(A1) < len(A)
                    JI = nx.Graph(I)
                    if nx.is_forest(JI):
                        C = small_cover(I)
                        A2, I2 = compress_cover(G, A, I, C, rank)
                        assert I2 == I  # minimality is global
                        counts['forest compression'] += 1
                        reductions['cover'] += len(A2) < len(A)
                    else:
                        assert nx.is_connected(JI) and all(JI.degree(v) == 2 for v in JI)
                        counts['cycle obstructions'] += 1
            good = new
            if not good:
                break
    print('atlas', dict(counts), 'max support by d', sorted(max_support.items()),
          'max minimal residual by d', sorted(max_min_fort.items()), 'strict residual compressions', dict(reductions))


def random_connector_checks():
    rng = Random(20261203)
    total = strict = extras_total = 0
    for n in (10, 20, 40, 60):
        for p in (0.03, 0.1, 0.3, 0.7):
            for _ in range(20):
                G = nx.fast_gnp_random_graph(n, p, seed=rng.randrange(1 << 32))
                C = set(rng.sample(range(n), rng.randrange(1, min(n, 6))))
                T = C | set(rng.sample(range(n), rng.randrange(1, min(n, 8))))
                I = {e for e in G.edges() if set(e) & C and rng.random() < 0.7}
                H = graph_minus(G, set(G), I)
                Z = minimal_connector(H, T)
                extra = postorder_extras(H.subgraph(Z), T, C)
                assert force_check(G.subgraph(Z), T | extra)
                total += 1
                strict += len(Z) < n
                extras_total += len(extra)
    print('random connector cases', total, 'strict compressions', strict, 'extra seeds', extras_total)


def large_stars():
    # Binary polarity on a cyclic residual consisting of three coordinate classes
    # plus two central copies. Rank is the simple rank-three binary-polarity dual.
    from psd_polarity_subdivision_agent36 import RANK
    for m in (5, 20, 100):
        vs = [1] * m + [2] * m + [4] * m + [7, 7]
        G = nx.Graph()
        G.add_nodes_from(range(len(vs)))
        G.add_edges_from((i, j) for i, j in combinations(range(len(vs)), 2)
                         if vs[i] == vs[j] or (vs[i] & vs[j]).bit_count() & 1)
        rank = lambda S: RANK[mask(vs[i] for i in S)]
        C = {3 * m}
        I = {(v, 3 * m) for v in range(3 * m)}
        A = set(G)
        assert witness(G, A, I, rank)
        Z, I1 = compress_cover(G, A, I, C, rank)
        assert len(Z) <= 6 * rank(A) and len(I1) <= 5 * rank(A)
        print('binary-polarity large star', len(A), 'vertices', len(I), 'edges ->', len(Z), 'vertices', len(I1), 'edges')


if __name__ == '__main__':
    atlas()
    random_connector_checks()
    large_stars()
    print('PASS')
