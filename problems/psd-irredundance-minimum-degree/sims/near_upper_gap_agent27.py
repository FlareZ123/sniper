"""Finite diagnostics for the exact n-5 upper PSD gap classification.
Requires NetworkX and upper_gap_agent27.py in the same directory.
"""
import networkx as nx
from upper_gap_agent27 import parameters, join_clique


def book(k):
    return join_clique(nx.empty_graph(k), 2)


def sparse_families(n):
    # (A) book + leaf at a hub; (B) leaf at a page.
    for attach in (0, 2):
        g = book(n - 3)
        g.add_edge(n - 1, attach)
        yield g
    # (C) book + length-three path between hubs.
    g = book(n - 4)
    g.add_edges_from([(0, n-2), (n-2, n-1), (n-1, 1)])
    yield g
    # (D) triangle with pages on two different edges.
    for a in range(1, (n - 3)//2 + 1):
        b = n - 3 - a
        g = nx.complete_graph(3)
        for v in range(3, 3 + a):
            g.add_edges_from([(v, 0), (v, 1)])
        for v in range(3 + a, 3 + a + b):
            g.add_edges_from([(v, 0), (v, 2)])
        yield g


def dense_families(n):
    m = n - 2
    for t in range(2, m + 1):
        for tree in nx.nonisomorphic_trees(t):
            if all(tree.degree(v) <= 1 or any(tree.degree(w) == 1 for w in tree[v]) for v in tree):
                yield join_clique(nx.disjoint_union(tree, nx.empty_graph(m-t)), 2)


def all_families(n):
    yield from sparse_families(n)
    yield from dense_families(n)
    yield nx.disjoint_union(book(n-3), nx.empty_graph(1))


def main():
    atlas_n = [g for g in nx.graph_atlas_g() if len(g) in (6, 7)]
    exact_counts = {}
    for n in (6, 7):
        cand = list(all_families(n))
        hits = 0
        for g in atlas_n:
            if len(g) != n:
                continue
            (_, _, B, I), _, _ = parameters(g)
            pred = any(nx.is_isomorphic(g, h) for h in cand)
            assert (I - B == n-5) == pred, (n, nx.to_graph6_bytes(g, header=False), I, B)
            hits += pred
        assert hits == len(cand)
        exact_counts[n] = hits
    count = 0
    for n in range(6, 12):
        for g in sparse_families(n):
            (_, Z, B, I), _, _ = parameters(g)
            assert (Z, B, I) == (2, 2, n-3)
            count += 1
        for g in dense_families(n):
            (_, Z, B, I), _, _ = parameters(g)
            assert (Z, B, I) == (3, 3, n-2)
            count += 1
        (_, Z, B, I), _, _ = parameters(nx.disjoint_union(book(n-3), nx.empty_graph(1)))
        assert (Z, B, I) == (3, 3, n-2)
        count += 1
    print(f'PASS atlas={len(atlas_n)} exact_counts={exact_counts} generated={count}')


if __name__ == '__main__':
    main()
