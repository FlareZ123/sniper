"""Finite diagnostics for the line-graph clique-attrition proof, not a rank census.
Python 3 + NetworkX. The vertex cover U is arbitrary; HH edges are exceptional.
Each edge of the base graph is represented by its increasing endpoint pair.
"""
from itertools import combinations
from collections import defaultdict, Counter
import random
import networkx as nx


def line_data(F, U):
    edges = [tuple(sorted(e)) for e in F.edges() if set(e) & U]
    H = nx.Graph()
    H.add_nodes_from(edges)
    at = defaultdict(list)
    for e in edges:
        for x in e:
            at[x].append(e)
    for es in at.values():
        H.add_edges_from(combinations(es, 2))
    owner = {}
    cliques = defaultdict(set)
    hh = set()
    for e in edges:
        p = set(e) & U
        if len(p) == 1:
            u = next(iter(p))
            owner[e] = u
            cliques[u].add(e)
        else:
            hh.add(e)
    Q = nx.Graph()
    Q.add_nodes_from(cliques)
    for z, es in at.items():
        if z not in U:
            Q.add_edges_from(combinations({owner[e] for e in es}, 2))
    Q.add_edges_from(e for e in hh if all(u in cliques for u in e))
    # Exact exterior degree of a high-low port in H^+.
    for e, u in owner.items():
        v = e[0] if e[1] == u else e[1]
        expected = len(at[v]) - 1 + sum(f in hh for f in at[u])
        assert len(set(H[e]) - cliques[u]) == expected
    return H, owner, cliques, Q, hh


def check(F, U, stats):
    H, owner, C, Q, hh = line_data(F, U)
    if not H or not nx.is_connected(H) or not C:
        return
    stats['connected line graphs'] += 1
    stats['high-low ports'] += len(owner)
    root_sets = [(e,) for e in H]
    root_sets += [pair for es in C.values() for pair in combinations(sorted(es), 2)]
    for roots in root_sets:
        stats['roots'] += 1
        dist = nx.multi_source_dijkstra_path_length(H, roots)
        rpart = owner.get(roots[0]) if all(x in owner for x in roots) else None
        if rpart is not None:
            assert all(owner[x] == rpart for x in roots)
            # Neighbour cliques lie within distance 3; assigned port kills it by radius 2.
            for T in Q[rpart]:
                assert max(dist[e] for e in C[T]) <= 3
                shared = any(any(set(x) & set(y) for y in C[T]) for x in roots)
                direct = tuple(sorted((rpart, T))) in hh
                if shared or direct:
                    assert max(dist[e] for e in C[T]) <= 2
        for h in range(3, max(dist.values()) + 1):
            sphere = {e for e in H if dist[e] == h}
            for S in nx.connected_components(H.subgraph(sphere)):
                stats['sphere components'] += 1
                # The proof only needs containment in a sphere (not a whole component).
                retained = {owner[e] for e in S if e in owner}
                for T in retained:
                    stats['part events'] += 1
                    dmin = min(dist[e] for e in C[T])
                    assert dmin in (h - 1, h)
                    if dmin == h:
                        stats['entry events'] += 1
                        for e in C[T] & S:
                            predecessors = {f for f in H[e] if dist[f] == h-1}
                            assert predecessors and not predecessors & C[T]
                    else:
                        stats['nonentry events'] += 1
                        p = min(C[T], key=dist.__getitem__)
                        predecessors = [f for f in H[p] if dist[f] == h-2]
                        assert predecessors
                        for z in predecessors:
                            assert z in owner and owner[z] != T
                            W = owner[z]
                            assert W in Q[T] and W not in retained
                            assert max(dist[e] for e in C[W]) <= h-1
                        if rpart is not None and h == 3:
                            assert T in Q[rpart]
                    if rpart is not None and h >= 4:
                        assert T != rpart and T not in Q[rpart]


def main():
    rng = random.Random(5820261206)
    stats = Counter()
    for F in nx.graph_atlas_g():
        if len(F) < 2 or not nx.is_connected(F):
            continue
        for U in ({u for u in F if F.degree(u) >= 2},
                  {u for u in F if rng.randrange(2)}):
            check(F, U, stats)
    for i in range(400):
        n = rng.randrange(6, 24)
        F = nx.gnp_random_graph(n, rng.uniform(.10, .45), seed=rng.randrange(2**32))
        U = {u for u in F if rng.randrange(2)}
        check(F, U, stats)
    # Exercise arbitrarily long spheres and mixed HH / HL paths.
    for n in range(6, 45):
        F = nx.path_graph(n)
        F.add_edges_from((i, i+2) for i in range(0, n-2, 4))
        U = {u for u in F if u % 3 != 1}
        check(F, U, stats)
    # Validate numerical asymptotic threshold exponent and elementary product bound
    # at selected integer beta=7/4 examples (the general proof is analytic).
    from fractions import Fraction
    beta = Fraction(7, 4)
    gamma = Fraction(9, 10)
    for j in range(35, 401):
        assert 2*gamma*j >= beta*(j+1)
        for q in (j, 2*j, 10*j, j*j):
            D = (9*q+9)//10
            assert Fraction(2*D,j+1) >= beta*q/j
            stats['scalar cases'] += 1
    print('PASS', dict(stats))

if __name__ == '__main__':
    main()
