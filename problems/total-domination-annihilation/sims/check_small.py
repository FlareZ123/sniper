#!/usr/bin/env python3
"""Finite corroboration, not part of the proof. Requires networkx."""
import itertools
import random
import networkx as nx

def hitting(n, edges):
    edges = set(edges)
    if not edges:
        return 0
    for k in range(1, n+1):
        for xs in itertools.combinations(range(n), k):
            mask = sum(1 << x for x in xs)
            if all(mask & e for e in edges):
                return k
    raise AssertionError("empty edge")

def graph_check():
    count = 0
    for G in nx.graph_atlas_g():
        n = len(G)
        if n < 3 or not nx.is_connected(G):
            continue
        nodes = list(G)
        idx = {v:i for i,v in enumerate(nodes)}
        ds = sorted(dict(G.degree()).values())
        m = G.number_of_edges()
        l, b = ds.count(1), ds.count(2)
        gamma = hitting(n, [sum(1 << idx[w] for w in G.neighbors(v)) for v in nodes])
        a = 0
        prefix = 0
        while a < n and prefix + ds[a] <= m:
            prefix += ds[a]
            a += 1
        d = ds[a]
        assert 6*gamma <= 3*n+2*l+b, (G.edges(), gamma)
        assert gamma <= a+1
        assert gamma <= a+b
        if d >= 3 or (l and (m+l)%2 == 0):
            assert gamma <= a
        if any(len(set(G[u]) & set(G[v])) >= 2 for u,v in itertools.combinations(nodes,2)):
            assert gamma <= a
        count += 1
    print("connected graphs, orders 3..7:", count)

def hypergraph_check():
    rng = random.Random(47)
    for _ in range(20_000):
        n = rng.randint(1,12)
        edges = set()
        for __ in range(rng.randint(0, min(24, (1<<n)-1))):
            size = rng.randint(1,min(5,n))
            edges.add(sum(1<<i for i in rng.sample(range(n),size)))
        w = 2*n + sum(4 if e.bit_count()==1 else 2 if e.bit_count()==2 else 1 for e in edges)
        if w < 6*n:
            assert 6*hitting(n,edges) <= w, (n,edges)
    print("seeded mixed hypergraphs:", 20_000)

if __name__ == "__main__":
    graph_check()
    hypergraph_check()
