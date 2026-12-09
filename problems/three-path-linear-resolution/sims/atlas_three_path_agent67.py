"""Independent exact graph-atlas diagnostic for Agent67's bipartite theorem.

Requires Python 3.10+ and networkx (tested 3.6.1). Run directly.
GF(2) ranks are independent of the constructive algebraic proof.
"""
import itertools
import networkx as nx


def rank_gf2(columns):
    pivots = {}
    for value in columns:
        while value:
            lead = value.bit_length() - 1
            if lead in pivots:
                value ^= pivots[lead]
            else:
                pivots[lead] = value
                break
    return len(pivots)


def high_homology(graph):
    vertices = list(graph)
    n = len(vertices)
    index = {v: i for i, v in enumerate(vertices)}
    adjacency = [sum(1 << index[w] for w in graph[v]) for v in vertices]
    faces = [[] for _ in range(n + 1)]
    faces[0].append(0)
    for mask in range(1, 1 << n):
        if all((mask & a).bit_count() <= 1
               for i, a in enumerate(adjacency) if mask >> i & 1):
            faces[mask.bit_count()].append(mask)
    ranks = [0] * (n + 2)
    for k in range(1, n + 1):
        pos = {face: i for i, face in enumerate(faces[k - 1])}
        ranks[k] = rank_gf2(
            sum(1 << pos[face ^ (1 << i)] for i in range(n) if face >> i & 1)
            for face in faces[k])
    return {k - 1: len(faces[k]) - ranks[k] - ranks[k + 1]
            for k in range(3, n + 1)
            if len(faces[k]) > ranks[k] + ranks[k + 1]}


def has_forbidden(graph):
    for vertices in itertools.combinations(graph, 6):
        h = graph.subgraph(vertices)
        degrees = sorted(dict(h.degree()).values())
        if degrees == [2] * 6 and nx.is_connected(h):
            return True
        if degrees == [1, 1, 1, 1, 2, 2] and sorted(map(len, nx.connected_components(h))) == [3, 3]:
            return True
    return False


def reducing_vertices(graph):
    return [v for v in graph
            if all(d <= 1 for _, d in graph.subgraph(set(graph) - {v} - set(graph[v])).degree())]


def elimination(graph):
    h = graph.copy()
    while any(d >= 2 for _, d in h.degree()):
        vertices = reducing_vertices(h)
        if not vertices:
            return False
        h.remove_node(vertices[0])
    return True


def hereditary_bad(graph):
    return any(high_homology(graph.subgraph(vertices))
               for k in range(3, len(graph) + 1)
               for vertices in itertools.combinations(graph, k))


def main():
    atlas = nx.graph_atlas_g()
    total = nonzero = good = bad = 0
    minimal_bad = []
    first_vertex_failures = []
    for graph in atlas:
        if nx.is_bipartite(graph):
            total += 1
            nonzero += any(d >= 2 for _, d in graph.degree())
            forbidden = has_forbidden(graph)
            assert elimination(graph) == (not forbidden)
            assert hereditary_bad(graph) == forbidden
            good += not forbidden
            bad += forbidden
        if high_homology(graph) and not any(
                nx.algorithms.isomorphism.GraphMatcher(graph, h).subgraph_is_isomorphic()
                for h in minimal_bad):
            minimal_bad.append(graph)
        if any(d >= 2 for _, d in graph.degree()) and not reducing_vertices(graph) and not hereditary_bad(graph):
            first_vertex_failures.append(graph)
    print("Bipartite atlas:", total, "nonzero:", nonzero, "good including zero:", good, "bad:", bad)
    assert (total, nonzero, good, bad) == (150, 130, 134, 16)
    print("Minimal nonlinearity obstructions over F2 (graph6, homology):")
    for h in minimal_bad:
        print(nx.to_graph6_bytes(h, header=False).decode().strip(), high_homology(h))
    print("Linear over F2, but no first reducing vertex:")
    for h in first_vertex_failures:
        print(nx.to_graph6_bytes(h, header=False).decode().strip(), list(h.edges()))
    assert len(minimal_bad) == 7
    print("PASS")


if __name__ == "__main__":
    main()
