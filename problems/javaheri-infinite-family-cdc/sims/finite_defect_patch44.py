"""Finite instances of Agent 44's hub-routing and bridge-repair theorem.

Run: python finite_defect_patch44.py
Dependency: networkx >= 3. This tests the finite combinatorial construction;
not a substitute for the countable cut-balance or planar 4-colour arguments.
"""
from collections import Counter
from itertools import product
import random
import networkx as nx


def edge(u, v):
    return tuple(sorted((u, v)))


def directed_cycles(arcs, rng):
    # Each arc has an immutable identifier, and loops/parallel arcs are allowed.
    todo = list(range(len(arcs)))
    rng.shuffle(todo)
    g = nx.MultiDiGraph()
    for i, (u, v, _) in enumerate(arcs):
        g.add_edge(u, v, key=i)
    result = []
    for i in todo:
        u, v, _ = arcs[i]
        if not g.has_edge(u, v, key=i):
            continue
        g.remove_edge(u, v, key=i)
        cyc = [i]
        if u != v:
            path = nx.shortest_path(g, v, u)
            for x, y in zip(path, path[1:]):
                j = next(iter(g[x][y]))
                g.remove_edge(x, y, key=j)
                cyc.append(j)
        result.append(cyc)
    assert sum(map(len, result)) == len(arcs)
    return result


def patch(G, M, bits, rng):
    M = tuple(sorted(edge(*e) for e in M))
    mset = set(M)
    F = {edge(*e) for e in G.edges()} - mset
    assert len(M)*2 == G.number_of_nodes()
    pair = {v: i for i, e in enumerate(M) for v in e}
    plus = {e[bit] for e, bit in zip(M, bits)}
    hub = len(M)
    arcs = []
    defects = set()
    for e in sorted(F):
        u, v = e
        if (u in plus) != (v in plus):
            if u not in plus:
                u, v = v, u
            arcs.append((pair[u], pair[v], e))
        else:
            defects.add(e)
            for w in e:
                if w in plus:
                    arcs.append((pair[w], hub, None))
                else:
                    arcs.append((hub, pair[w], None))
    cycles = directed_cycles(arcs, rng)
    B = set(defects)
    ordinary = []
    for cyc in cycles:
        es = {arcs[i][2] for i in cyc if arcs[i][2] is not None}
        if any(hub in arcs[i][:2] for i in cyc):
            B.update(es)
        else:
            ordinary.append(es)
    all_f = B | set().union(*ordinary)
    assert all_f == F and len(B)+sum(map(len, ordinary)) == len(F)

    def capacity(S):
        d = Counter(v for e in S for v in e)
        assert all(d[u] == d[v] <= 2 for u, v in M)
        cap = {e: 1 for e in S}
        cap.update({e: d[e[0]] for e in M if d[e[0]]})
        return cap

    def support(c):
        H = nx.Graph()
        H.add_edges_from(c)
        return H

    init = capacity(B)
    bridges = list(nx.bridges(support(init)))
    # Test the nontrivial fact that a bridge has capacity two and lies in M.
    assert all(edge(*e) in mset and init[edge(*e)] == 2 for e in bridges)
    lookup = {e: i for i, es in enumerate(ordinary) for e in es}
    absorb = set()
    for x, y in bridges:
        H = G.copy()
        H.remove_edge(x, y)
        P = nx.shortest_path(H, x, y)
        for u, v in zip(P, P[1:]):
            e = edge(u, v)
            if e in lookup:
                absorb.add(lookup[e])
    repaired = B | set().union(*(ordinary[i] for i in absorb))
    cap = capacity(repaired)
    assert not list(nx.bridges(support(cap)))
    total = Counter(cap)
    for i, es in enumerate(ordinary):
        if i not in absorb:
            cc = capacity(es)
            assert all(c == 1 for c in cc.values())
            assert all(d == 2 for _, d in support(cc).degree())
            assert nx.is_connected(support(cc))
            total.update(cc)
    assert total == Counter({e: 2 if e in mset else 1 for e in map(lambda e: edge(*e), G.edges())})
    return len(bridges), len(absorb)


def random_matching(G, rng):
    # Unit-cardinality maximum matching, random edge priority to vary choices.
    H = G.copy()
    for u, v in H.edges():
        H[u][v]['w'] = rng.randrange(1, 100000)
    M = nx.max_weight_matching(H, maxcardinality=True, weight='w')
    assert len(M)*2 == len(G)
    return tuple(M)


def main():
    rng = random.Random(44)
    graphs = [G for G in nx.graph_atlas_g() if len(G) and all(d == 3 for _, d in G.degree())
              and nx.is_connected(G) and not list(nx.bridges(G)) and nx.check_planarity(G)[0]]
    cases = repairs = bridges = absorbed = 0
    witness = None
    for n in (8, 10, 12, 14, 16, 20, 24):
        for _ in range(120):
            G = nx.random_regular_graph(3, n, seed=rng.randrange(1 << 30))
            if nx.is_connected(G) and not list(nx.bridges(G)) and nx.check_planarity(G)[0]:
                graphs.append(G)
    for G in graphs:
        for _ in range(8):
            M = random_matching(G, rng)
            choices = list(product((0, 1), repeat=len(M))) if len(G) <= 8 else [tuple(rng.randrange(2) for _ in M) for _ in range(16)]
            for bits in choices:
                b, a = patch(G, M, bits, rng)
                cases += 1
                repairs += (b != 0)
                bridges += b
                absorbed += a
                if b and witness is None:
                    witness = (sorted(edge(*e) for e in G.edges()), sorted(edge(*e) for e in M), bits, b, a)
    print('finite cubic planar graphs:', len(graphs))
    print('routing and exact residual multiplicity checks:', cases)
    print('patches requiring bridge repair:', repairs, 'bridges:', bridges, 'absorbed ordinary circuits:', absorbed)
    print('first nontrivial repair witness:', witness)

if __name__ == '__main__':
    main()
