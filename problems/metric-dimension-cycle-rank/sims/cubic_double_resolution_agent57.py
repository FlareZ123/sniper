#!/usr/bin/env python3
"""Deterministic regression for the matching-transversal exchanges in A57.

The theorem is proved for arbitrary order in the manuscript. This checks every
connected cubic graph through order 8 (one representative of each isomorphism class, all transversal starts), plus
seeded larger random graphs and deliberately constructed twin gadgets. The
first-phase implementation searches only the exchanges specified in the proof;
the second phase implements the exact single-mark or six-vertex exchange.
Requires Python 3 and NetworkX. Distances are unweighted integers.
"""
from collections import Counter
from itertools import combinations, product
import argparse
import random
import networkx as nx


def matchdict(edges):
    return {u: v for a, b in edges for u, v in ((a, b), (b, a))}


def matchings(G, remaining=None):
    if remaining is None:
        remaining = set(G)
    if not remaining:
        yield ()
        return
    a = min(remaining)
    for b in sorted(set(G[a]) & remaining):
        for tail in matchings(G, remaining - {a, b}):
            yield ((a, b),) + tail


def validate(G, M, D):
    assert len(M) == len(G) == 2 * len(D)
    assert all(M[M[u]] == u and M[u] in G[u] and (u in D) != (M[u] in D)
               for u in G)


def collisions(G, D):
    groups = {}
    for u in G:
        if u not in D:
            groups.setdefault(frozenset(G[u]) & D, []).append(u)
    return [p for vs in groups.values() for p in combinations(vs, 2)]


def potential(G, D):
    return len(collisions(G, D)), sum((u in D) != (v in D) for u, v in G.edges)


def locate_step(G, M, D, stats):
    """One of the four flips of the common matched 4-cycle must improve."""
    old = potential(G, D)
    u, v = collisions(G, D)[0]
    a, b = M[u], M[v]
    assert a != b and a in G[v] and b in G[u]
    stats[f'collision_size{len(set(G[u]) & D)}'] += 1
    for mark, ins in product((a, b), (u, v)):
        T = (D - {mark}) | {ins}
        N = dict(M)
        other_mark = b if mark == a else a
        other_out = v if ins == u else u
        N.update({mark: ins, ins: mark, other_mark: other_out, other_out: other_mark})
        validate(G, N, T)
        new = potential(G, T)
        if new < old:
            stats['locate_steps'] += 1
            stats['locate_count_drop' if new[0] < old[0] else 'locate_cut_drop'] += 1
            return N, T
    raise AssertionError(('no improving locating flip', list(G.edges), M, D, (u, v)))


def all_distances(G):
    return dict(nx.all_pairs_shortest_path_length(G))


def bad_pairs(d, D):
    # Normalizing by the least coordinate removes exactly uniform offsets.
    groups = {}
    order = sorted(D)
    for v in d:
        vec = [d[v][r] for r in order]
        low = min(vec)
        key = tuple(x - low for x in vec)
        groups.setdefault(key, []).append(v)
    return {frozenset(pair) for vs in groups.values() for pair in combinations(vs, 2)}


def shadow_step(G, M, D, d, stats):
    old = bad_pairs(d, D)
    x, y = sorted(next(iter(old)), key=lambda u: u not in D)
    assert x in D and y not in D and M[y] == x
    assert all(d[r][y] == d[r][x] + 1 for r in D)
    z, q = sorted(set(G[y]) - {x})
    p, w = M[z], M[q]
    assert set(G[x]) == {y, p, w}
    # Any unselected open twin of x is one of y's other two neighbors.
    if set(G[q]) == set(G[x]):
        z, q, p, w = q, z, w, p
    if set(G[z]) != set(G[x]):
        T, N = (D - {x}) | {y}, dict(M)
        stats['single_shadow_steps'] += 1
    else:
        assert set(G[w]) == {x, z, q}
        I = {x, y, z, p, q, w}
        assert len(I) == 6 and not G.has_edge(p, q)
        assert all(M[u] in I for u in I)
        assert D & I == {x, p, w}
        assert D - I
        for r in D - I:
            assert d[r][q] >= d[r][p] + 1
        for u in set(G) - I:
            assert d[u][x] == d[u][p] + 1
        T, N = (D - {p}) | {q}, dict(M)
        N.update({x: p, p: x, y: q, q: y, w: z, z: w})
        stats['gadget_shadow_steps'] += 1
    validate(G, N, T)
    assert not collisions(G, T)
    new = bad_pairs(d, T)
    assert new < old, ('bad-pair repair failed', list(G.edges), M, D, x, y, T, old, new)
    return N, T


