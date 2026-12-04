#!/usr/bin/env python3
"""Construct the threshold edge ranking and its pair-compressed labeling.

Pure standard-library diagnostics for universal_tree_gap_order.md. Checks
actual ranking separators, injective integer labels, and edge palettes.
"""

from collections import defaultdict
from heapq import heapify, heappop, heappush
from math import isqrt
import json
import random


class DSU:
    def __init__(self, n):
        self.p = list(range(n))

    def find(self, v):
        while self.p[v] != v:
            self.p[v] = self.p[self.p[v]]
            v = self.p[v]
        return v

    def join(self, u, v):
        u, v = self.find(u), self.find(v)
        if u != v:
            self.p[v] = u


def adjacency(n, edges):
    adj = [[] for _ in range(n)]
    for eid, (u, v) in enumerate(edges):
        adj[u].append((v, eid))
        adj[v].append((u, eid))
    return adj


def threshold_ranking(n, edges):
    if n == 2:
        return [1], 1
    adj = adjacency(n, edges)
    delta = max(map(len, adj))
    assert delta >= 2
    root = next(v for v in range(n) if len(adj[v]) == 1)
    parent, parent_edge, depth = [-1] * n, [-1] * n, [0] * n
    parent[root] = root
    order = [root]
    for v in order:
        for w, eid in adj[v]:
            if w == parent[v]:
                continue
            parent[w], parent_edge[w], depth[w] = v, eid, depth[v] + 1
            order.append(w)
    assert len(order) == n
    cceil = isqrt(4 * n - 1) + 1  # ceil(2 sqrt(n)), exactly
    q = cceil // 2
    residual = [[] for _ in range(n)]
    chunks, cut_edges = [], []
    for v in reversed(order):
        current = [v]
        for w, _ in adj[v]:
            if parent[w] == v:
                current.extend(residual[w])
        if v != root and len(current) >= q:
            chunks.append(current)
            cut_edges.append(parent_edge[v])
        else:
            residual[v] = current
    chunks.append(residual[root])
    assert sum(map(len, chunks)) == n
    assert len(cut_edges) <= (n - 1) // q
    ranks = [0] * (n - 1)
    R = delta + q - 3
    for chunk in chunks:
        members = set(chunk)
        top = min(chunk, key=lambda v: depth[v])
        children = [w for w, _ in adj[top] if parent[w] == top and w in members]
        assert len(children) <= delta - 1
        for j, child in enumerate(children, 1):
            below = residual[child]
            assert 0 < len(below) < q
            for rank, v in enumerate((v for v in below if v != child), 1):
                ranks[parent_edge[v]] = rank
            ranks[parent_edge[child]] = q - 2 + j
    for j, eid in enumerate(cut_edges, 1):
        ranks[eid] = R + j
    assert all(r > 0 for r in ranks)
    assert max(ranks) <= delta + cceil - 4
    return ranks, delta


def verify_ranking(n, edges, ranks):
    for rank in set(ranks):
        dsu = DSU(n)
        for (u, v), r in zip(edges, ranks):
            if r <= rank:
                dsu.join(u, v)
        components = set()
        for (u, _), r in zip(edges, ranks):
            if r == rank:
                component = dsu.find(u)
                assert component not in components
                components.add(component)


def pair_compressed_labels(n, edges, ranks):
    d = (max(ranks) + 1) // 2
    orientation = [0] * len(edges)
    for j in range(1, d + 1):
        dsu = DSU(n)
        for (u, v), rank in zip(edges, ranks):
            if rank < 2 * j - 1:
                dsu.join(u, v)
        quotient = defaultdict(list)
        for eid, ((u, v), rank) in enumerate(zip(edges, ranks)):
            if 2 * j - 1 <= rank <= 2 * j:
                u, v = dsu.find(u), dsu.find(v)
                assert u != v
                quotient[u].append((v, eid))
                quotient[v].append((u, eid))
        assert all(len(neighbors) <= 2 for neighbors in quotient.values())
        for start in list(quotient):
            if len(quotient[start]) != 1 or orientation[quotient[start][0][1]]:
                continue
            v, previous, path_edges = start, -1, []
            while True:
                available = [(w, eid) for w, eid in quotient[v] if eid != previous]
                if not available:
                    break
                assert len(available) == 1
                w, eid = available[0]
                original_u, _ = edges[eid]
                orientation[eid] = 1 if dsu.find(original_u) == v else -1
                path_edges.append(eid)
                v, previous = w, eid
            assert 1 <= len(path_edges) <= 3
    assert all(x in (-1, 1) for x in orientation)
    adj = adjacency(n, edges)
    labels = [None] * n
    labels[0] = 0
    order = [0]
    for v in order:
        for w, eid in adj[v]:
            if labels[w] is not None:
                continue
            u_original, _ = edges[eid]
            sign = orientation[eid] * (1 if v == u_original else -1)
            labels[w] = labels[v] + sign * n ** ((ranks[eid] - 1) // 2)
            order.append(w)
    assert len(set(labels)) == n
    palette = {abs(labels[u] - labels[v]) for u, v in edges}
    assert len(palette) <= d
    assert palette <= {n ** j for j in range(d)}
    return d


def random_tree(n, rng):
    sequence = [rng.randrange(n) for _ in range(n - 2)]
    degrees = [1] * n
    for v in sequence:
        degrees[v] += 1
    leaves = [v for v in range(n) if degrees[v] == 1]
    heapify(leaves)
    edges = []
    for v in sequence:
        leaf = heappop(leaves)
        edges.append((leaf, v))
        degrees[leaf] -= 1
        degrees[v] -= 1
        if degrees[v] == 1:
            heappush(leaves, v)
    edges.append(tuple(leaves))
    return edges


def main():
    rng = random.Random(20261204)
    cases = []
    for n in range(2, 101):
        cases.append((n, [(i, i + 1) for i in range(n - 1)]))
        cases.append((n, [(0, i) for i in range(1, n)]))
        cases.append((n, [((i - 1) // 2, i) for i in range(1, n)]))
        for _ in range(3):
            cases.append((n, random_tree(n, rng)))
    for b in range(1, 31):
        edges = [(0, i) for i in range(1, b + 1)]
        for i in range(1, b + 1):
            edges.extend((i, b + 1 + (i - 1) * b + j) for j in range(b))
        cases.append((b * b + b + 1, edges))
    for n in (256, 511, 1000):
        cases.append((n, random_tree(n, rng)))
    maximum_n = 0
    for n, edges in cases:
        assert len(edges) == n - 1
        ranks, delta = threshold_ranking(n, edges)
        verify_ranking(n, edges, ranks)
        d_upper = pair_compressed_labels(n, edges, ranks)
        sqrtceil = isqrt(n - 1) + 1
        assert d_upper - (delta + 1) // 2 <= sqrtceil - 2
        maximum_n = max(maximum_n, n)
    print(json.dumps({"status": "PASS", "constructed_trees": len(cases),
                      "maximum_order": maximum_n,
                      "checks": ["threshold partition", "edge ranking separators",
                                 "rank-pair paths", "integer label injectivity",
                                 "actual difference palettes", "claimed degree-relative bound"]}, indent=2))


if __name__ == "__main__":
    main()
