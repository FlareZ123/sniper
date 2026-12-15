#!/usr/bin/env python3
"""Independent exhaustive regression of the canonical reductions on the Graph Atlas.

Checks the exact optimum formulas against brute-force dimensions on every
connected cyclic simple graph of order at most seven. Mixed vertex-to-edge
distance is the minimum distance to either endpoint (no added unit). This is
finite evidence, not a proof of the lemmas.
"""
from itertools import combinations
import networkx as nx


def resolved(G, landmarks, universe, kind):
    distances = dict(nx.all_pairs_shortest_path_length(G))
    signatures = []
    for query in universe:
        row = []
        for mark in landmarks:
            if kind == "vertex":
                row.append(distances[mark][query])
            elif kind == "edge":
                row.append(min(distances[mark][query[0]], distances[mark][query[1]]))
            elif isinstance(query, tuple):
                row.append(min(distances[mark][query[0]], distances[mark][query[1]]))
            else:
                row.append(distances[mark][query])
        signatures.append(tuple(row))
    return len(signatures) == len(set(signatures))


def exact_dimension(G, kind):
    vertices = sorted(G.nodes())
    edges = list(G.edges())
    universe = vertices if kind == "vertex" else edges if kind == "edge" else vertices + edges
    for size in range(len(vertices) + 1):
        for marks in combinations(vertices, size):
            if resolved(G, marks, universe, kind):
                return size
    raise AssertionError("no resolving set found")


def attachment_data(G):
    core = {v for v, number in nx.core_number(G).items() if number >= 2}
    if not core:
        return None
    C = G.subgraph(core).copy()
    forest = G.copy()
    forest.remove_edges_from(C.edges())
    roots = {}
    for component in nx.connected_components(forest):
        attached = component & core
        assert len(attached) == 1
        root = next(iter(attached))
        roots.update({v: root for v in component})

    parent = {v: None for v in core}
    children = {v: [] for v in G}
    for root in core:
        stack = [root]
        while stack:
            vertex = stack.pop()
            for child in forest.neighbors(vertex):
                if child == parent.get(vertex) or child in core:
                    continue
                parent[child] = vertex
                children[vertex].append(child)
                stack.append(child)

    compulsory = set()
    compulsory_count = {v: 0 for v in core}
    root_legs = {v: [] for v in core}
    for vertex in G:
        legs = []
        for child in children[vertex]:
            path = [child]
            end = child
            while len(children[end]) == 1:
                end = children[end][0]
                path.append(end)
            if not children[end]:
                legs.append((len(path), path[-1]))
        if legs:
            legs.sort()
            for _, leaf in legs[1:]:
                compulsory.add(leaf)
                compulsory_count[roots[vertex]] += 1
            if vertex in core:
                root_legs[vertex] = legs

    activated = {v for v in core if compulsory_count[v] > 0}
    residual = {v: root_legs[v][0][0] if root_legs[v] else 0 for v in core}
    leaves = {v for v in G if G.degree(v) == 1}
    leaf_roots = {roots[v] for v in leaves}
    return C, core, compulsory, activated, residual, leaves, leaf_roots


def canonical_vertex_extension(C, core, activated, residual):
    for size in range(len(core) + 1):
        for optional in combinations(sorted(core), size):
            marks = set(activated) | set(optional)
            queries = []
            for root in core:
                queries.append((root, 0))
                if root not in optional:
                    queries.extend((root, depth) for depth in range(1, residual[root] + 1))
            signatures = [
                tuple(nx.shortest_path_length(C, root, mark) + depth for mark in marks)
                for root, depth in queries
            ]
            if len(signatures) == len(set(signatures)):
                return size
    raise AssertionError("canonical vertex extension not found")


def canonical_edge_extension(C, core, activated, residual):
    for size in range(len(core) + 1):
        for optional in combinations(sorted(core), size):
            marks = set(activated) | set(optional)
            queries = [("core", edge) for edge in C.edges()]
            for root in core:
                if root not in optional:
                    queries.extend(("tail", (root, depth))
                                   for depth in range(1, residual[root] + 1))
            signatures = []
            for kind, query in queries:
                if kind == "core":
                    u, v = query
                    signatures.append(tuple(
                        min(nx.shortest_path_length(C, mark, u),
                            nx.shortest_path_length(C, mark, v))
                        for mark in marks
                    ))
                else:
                    root, edge_depth = query
                    signatures.append(tuple(
                        nx.shortest_path_length(C, root, mark) + edge_depth - 1
                        for mark in marks
                    ))
            if len(signatures) == len(set(signatures)):
                return size
    raise AssertionError("canonical edge extension not found")


def canonical_mixed_extension(C, core, leaf_roots):
    vertices = sorted(C.nodes())
    universe = vertices + list(C.edges())
    for size in range(len(core) + 1):
        for optional in combinations(sorted(core), size):
            marks = set(leaf_roots) | set(optional)
            if resolved(C, marks, universe, "mixed"):
                return size
    raise AssertionError("canonical mixed extension not found")


def main():
    checked = 0
    for G in nx.graph_atlas_g():
        if not G or len(G) > 7 or not nx.is_connected(G) or nx.is_forest(G):
            continue
        C, core, compulsory, activated, residual, leaves, leaf_roots = attachment_data(G)
        cases = (
            ("vertex", exact_dimension(G, "vertex"),
             len(compulsory) + canonical_vertex_extension(C, core, activated, residual)),
            ("edge", exact_dimension(G, "edge"),
             len(compulsory) + canonical_edge_extension(C, core, activated, residual)),
            ("mixed", exact_dimension(G, "mixed"),
             len(leaves) + canonical_mixed_extension(C, core, leaf_roots)),
        )
        for kind, exact, predicted in cases:
            if exact != predicted:
                edges = sorted(tuple(sorted(e)) for e in G.edges())
                raise AssertionError(
                    f"{kind} mismatch: n={len(G)} edges={edges} "
                    f"exact={exact} predicted={predicted} core={sorted(core)} "
                    f"compulsory={sorted(compulsory)} residual={residual}"
                )
        checked += 1
    print(f"PASS: canonical vertex/edge/mixed formulas on {checked} connected cyclic "
          "Graph Atlas graphs of order at most 7")


if __name__ == "__main__":
    main()