def run(G, M, D, stats, d=None):
    validate(G, M, D)
    if d is None:
        d = all_distances(G)
    while collisions(G, D):
        M, D = locate_step(G, M, D, stats)
    while bad_pairs(d, D):
        M, D = shadow_step(G, M, D, d, stats)
    validate(G, M, D)
    stats['starts'] += 1
    return D


def labeled_cubic(n):
    """Each labeled simple 3-regular graph exactly once: fill least residual
    vertex's remaining neighbors from later vertices, decrement their needs."""
    G = nx.empty_graph(n)
    rem = [3] * n
    def fill(i):
        while i < n and rem[i] == 0:
            i += 1
        if i == n:
            yield G.copy()
            return
        k = rem[i]
        for js in combinations([j for j in range(i+1, n) if rem[j] > 0], k):
            rem[i] = 0
            for j in js:
                rem[j] -= 1
                G.add_edge(i, j)
            if all(rem[j] <= sum(rem[l] > 0 for l in range(i+1, n) if l != j)
                   for j in range(i+1, n)):
                yield from fill(i+1)
            for j in js:
                G.remove_edge(i, j)
                rem[j] += 1
            rem[i] = k
    yield from fill(0)


def twin_gadget_insert(G, a, b):
    """Replace edge a--b by a two-port six-vertex gadget. If a--b belonged
    to a matching it may instead be replaced by the appropriate two port
    edges and the two edges pairing the four internal twin vertices."""
    H = G.copy()
    H.remove_edge(a, b)
    x, z, y, w, p, q = range(len(G), len(G) + 6)
    H.add_edges_from([(x,y),(x,w),(z,y),(z,w),(p,x),(p,z),(q,y),(q,w),(a,p),(b,q)])
    assert all(v == 3 for _, v in H.degree())
    return H


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--exhaustive', type=int, default=8)
    ap.add_argument('--random', type=int, default=1200)
    args = ap.parse_args()
    rng = random.Random(570214)
    stats = Counter()
    for n in range(4, args.exhaustive + 1, 2):
        graph_count, conn_count, exercised = 0, 0, 0
        representatives = []
        for G in labeled_cubic(n):
            graph_count += 1
            if not nx.is_connected(G):
                continue
            conn_count += 1
            if n == 4 or (n == 6 and nx.is_bipartite(G)):
                continue  # K4 and K3,3 explicit exceptions
            if any(nx.is_isomorphic(G, H) for H in representatives):
                continue
            representatives.append(G)
            d = all_distances(G)
            for edges in matchings(G):
                M = matchdict(edges)
                for sel in product(*edges):
                    run(G, M, set(sel), stats, d)
                    exercised += 1
        print(f'n={n}: graphs={graph_count} connected={conn_count} representatives={len(representatives)} starts={exercised}', flush=True)
    for i in range(args.random):
        n = rng.choice(list(range(8, 102, 2)))
        G = nx.random_regular_graph(3, n, seed=rng.randrange(2**32))
        if not nx.is_connected(G):
            continue
        if i % 4 == 0:
            G = twin_gadget_insert(G, *rng.choice(list(G.edges)))
        edges = sorted(nx.max_weight_matching(G, maxcardinality=True))
        if len(edges) * 2 != len(G):
            continue
        M = matchdict(edges)
        run(G, M, {rng.choice(e) for e in edges}, stats)
    # Exhaust all starts on 10-vertex graphs obtained from K4 by inserting a
    # twin gadget; specifically target the rare six-vertex shadow repair.
    G = twin_gadget_insert(nx.complete_graph(4), 0, 1)
    d = all_distances(G)
    for edges in matchings(G):
        M = matchdict(edges)
        for sel in product(*edges):
            run(G, M, set(sel), stats, d)
    print(dict(sorted(stats.items())), flush=True)

if __name__ == '__main__':
    main()
