#!/usr/bin/env python3
"""Independent exact finite diagnostics of all-graph elimination theorem.
Dependency: networkx, graph_atlas_g() (all 1253 unlabelled graphs <=7 vertices).
Proof does not require enumeration."""
from functools import lru_cache
from itertools import combinations
import networkx as nx

@lru_cache(None)
def vertex_splittable(gens):
    if len(gens) <= 1:
        return True
    support = 0
    for a in gens:
        support |= a
    while support:
        v = support & -support
        support ^= v
        A = tuple(sorted(a ^ v for a in gens if a & v))
        B = tuple(a for a in gens if not a & v)
        if (all(any((a & b) == a for a in A) for b in B)
                and vertex_splittable(A) and vertex_splittable(B)):
            return True
    return False

def good(G, v, t):
    S = set(G) - {v} - set(G[v])
    return all(len(c) < t for c in nx.connected_components(G.subgraph(S)))

def elimination(G, t):
    G = G.copy()
    while G:
        v = next((v for v in G if good(G, v, t)), None)
        if v is None:
            return False
        G.remove_node(v)
    return True

def ideal(G, t):
    return tuple(sorted(sum(1 << v for v in C)
                        for C in combinations(G, t)
                        if nx.is_connected(G.subgraph(C))))

def tgap(G, gens):
    for i, a in enumerate(gens):
        for b in gens[i+1:]:
            if not (a & b) and not any((a >> u & 1 and b >> v & 1)
                    or (a >> v & 1 and b >> u & 1) for u, v in G.edges):
                return False
    return True

def main():
    roots = full = chordal = 0
    for G in nx.graph_atlas_g():
        if not G:
            continue
        is_chordal = nx.is_chordal(G)
        for t in range(2, len(G)+1):
            gens = ideal(G, t)
            assert vertex_splittable(gens) == elimination(G, t), (G.edges, t)
            full += 1
            for v in G:
                root = tuple(sorted(g ^ (1 << v) for g in gens if g >> v & 1))
                assert vertex_splittable(root), (G.edges, t, v)
                roots += 1
            if is_chordal and tgap(G, gens):
                assert elimination(G, t), (G.edges, t)
                chordal += 1
    H = nx.petersen_graph()
    G = nx.complement(H)
    assert all(not good(G, v, 3) for v in G)
    assert not vertex_splittable(ideal(G, 3))
    assert elimination(G, 4)
    print('PASS: all-graph ideal comparisons', full, 'rooted ideals', roots,
          'chordal t-gap-free cases', chordal, 'Petersen exact t=3/4')

if __name__ == '__main__':
    main()
