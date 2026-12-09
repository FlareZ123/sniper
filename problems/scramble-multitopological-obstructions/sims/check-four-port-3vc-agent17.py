#!/usr/bin/env python3
"""Finite diagnostics for the singleton-return adaptive deletion lemma.
Requires NetworkX. Atlas graphs are finite examples, not the proof.
"""
from itertools import combinations
import networkx as nx


def subsets(seq, k):
    return map(frozenset, combinations(seq, k))


def check(G, P):
    V = frozenset(G)
    E = [tuple(sorted(e)) for e in G.edges()]
    for i, e in enumerate(E):
        G.edges[e]['w'] = (1 << len(E)) + (1 << i)
    singleton = {r: [] for r in P}
    pairs = []
    for k in range(1, len(V)):
        for U in subsets(V, k):
            boundary = frozenset(e for e in E if (e[0] in U) != (e[1] in U))
            if len(boundary) != 3:
                continue
            mask = U & P
            if len(mask) == 1:
                singleton[next(iter(mask))].append((U, boundary))
            elif len(mask) == 2:
                pairs.append(boundary)
    protected = set()
    paths = []
    for r, s in combinations(sorted(P), 2):
        paths.append(nx.shortest_path(G.subgraph(V - (P - {r, s})), r, s, weight='w'))
    for r in P:
        cuts = sorted(singleton[r], key=lambda x: len(x[0]))
        assert all(U < W for (U, _), (W, _) in zip(cuts, cuts[1:]))
        if not cuts:
            continue
        protected.update(cuts[-1][1])
        eligible = [(U, bd) for U, bd in cuts
                    if any((set(e) - U) - P for e in bd)]
        if eligible:
            U, bd = eligible[-1]
            w = min(v for e in bd for v in set(e) - U - P)
            paths.append(nx.shortest_path(G.subgraph(V - (P - {r})), r, w, weight='w'))
    for path in paths:
        protected.update(tuple(sorted(e)) for e in zip(path, path[1:]))
    for a, b in combinations(paths, 2):
        common = set(a) & set(b)
        if common:
            ia = [i for i, v in enumerate(a) if v in common]
            ib = [i for i, v in enumerate(b) if v in common]
            assert len(ia) == ia[-1] - ia[0] + 1
            assert len(ib) == ib[-1] - ib[0] + 1
            assert a[ia[0]:ia[-1]+1] in (b[ib[0]:ib[-1]+1], b[ib[0]:ib[-1]+1][::-1])
    pair_edges = set().union(*pairs)
    tests = edges = mixed = 0
    for e in E:
        if e in protected:
            continue
        bad = {r: [U for U, bd in singleton[r] if e in bd] for r in P}
        bad = {r: us for r, us in bad.items() if us}
        assert len(bad) <= 1
        H = G.copy()
        H.remove_edge(*e)
        edges += 1
        mixed += e not in pair_edges
        for k in range(4):
            for X in subsets(V, k):
                components = list(nx.connected_components(H.subgraph(V-X)))
                if k <= 2:
                    assert any(len(C & P) >= 4-k for C in components)
                else:
                    assert any(any(r not in bad or all(C-U for U in bad[r])
                                   for r in C & P) for C in components)
                tests += 1
    return edges, mixed, tests


def main():
    graphs = instances = edges = mixed = tests = 0
    for G in nx.graph_atlas_g():
        n = len(G)
        if not 4 <= n <= 7 or min(dict(G.degree()).values()) < 3 or nx.node_connectivity(G) < 3:
            continue
        graphs += 1
        # All choices through six vertices; deterministic 3 of 35 at seven.
        ports = list(subsets(sorted(G), 4))
        if n == 7:
            ports = ports[::12]
        for P in ports:
            e, m, t = check(G, P)
            instances += 1
            edges += e
            mixed += m
            tests += t
    # Explicit three-edge-seam chains of K4 bags, including singleton and pair masks.
    for bags in (2, 3):
        G = nx.Graph()
        for b in range(bags):
            G.add_edges_from(combinations(range(4*b, 4*b+4), 2))
        for b in range(bags-1):
            G.add_edges_from((4*b+i, 4*(b+1)+i) for i in range(3))
        assert nx.node_connectivity(G) == 3
        graphs += 1
        for P in (frozenset((0, 3, 4*(bags-1), 4*bags-1)),
                  frozenset((3, 4*(bags-1), 4*(bags-1)+1, 4*bags-1))):
            e, m, t = check(G, P)
            instances += 1
            edges += e
            mixed += m
            tests += t
    print(f'PASS graphs={graphs} root_sets={instances} unprotected_edges={edges} mixed_regime_edges={mixed} deletion_sets={tests}')


if __name__ == '__main__':
    main()
