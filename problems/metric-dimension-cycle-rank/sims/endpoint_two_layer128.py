#!/usr/bin/env python3
"""Constructive two-layer BFS endpoint-selection theorem.

Every incidence set is a nonempty labelled sink with >=2 branches.
Duplicate neighbourhoods are allowed. The sole graph assumptions are
connectivity of the incidence graph and the specified BFS parent per sink.
The algorithm is a bipartite matching of cotree tree-components to twin
classes, then an endpoint matching. The exceptional complete cases have
literal constructive choices. Validation uses actual BFS distances.
"""
from itertools import combinations, combinations_with_replacement, product
from collections import defaultdict
import argparse
import networkx as nx


def construct(n, neighbourhoods, parents, gate=None):
    m = len(neighbourhoods)
    B, E = set(range(n)), set(range(n, n+m))
    # root is -1, all other vertices are integers.
    edges = [(b, n+i) for i, N in enumerate(neighbourhoods)
             for b in N if b != parents[i]]
    complete = all(len(N) == n for N in neighbourhoods)
    assert n >= 2 and m >= 1
    assert all(len(N) >= 2 and parents[i] in N
               for i, N in enumerate(neighbourhoods))
    if complete and (n == 2 or m == 1):
        assert gate in B | E
        # All except at most one of each side marked, with one side full.
        if m == 1:
            if gate == n or gate == parents[0]:
                chosen = [b for b, e in edges]
            else:
                chosen = [e if b == gate else b for b, e in edges]
        else:  # n == 2
            if gate in E:
                chosen = [b if e == gate else e for b, e in edges]
            else:
                ix = next((i for i, (b, e) in enumerate(edges) if b != gate), None)
                chosen = [b if i == ix else e for i, (b, e) in enumerate(edges)]
        return edges, chosen

    C = nx.Graph()
    C.add_nodes_from(B | E)
    C.add_edges_from(edges)
    comps = list(nx.connected_components(C))
    comp = {v: i for i, Q in enumerate(comps) for v in Q}
    tree = {i for i, Q in enumerate(comps) if C.subgraph(Q).number_of_edges() == len(Q)-1}
    classes = defaultdict(list)
    for b in B:
        classes[tuple(i for i, N in enumerate(neighbourhoods) if b in N)].append(b)
    # Every class spans at most two cotree components. Match each tree
    # component with a distinct class meeting it; the proof ensures this.
    H = nx.Graph()
    left = {('C', i) for i in tree}
    H.add_nodes_from(left)
    for j, T in enumerate(classes.values()):
        ids = {comp[b] for b in T}
        assert len(ids) <= 2
        for i in ids & tree:
            H.add_edge(('C', i), ('T', j))
    matching = nx.algorithms.bipartite.maximum_matching(H, top_nodes=left)
    assert left <= matching.keys(), (n, neighbourhoods, parents, tree, matching)
    classlist = list(classes.values())
    omitted = {next(b for b in classlist[matching[('C', i)][1]] if comp[b] == i)
               for i in tree}
    want = (B | E) - omitted
    # Orient an arbitrary spanning unicyclic subgraph in each cyclic
    # component, or root each tree at its omitted branch. Equivalently,
    # match each desired mark to a distinct incident cotree edge.
    H2 = nx.Graph()
    left2 = {('v', v) for v in want}
    H2.add_nodes_from(left2)
    for i, (b, e) in enumerate(edges):
        for v in (b, e):
            if v in want:
                H2.add_edge(('v', v), ('e', i))
    match2 = nx.algorithms.bipartite.maximum_matching(H2, top_nodes=left2)
    assert left2 <= match2.keys()
    chosen = [None] * len(edges)
    for v in want:
        chosen[match2[('v', v)][1]] = v
    for i, (b, e) in enumerate(edges):
        if chosen[i] is None:
            chosen[i] = b if b in want else e
    assert set(chosen) == want
    return edges, chosen


def check(n, N, parents, gate=None, bfs=True):
    edges, chosen = construct(n, N, parents, gate)
    assert len(chosen) == sum(map(len, N))-len(N)
    assert all(x in e for e, x in zip(edges, chosen))
    marks = {-1, *chosen}
    if gate is not None:
        marks.add(gate)
    G = nx.Graph()
    G.add_edges_from((-1, b) for b in range(n))
    G.add_edges_from((b, n+i) for i, Q in enumerate(N) for b in Q)
    D = dict(nx.all_pairs_shortest_path_length(G))
    if bfs:
        codes = [tuple(D[v][s]-D[v][-1] for s in marks) for v in G]
        assert len(set(codes)) == len(G), (N, parents, gate, chosen, codes)
    return len(G)


def run(nmax=4, mmax=4):
    cases = vertices = incidence = 0
    for n in range(2, nmax+1):
        options = [frozenset(c) for k in range(2, n+1)
                   for c in combinations(range(n), k)]
        for m in range(1, mmax+1):
            # Relabeling sinks does not affect the theorem; use multisets.
            for N in combinations_with_replacement(options, m):
                H = nx.Graph()
                H.add_nodes_from(range(n+m))
                H.add_edges_from((b, n+i) for i, Q in enumerate(N) for b in Q)
                if not nx.is_connected(H):
                    continue
                incidence += 1
                complete = all(len(Q) == n for Q in N)
                for parents in product(*[sorted(Q) for Q in N]):
                    gates = range(n+m) if complete and (n == 2 or m == 1) else [None]
                    for gate in gates:
                        vertices += check(n, N, parents, gate)
                        cases += 1
    print(f'n <= {nmax}, m <= {mmax}: {incidence} connected incidence multisets, '
          f'{cases} BFS-parent/gate selections, {vertices} actual BFS vertex codes; all pass')


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--nmax', type=int, default=4)
    ap.add_argument('--mmax', type=int, default=4)
    args = ap.parse_args()
    run(args.nmax, args.mmax)
