#!/usr/bin/env python3
"""Witness to the omitted (5,1,1) three-port C7 pattern in Section 4, Step 2.

Construct a subcubic girth-seven graph from the McGee (3,7)-cage.  The
witness is NOT a counterexample to Proposition 2.1; its purpose is to show
that the listed prior local restrictions do not, by themselves, rule out
a 7-cycle whose port-arc lengths are (5,1,1).
"""
import networkx as nx


def girth(graph):
    result = float("inf")
    for u, v in list(graph.edges()):
        graph.remove_edge(u, v)
        try:
            result = min(result, nx.shortest_path_length(graph, u, v) + 1)
        except nx.NetworkXNoPath:
            pass
        graph.add_edge(u, v)
    return result


def exact_domination_number(graph):
    vertices = list(graph)
    index = {v: i for i, v in enumerate(vertices)}
    cover = []
    candidates = [[] for _ in vertices]
    for v in vertices:
        mask = 1 << index[v]
        for neighbour in graph.neighbors(v):
            mask |= 1 << index[neighbour]
        cover.append(mask)
    for i, v in enumerate(vertices):
        candidates[i] = [index[v]] + [index[x] for x in graph.neighbors(v)]
    all_mask = (1 << len(vertices)) - 1
    best = len(vertices)
    memo = {}

    def search(covered, chosen):
        nonlocal best
        if covered == all_mask:
            best = min(best, chosen)
            return
        if chosen >= best or memo.get(covered, len(vertices) + 1) <= chosen:
            return
        memo[covered] = chosen
        uncovered = [i for i in range(len(vertices)) if not (covered >> i) & 1]
        vertex = min(uncovered, key=lambda i: len(candidates[i]))
        options = sorted(
            candidates[vertex],
            key=lambda j: (cover[j] & ~covered).bit_count(),
            reverse=True,
        )
        for j in options:
            search(covered | cover[j], chosen + 1)

    search(0, 0)
    return best


def main():
    mcgee = nx.LCF_graph(24, [-12, 7, -7], 8)
    assert len(mcgee) == 24 and mcgee.number_of_edges() == 36
    assert all(degree == 3 for _, degree in mcgee.degree())
    assert girth(mcgee) == 7

    deleted = 0
    a, b, c = list(mcgee.neighbors(deleted))
    graph = mcgee.copy()
    graph.remove_node(deleted)

    u, v, w = 24, 25, 26
    path = [27, 28, 29, 30]
    graph.add_nodes_from([u, v, w, *path])
    graph.add_edges_from([
        (u, a), (v, b), (w, c),
        (u, w), (w, v),
        (u, path[0]), (path[0], path[1]), (path[1], path[2]),
        (path[2], path[3]), (path[3], v),
    ])

    assert nx.is_connected(graph)
    assert set(dict(graph.degree()).values()) == {2, 3}
    assert girth(graph) >= 6
    cycle = [u, *path, v, w]
    assert all(graph.has_edge(cycle[i], cycle[(i + 1) % 7]) for i in range(7))
    ports = [vertex for vertex in cycle if graph.degree(vertex) == 3]
    assert ports == [u, v, w]
    assert len([vertex for vertex in cycle if graph.degree(vertex) == 2]) == 4

    # In the compressed graph the gadget is a triangle: one length-5
    # long-green edge U-V and two length-1 black edges U-W and W-V.
    compressed = graph.copy()
    compressed.remove_nodes_from(path)
    compressed.add_edge(u, v)
    triangle_counts = nx.triangles(compressed)
    assert sum(triangle_counts.values()) == 3
    assert {vertex for vertex, count in triangle_counts.items() if count} == {u, v, w}

    gamma = exact_domination_number(graph)
    weight = sum(5 if degree == 2 else 4 for _, degree in graph.degree())
    assert gamma == 9 and weight == 124
    assert 12 * gamma <= weight

    print(
        f"PASS: order={len(graph)}, girth={girth(graph)}, "
        f"degree-2={len(path)}, C7 ports={len(ports)}, "
        f"arc lengths=(5,1,1), gamma={gamma}, weight={weight}"
    )


if __name__ == "__main__":
    main()
