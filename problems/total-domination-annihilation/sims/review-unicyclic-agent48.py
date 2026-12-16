#!/usr/bin/env python3
"""Independent exact census of the single-attachment equality lemma.

Enumerates every unlabeled connected unicyclic graph through order 12 by
adding one non-tree edge to each unlabeled tree. Exact total-domination
numbers are computed by subset search. Requires NetworkX 3.6.1.
"""
from itertools import combinations
import networkx as nx


def unicyclic_types(n):
    by_hash = {}
    for tree in nx.generators.nonisomorphic_trees(n):
        for u, v in combinations(range(n), 2):
            if tree.has_edge(u, v):
                continue
            graph = tree.copy()
            graph.add_edge(u, v)
            key = nx.weisfeiler_lehman_graph_hash(graph)
            bucket = by_hash.setdefault(key, [])
            if not any(nx.is_isomorphic(graph, old) for old in bucket):
                bucket.append(graph)
    return [graph for bucket in by_hash.values() for graph in bucket]


def total_domination_number(graph):
    vertices = list(graph)
    n = len(vertices)
    adjacency = [
        sum(1 << j for j, v in enumerate(vertices) if graph.has_edge(u, v))
        for u in vertices
    ]
    for size in range(1, n + 1):
        for chosen_vertices in combinations(range(n), size):
            chosen = sum(1 << j for j in chosen_vertices)
            if all(neighbors & chosen for neighbors in adjacency):
                return size
    raise AssertionError("connected graph unexpectedly has no total dominating set")


def check_order(n):
    graphs = unicyclic_types(n)
    relevant = 0
    for graph in graphs:
        cycles = nx.cycle_basis(graph)
        assert len(cycles) == 1
        cycle = set(cycles[0])
        cycle_length = len(cycle)
        if cycle_length % 4 != 2 or len(cycle) == n:
            continue
        leaves = sum(graph.degree(v) == 1 for v in graph)
        if (n + leaves + 1) % 2:
            continue
        relevant += 1
        if total_domination_number(graph) != (n + leaves + 1) // 2:
            continue
        attachments = sum((u in cycle) != (v in cycle) for u, v in graph.edges)
        assert attachments == 1, (
            n, list(graph.edges), sorted(cycle), leaves, attachments
        )
    return len(graphs), relevant


def main():
    totals = []
    for n in range(4, 13):
        all_types, relevant = check_order(n)
        totals.append((all_types, relevant))
        print(f"n={n}: unicyclic types={all_types}, equality cases tested={relevant}")
    print(
        "PASS: no equality counterexample with multiple cycle attachments; "
        f"{sum(x[0] for x in totals)} unicyclic isomorphism types enumerated, "
        f"{sum(x[1] for x in totals)} parity-compatible cases tested."
    )


if __name__ == "__main__":
    main()
