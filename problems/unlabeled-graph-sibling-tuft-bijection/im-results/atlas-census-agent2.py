#!/usr/bin/env python3
"""Finite census for the 2026 sibling/tuft and bi-point bijection problems.

Uses NetworkX's Graph Atlas (all unlabeled graphs through seven vertices).
This is a finite sanity check, not a proof of either enumerative theorem.
"""
from collections import Counter, defaultdict
import networkx as nx


def parameter_pair(graph):
    closed = [frozenset(set(graph.neighbors(v)) | {v}) for v in graph]
    multiplicities = Counter(closed)
    sibling = max((count - 1 for count in multiplicities.values()), default=0)
    tuft = max(
        (sum(graph.degree(u) == 1 for u in graph.neighbors(v)) for v in graph),
        default=0,
    )
    return sibling, tuft


def reduce_graph(graph):
    """Reduce non-K2 graphs; K2 is the source paper's explicit exception."""
    if len(graph) == 2:
        return None
    reduced = nx.convert_node_labels_to_integers(graph.copy())
    while True:
        changed = False
        leaves = [v for v in reduced if reduced.degree(v) == 1]
        if leaves:
            reduced.remove_nodes_from(leaves)
            changed = True
        if not reduced:
            return reduced

        classes = defaultdict(list)
        for v in reduced:
            closed = frozenset(set(reduced.neighbors(v)) | {v})
            classes[closed].append(v)
        twin_classes = [vertices for vertices in classes.values() if len(vertices) > 1]
        for vertices in twin_classes:
            keep = vertices[0]
            external_neighbors = set().union(
                *(set(reduced.neighbors(v)) for v in vertices)
            ) - set(vertices)
            reduced.remove_nodes_from(vertices[1:])
            reduced.remove_edges_from(list(reduced.edges(keep)))
            reduced.add_edges_from(
                (keep, neighbor)
                for neighbor in external_neighbors
                if neighbor in reduced and neighbor != keep
            )
        changed |= bool(twin_classes)
        if not changed:
            return reduced


def is_bi_point_determining(graph):
    open_neighborhoods = [frozenset(graph.neighbors(v)) for v in graph]
    closed_neighborhoods = [
        frozenset(set(graph.neighbors(v)) | {v}) for v in graph
    ]
    return (
        len(set(open_neighborhoods)) == len(graph)
        and len(set(closed_neighborhoods)) == len(graph)
    )


def is_leafless_point_distinguishing(graph):
    closed_neighborhoods = [
        frozenset(set(graph.neighbors(v)) | {v}) for v in graph
    ]
    return (
        all(graph.degree(v) != 1 for v in graph)
        and len(set(closed_neighborhoods)) == len(graph)
    )


def symmetric(counter):
    return counter == Counter({(b, a): count for (a, b), count in counter.items()})


def main():
    atlas = nx.graph_atlas_g()
    by_order = defaultdict(list)
    theorem4 = Counter()
    for graph in atlas:
        n = len(graph)
        if n == 0 or not nx.is_connected(graph):
            continue
        pair = parameter_pair(graph)
        by_order[n].append((pair, reduce_graph(graph)))
        theorem4[n, "bi-point"] += is_bi_point_determining(graph)
        theorem4[n, "leafless-point-distinguishing"] += (
            is_leafless_point_distinguishing(graph)
        )

    for n, rows in sorted(by_order.items()):
        global_counts = Counter(pair for pair, _ in rows)
        assert symmetric(global_counts), ("Theorem 1 finite check failed", n)

        # Group reduction fibers by exact graph isomorphism, not a hash key.
        fibers = []
        fiber_rows = [(pair, core) for pair, core in rows if core is not None]
        for (sibling, tuft), core in fiber_rows:
            for representative, counts in fibers:
                if nx.is_isomorphic(core, representative):
                    counts[sibling, tuft] += 1
                    break
            else:
                fibers.append((core, Counter({(sibling, tuft): 1})))
        failures = [counts for _, counts in fibers if not symmetric(counts)]
        assert not failures, ("Theorem 3 finite check failed", n, failures[:1])
        bp = theorem4[n, "bi-point"]
        lp = theorem4[n, "leafless-point-distinguishing"]
        assert bp == lp, ("Theorem 4 finite check failed", n, bp, lp)
        print(
            f"n={n}: connected={len(rows)}, "
            f"reduction_fibers={len(fibers) if fiber_rows else 'NA (K2 exception)'}, "
            f"Theorem1=PASS, Theorem3={'PASS' if fiber_rows else 'not applicable'}, "
            f"Theorem4={bp}={lp}"
        )

    print(f"NetworkX={nx.__version__}; Graph Atlas connected types through n=7")


if __name__ == "__main__":
    main()
