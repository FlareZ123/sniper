#!/usr/bin/env python3
"""Exhaustive certificate that the cubic graph G(12,3) is not a string graph.

Requires networkx==3.6.1. Two independently represented enumerators generate
all maximal matchings. A planarizing matching, if one existed, could be extended
to a maximal one because contracting an additional edge preserves planarity.
"""
from collections import Counter
import hashlib
import json
import networkx as nx

M, S = 12, 3
EXPECTED_COUNT = 14807
EXPECTED_HISTOGRAM = {8: 66, 9: 2760, 10: 8628, 11: 3240, 12: 113}
EXPECTED_SHA256 = "f344ae65eecadf9e5583e0dab4d2148254a7e11f7f72b21c35f0a2b91f02b537"

def make_graph():
    g = nx.Graph()
    for i in range(M):
        g.add_edge(("e", i), ("o", i))
        g.add_edge(("o", i), ("e", (i + 1) % M))
        g.add_edge(("e", i), ("o", (i + S) % M))
    return g

def girth(g):
    best = len(g) + 1
    for root in g:
        distance = {root: 0}
        parent = {root: None}
        queue = [root]
        for v in queue:
            for w in g[v]:
                if w not in distance:
                    distance[w] = distance[v] + 1
                    parent[w] = v
                    queue.append(w)
                elif parent[v] != w and parent[w] != v:
                    best = min(best, distance[v] + distance[w] + 1)
    return best

def recursive_enumerator(g):
    vertices = tuple(sorted(g))
    adjacency = {v: tuple(sorted(g.neighbors(v))) for v in vertices}
    def visit(remaining, matching, unmatched):
        if not remaining:
            if all(not g.has_edge(u, v)
                   for i, u in enumerate(unmatched)
                   for v in unmatched[i + 1:]):
                yield tuple(matching)
            return
        v = remaining[0]
        later = set(remaining[1:])
        for w in adjacency[v]:
            if w in later:
                yield from visit(tuple(x for x in remaining[1:] if x != w),
                                 matching + [(v, w)], unmatched)
        yield from visit(remaining[1:], matching, unmatched + [v])
    yield from visit(vertices, [], [])

def bitmask_enumerator(g):
    vertices = tuple(sorted(g))
    index = {v: i for i, v in enumerate(vertices)}
    adjacency = [sum(1 << index[w] for w in g[v]) for v in vertices]
    full = (1 << len(vertices)) - 1
    def visit(mask, matching, unmatched):
        if mask == 0:
            if all(not g.has_edge(u, v)
                   for i, u in enumerate(unmatched)
                   for v in unmatched[i + 1:]):
                yield tuple(matching)
            return
        bit = mask & -mask
        i = bit.bit_length() - 1
        candidates = adjacency[i] & (mask ^ bit)
        while candidates:
            other = candidates & -candidates
            candidates ^= other
            j = other.bit_length() - 1
            yield from visit(mask ^ bit ^ other,
                             matching + [(vertices[i], vertices[j])], unmatched)
        yield from visit(mask ^ bit, matching, unmatched + [vertices[i]])
    yield from visit(full, [], [])

def line_graph_clique_enumerator(g):
    # Matchings are independent sets in L(G), hence maximal matchings are
    # maximal cliques in the complement of the line graph.
    complement = nx.complement(nx.line_graph(g))
    for clique in nx.find_cliques(complement):
        edges = [tuple(sorted(edge)) for edge in clique]
        yield tuple(sorted(edges))

def contract(g, matching):
    representative = {v: v for v in g}
    for u, v in matching:
        representative[v] = u
    quotient = nx.Graph()
    quotient.add_nodes_from(representative.values())
    for u, v in g.edges:
        a, b = representative[u], representative[v]
        if a != b:
            quotient.add_edge(a, b)
    return quotient

def matching_key(matching):
    edges = [tuple(sorted((u, v))) for u, v in matching]
    return tuple((f"{u[0]}{u[1]}", f"{v[0]}{v[1]}") for u, v in sorted(edges))

def main():
    g = make_graph()
    assert len(g) == 24 and g.number_of_edges() == 36
    assert set(dict(g.degree()).values()) == {3}
    assert nx.is_bipartite(g) and girth(g) == 6
    recursive = list(recursive_enumerator(g))
    bitmask = list(bitmask_enumerator(g))
    clique = list(line_graph_clique_enumerator(g))
    rkeys = [matching_key(x) for x in recursive]
    bkeys = [matching_key(x) for x in bitmask]
    ckeys = [matching_key(x) for x in clique]
    assert len(rkeys) == EXPECTED_COUNT == len(bkeys) == len(ckeys)
    assert rkeys == bkeys
    assert set(rkeys) == set(ckeys)
    histogram = Counter(len(x) for x in recursive)
    assert dict(sorted(histogram.items())) == EXPECTED_HISTOGRAM
    digest = hashlib.sha256()
    planarizing = []
    for matching, key in zip(recursive, rkeys):
        digest.update(json.dumps(key, separators=(",", ":")).encode() + b"\n")
        quotient = contract(g, matching)
        if nx.check_planarity(quotient)[0]:
            planarizing.append(key)
    assert digest.hexdigest() == EXPECTED_SHA256
    assert not planarizing
    print(json.dumps({
        "graph": "G(12,3)", "vertices": 24, "edges": 36, "degree": 3,
        "girth": 6, "maximal_matchings": len(recursive),
        "matching_size_histogram": dict(sorted(histogram.items())),
        "matching_stream_sha256": digest.hexdigest(),
        "planarizing_maximal_matchings": len(planarizing),
        "enumerators": ["recursive vertex-list", "integer-bitmask", "maximal cliques in complement line graph"],
        "networkx": nx.__version__,
    }, sort_keys=True))

if __name__ == "__main__":
    main()
