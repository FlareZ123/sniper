#!/usr/bin/env python3
"""Exhaustive all graph-atlas instances through order seven.

This is a finite regression, not a proof of Proposition 2.1 for arbitrary graphs.
"""
import itertools
import networkx as nx


def girth_at_least_six(g):
    for u, v in list(g.edges()):
        g.remove_edge(u, v)
        try:
            if nx.shortest_path_length(g, u, v) <= 4:
                g.add_edge(u, v)
                return False
        except nx.NetworkXNoPath:
            pass
        g.add_edge(u, v)
    return True


def marked_gamma(g, marks):
    vertices = list(g.nodes())
    need = set(vertices) - marks
    for size in range(len(vertices) + 1):
        for chosen in itertools.combinations(vertices, size):
            covered = set(chosen)
            for v in chosen:
                covered.update(g.neighbors(v))
            if need <= covered:
                return size
    raise AssertionError("all vertices form a marked dominating set")


def weight(g, marks):
    return sum(
        4 if v in marks else (12, 8, 5, 4)[g.degree(v)]
        for v in g
    )


def corrections(g, marks):
    c7 = special = 0
    for component in nx.connected_components(g):
        h = g.subgraph(component)
        if (
            len(component) == 7
            and all(h.degree(v) == 2 for v in component)
            and not (set(component) & marks)
        ):
            c7 += 1
        if min(h.degree(v) for v in component) >= 2 and (set(component) & marks):
            special += 1
    return c7, special


def main():
    graph_count = instance_count = 0
    for graph0 in nx.graph_atlas_g():
        if not graph0:
            continue
        if max(dict(graph0.degree()).values(), default=0) > 3:
            continue
        graph = nx.convert_node_labels_to_integers(graph0)
        if not girth_at_least_six(graph):
            continue
        eligible = [v for v in graph if graph.degree(v) <= 2]
        graph_count += 1
        for bits in range(1 << len(eligible)):
            marks = {
                eligible[i]
                for i in range(len(eligible))
                if (bits >> i) & 1
            }
            c7, special = corrections(graph, marks)
            lhs = 12 * marked_gamma(graph, marks)
            rhs = weight(graph, marks) + c7 - 2 * special
            if lhs > rhs:
                raise AssertionError((list(graph.edges()), marks, lhs, rhs))
            instance_count += 1
    print(
        f"PASS: {graph_count} graph-atlas graphs, "
        f"{instance_count} admissible mark assignments, n<=7"
    )


if __name__ == "__main__":
    main()
