#!/usr/bin/env python3
"""Literal minimum zero-forcing closure vs diamond / Hamming tests on trees.
Usage: python diamond_reconfig_agent32.py [max_order]; needs networkx.
No path-cover equivalence is used in the literal oracle.
"""
import itertools as it
import sys
import networkx as nx

def minimum_sets(g):
    n = len(g)
    g = nx.convert_node_labels_to_integers(g)
    N = [sum(1 << j for j in g[i]) for i in range(n)]
    full = (1 << n) - 1
    for k in range(1, n + 1):
        out = []
        for c in it.combinations(range(n), k):
            s = b = sum(1 << i for i in c)
            while b != full:
                w = 0
                for i in range(n):
                    if (b >> i) & 1:
                        t = N[i] & ~b
                        if t and not (t & (t - 1)):
                            w |= t
                if not w:
                    break
                b |= w
            if b == full:
                out.append(s)
        if out:
            return g, out
    raise AssertionError('full set must force')

def prescribed_cover(g):
    h = g.copy()
    factors = []
    for v in g:
        leaves = [u for u in g[v] if g.degree(u) == 1]
        if len(leaves) >= 3:
            factors.append(len(leaves))
            h.remove_nodes_from(leaves[2:])
    root = next(iter(h))
    parent = {v: u for u, v in nx.dfs_edges(h, root)}
    residual = {v: min(2, d) for v, d in h.degree()}
    F = nx.Graph()
    F.add_nodes_from(h)
    for v in nx.dfs_postorder_nodes(h, root):
        b = residual[v]
        if v == root:
            if b != 0:
                return None
        elif b not in (0, 1):
            return None
        elif b:
            u = parent[v]
            F.add_edge(u, v)
            residual[u] -= 1
    a = sum(len(c) >= 2 for c in nx.connected_components(F)) - len(factors)
    return [2] * a + factors

def diamond_center(A, s):
    for b in A[s]:
        common = A[b] & A[s]
        for a in common:
            if common - A[a] - {a}:
                return True
    return False

def run(limit):
    total = interior = diamonds = leaf_bad_sets = triangles = 0
    for n in range(1, limit + 1):
        row = [0, 0, 0, 0, 0]
        trees = [nx.empty_graph(1)] if n == 1 else nx.nonisomorphic_trees(n)
        for g in trees:
            g, B = minimum_sets(g)
            A = {s: set() for s in B}
            lookup = set(B)
            for s in B:
                for i in range(n):
                    if not (s >> i) & 1:
                        continue
                    for j in range(n):
                        if (s >> j) & 1:
                            continue
                        t = s ^ (1 << i) ^ (1 << j)
                        if t in lookup:
                            A[s].add(t)
            centers = {s for s in B if diamond_center(A, s)}
            triangle = any(A[s] & A[t] for s in B for t in A[s])
            F = prescribed_cover(g)
            assert (F is None) == bool(centers), (n, g.edges(), B)
            assert triangle == (F is None or any(f >= 3 for f in F)), (n, g.edges())
            if F is not None:
                count = 1
                for f in F:
                    count *= f
                assert len(B) == count
                assert all(len(A[s]) == sum(f - 1 for f in F) for s in B)
            if n > 1:
                nonleaf = sum(1 << v for v in g if g.degree(v) > 1)
                for s in B:
                    if s & nonleaf:
                        assert s in centers, (n, g.edges(), s)
                        row[3] += 1
            row[0] += 1
            row[1] += F is not None
            row[2] += bool(centers)
            row[4] += triangle
        total += row[0]; interior += row[1]; diamonds += row[2]; leaf_bad_sets += row[3]; triangles += row[4]
        print(n, *row, flush=True)
    print('PASS', total, 'trees;', interior, 'interior;', diamonds, 'diamond-containing;', leaf_bad_sets, 'nonleaf sets all diamond centers;', triangles, 'triangle-containing')

if __name__ == '__main__':
    run(int(sys.argv[1]) if len(sys.argv) > 1 else 12)
