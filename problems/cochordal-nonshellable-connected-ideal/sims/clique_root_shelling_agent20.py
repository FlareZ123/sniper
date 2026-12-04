#!/usr/bin/env python3
"""Independent finite diagnostic for the clique-root shelling theorem.
Requires networkx for its graph atlas; exact integer F2 homology throughout.
"""
from itertools import combinations
import random
import networkx as nx


def bits(s):
    while s:
        x = s & -s
        yield x
        s ^= x


def subs(s):
    t = s
    while True:
        yield t
        if not t:
            break
        t = (t - 1) & s


def adj_union(adj, mask):
    out = 0
    for x in bits(mask):
        out |= adj[x.bit_length() - 1]
    return out


def connected(adj, mask):
    if not mask:
        return False
    seen = mask & -mask
    while True:
        nxt = seen | (adj_union(adj, seen) & mask)
        if nxt == seen:
            return seen == mask
        seen = nxt


def all_faces(facets):
    return {f for facet in facets for f in subs(facet)}


def rank_f2(columns):
    pivots = {}
    for col in columns:
        while col:
            p = col.bit_length() - 1
            if p not in pivots:
                pivots[p] = col
                break
            col ^= pivots[p]
    return len(pivots)


def is_cm(facets):
    if not facets:
        return False
    dim = facets[0].bit_count() - 1
    faces = all_faces(facets)
    for t in faces:
        ld = dim - t.bit_count()
        if ld <= 0:
            continue
        lf = [f ^ t for f in faces if f & t == t]
        layers = [[f for f in lf if f.bit_count() == j] for j in range(ld + 2)]
        ranks = [0]
        for j in range(1, ld + 2):
            prev = {f: i for i, f in enumerate(layers[j-1])}
            ranks.append(rank_f2(sum(1 << prev[f ^ x] for x in bits(f)) for f in layers[j]))
        for j in range(1, ld + 1):
            if len(layers[j]) != ranks[j] + ranks[j+1]:
                return False
    return True


def shelling(order):
    for i, f in enumerate(order):
        prev = order[:i]
        ridges = [f & g for g in prev if (f & g).bit_count() == f.bit_count() - 1]
        for g in prev:
            assert any(f & g & ~h == 0 for h in ridges), (f, g, ridges)


def edge_connected(edges):
    if not edges:
        return False
    seen = edges[0]
    while True:
        nxt = seen
        for f in edges:
            if f & seen:
                nxt |= f
        if nxt == seen:
            return all(f & ~seen == 0 for f in edges)
        seen = nxt


def clique_order(adj, full, q, facets):
    def word(f):
        s = full ^ f
        p = 0
        out = []
        while p != s:
            choices = (q | adj_union(adj, p)) & s & ~p
            assert choices
            x = choices & -choices
            out.append(x)
            p |= x
        return out
    return sorted(facets, key=word)


def check(adj, full, q, facets):
    a = [f for f in facets if f & q != q]
    b = [f ^ q for f in facets if f & q == q]
    if not b:
        shelling(clique_order(adj, full, q, a))
        return 0
    assert all(f.bit_count() == 2 for f in b)
    if not a:
        # Pure connected graph, with the common simplex joined to it.
        todo = b[:]
        order = [todo.pop()]
        seen = order[0]
        while todo:
            x = next(f for f in todo if f & seen)
            todo.remove(x)
            order.append(x)
            seen |= x
        shelling([q | f for f in order])
        return 0
    good = {f: adj_union(adj, full ^ q ^ f) & q for f in b}
    active = 0
    for s in good.values():
        active |= s
    assert active
    base_faces = all_faces(b)
    assert edge_connected(b)
    # Check every face of the intersection, not just its maximal ridges.
    actual = all_faces(a) & all_faces([q | f for f in b])
    predicted = all_faces([(q ^ i) | f for f in b for i in bits(good[f])])
    assert actual == predicted
    # Verify all common-good intersections, including isolated-vertex exclusion.
    lfaces = {i: all_faces([f for f in b if good[f] & i]) for i in bits(active)}
    count = 0
    for j in subs(active):
        if not j:
            continue
        common = set.intersection(*(lfaces[i] for i in bits(j)))
        edges = [f for f in b if good[f] & j == j]
        assert edge_connected(edges)
        assert all_faces(edges) == common
        count += 1
    order = []
    seen = 0
    for s in sorted(set(good.values()), key=lambda s: (-s.bit_count(), s)):
        todo = [f for f in b if good[f] == s]
        while todo:
            f = next(f for f in todo if not order or f & seen)
            order.append(f)
            seen |= f
            todo.remove(f)
    assert len(order) == len(b)
    shelling(clique_order(adj, full, q, a) + [q | f for f in order])
    return count


def masks(n, k):
    return [sum(1 << i for i in c) for c in combinations(range(n), k)]


def adjacency(g):
    return [sum(1 << j for j in g.neighbors(i)) for i in range(len(g))]


def is_clique(adj, q):
    return all((q ^ i) & ~adj[i.bit_length() - 1] == 0 for i in bits(q))


def run():
    rng = random.Random(20261204)
    instances = []
    for g in nx.graph_atlas_g():
        n = len(g)
        for r in range(2, n-2):
            instances.append((g, r, None))
    for n in range(8, 13):
        for _ in range(100):
            qn = rng.randint(1, min(n-4, 5))
            r = n-qn-2
            q = (1 << qn)-1
            g = nx.gnp_random_graph(n, rng.uniform(.12,.85), seed=rng.randrange(2**32))
            g.add_edges_from(combinations(range(qn), 2))
            instances.append((g, r, q))
    counts = [0,0,0,0,0]
    for g, r, forced in instances:
        n = len(g)
        full = (1 << n)-1
        adj = adjacency(g)
        qn = n-r-2
        qs = [forced] if forced is not None else [q for q in masks(n, qn) if is_clique(adj,q)]
        if not qs:
            continue
        counts[0] += 1
        facets = [full ^ s for s in masks(n,r) if connected(adj,s)]
        if not facets or not is_cm(facets):
            continue
        counts[1] += 1
        for q in qs:
            counts[2] += 1
            k = check(adj,full,q,facets)
            counts[3] += bool(k)
            counts[4] += k
    print('graph-degree instances, CM instances, clique orders, nontrivial intersections, common-good checks:', *counts)


if __name__ == '__main__':
    run()
