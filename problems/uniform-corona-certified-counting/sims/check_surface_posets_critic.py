#!/usr/bin/env python3
"""Finite diagnostics of the rotation-aware surface-poset corona construction.
Requires NetworkX 3.6.1. Not a proof of the unbounded embedding theorem.
"""
from collections import Counter
from itertools import combinations
import random
import networkx as nx


def realize(dag):
    cover = nx.transitive_reduction(dag)
    cg = cover.to_undirected()
    n = len(cg)
    h = nx.Graph()
    if n == 0:
        for p in ("p", "q"):
            h.add_node(p, shore=0)
        for r in ("r0", "r1", "r2"):
            h.add_node(r, shore=1)
            for p in ("p", "q"):
                h.add_edge(p, r, mark="U" if r == "r0" else "M")
        return h, cover, {}

    aug = cg.copy()
    reps = [min(c) for c in nx.connected_components(cg)]
    links = list(zip(reps, reps[1:]))
    aug.add_edges_from(links)
    planar, embedding = nx.check_planarity(aug)
    order = {v: list(embedding.neighbors_cw_order(v)) if planar else sorted(aug[v])
             for v in aug}
    k = {v: len(order[v]) + 2 for v in aug}
    idx = {v: {w: i for i, w in enumerate(order[v])} for v in aug}
    def main(v, i, side):
        return ("main", v, i, side)
    def edge(a, b, mark):
        assert a != b and a in h and b in h and not h.has_edge(a, b)
        assert h.nodes[a]["shore"] != h.nodes[b]["shore"]
        h.add_edge(a, b, mark=mark)
    used = set()
    for v in aug:
        for i in range(k[v]):
            for side in (0, 1):
                h.add_node(main(v, i, side), shore=side)
        for i in range(k[v]):
            edge(main(v, i, 0), main(v, i, 1), "U")
            edge(main(v, (i+1) % k[v], 0), main(v, i, 1), "M")
    for u, v in cover.edges():
        a, b = main(u, idx[u][v], 1), main(v, idx[v][u], 0)
        assert a not in used and b not in used
        used.update((a, b)); edge(a, b, "M")
    pads = {}
    for v in aug:
        for i in range(k[v]):
            for side in (0, 1):
                port = main(v, i, side)
                if port in used:
                    continue
                p, q, r0, r1, r2 = [("pad", v, i, side, t) for t in range(5)]
                for a in (p, q):
                    h.add_node(a, shore=side)
                for a in (r0, r1, r2):
                    h.add_node(a, shore=1-side)
                for a in (p, q):
                    for r in (r0, r1, r2):
                        edge(a, r, "U" if r == r0 else "M")
                edge(port, r0, "M")
                pads[port] = (p, r1)
    for u, v in links:
        p, r = pads[main(u, idx[u][v], 0)]
        pp, rr = pads[main(v, idx[v][u], 0)]
        assert h[p][r]["mark"] == h[pp][rr]["mark"] == "M"
        h.remove_edge(p, r); h.remove_edge(pp, rr)
        edge(p, rr, "M"); edge(pp, r, "M")
    return h, cover, {v: {main(v, i, s) for i in range(k[v]) for s in (0, 1)} for v in aug}


def extract(h):
    d = nx.DiGraph()
    d.add_nodes_from(h)
    md = Counter()
    for a, b, data in h.edges(data=True):
        if h.nodes[a]["shore"] == 1:
            a, b = b, a
        if data["mark"] == "M":
            md[a] += 1; md[b] += 1; d.add_edge(b, a)
        else:
            d.add_edge(a, b)
    assert max(md.values(), default=0) <= 2
    f1 = set(); f0 = set()
    for a in h:
        if md[a] < 2:
            if h.nodes[a]["shore"] == 0:
                f1.update(nx.descendants(d, a)); f1.add(a)
            else:
                f0.update(nx.ancestors(d, a)); f0.add(a)
    assert not (f0 & f1)
    free = set(h) - f1 - f0
    assert all(not (set(nx.descendants(d, a)) & f0) for a in free)
    sc = nx.condensation(d.subgraph(free))
    return nx.transitive_reduction(sc), sc.graph["mapping"], free


def check(dag):
    h, cover, blocks = realize(dag)
    assert nx.is_connected(h) and nx.is_bipartite(h)
    assert set(dict(h.degree()).values()) <= {2, 3}
    planar = nx.check_planarity(cover.to_undirected())[0]
    assert nx.check_planarity(h)[0] == planar
    p, mapping, free = extract(h)
    assert free == set().union(*blocks.values())
    labels = {}
    for v, block in blocks.items():
        c = {mapping[a] for a in block}
        assert len(c) == 1
        labels[c.pop()] = v
    assert len(labels) == len(blocks) == len(p)
    assert {(labels[a], labels[b]) for a, b in p.edges()} == set(cover.edges())
    return planar


def orient(g, order):
    i = {v: j for j, v in enumerate(order)}
    d = nx.DiGraph(); d.add_nodes_from(g)
    d.add_edges_from((u,v) if i[u]<i[v] else (v,u) for u,v in g.edges())
    return d


def main():
    rng = random.Random(20261209)
    stats = Counter()
    for g in nx.graph_atlas_g():
        if len(g) > 5:
            continue
        order = list(g)
        for _ in range(2):
            stats["planar" if check(orient(g,order)) else "nonplanar"] += 1
            rng.shuffle(order)
    for n in range(8,11):
        for p in (0.15,0.3,0.55,0.8):
            for _ in range(3):
                g = nx.gnp_random_graph(n,p,seed=rng.randrange(1<<32))
                order = list(g); rng.shuffle(order)
                stats["planar" if check(orient(g,order)) else "nonplanar"] += 1
    # Nonplanar height-two obstructions; one-subdivision of K5.
    for a,b in ((3,3),(3,4),(4,4),(5,5)):
        g=nx.complete_bipartite_graph(a,b)
        assert not check(orient(g,list(g)))
        stats["nonplanar"]+=1
    d=nx.DiGraph(); d.add_nodes_from(range(5))
    for j,(a,b) in enumerate(combinations(range(5),2),5):
        d.add_edges_from(((a,j),(b,j)))
    assert not check(d); stats["nonplanar"]+=1
    print(dict(stats), "total", sum(stats.values()), "PASS")

if __name__ == "__main__":
    main()
