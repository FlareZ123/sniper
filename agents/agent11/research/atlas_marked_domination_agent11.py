#!/usr/bin/env python3
"""Exhaustive graph-atlas instances through order seven plus all marked C8s.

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


def exceptional_c8(marks):
    if len(marks) != 3:
        return 0
    ordered = sorted(marks)
    gaps = [
        (ordered[(i + 1) % 3] - ordered[i]) % 8
        for i in range(3)
    ]
    return int(sorted(gaps) == [2, 3, 3])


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

    c8 = nx.cycle_graph(8)
    c8_instances = 0
    exceptional_count = 0
    for bits in range(1 << 8):
        marks = {i for i in range(8) if (bits >> i) & 1}
        b8 = exceptional_c8(marks)
        exceptional_count += b8
        special = int(bool(marks))
        lhs = 12 * marked_gamma(c8, marks)
        rhs = weight(c8, marks) - 2 * special + b8
        if lhs > rhs:
            raise AssertionError(("C8", marks, lhs, rhs))
        c8_instances += 1
    assert exceptional_count == 8
    assert marked_gamma(c8, {0, 2, 5}) == 3
    assert weight(c8, {0, 2, 5}) == 37
    print(
        f"PASS: {graph_count} graph-atlas graphs, {instance_count} "
        f"admissible mark assignments, n<=7; {c8_instances} marked C8 cases"
    )


if __name__ == "__main__":
    main()
