#!/usr/bin/env python3
"""Exhaustive small-graph checks for the 2-degenerate LD-partition target.

Requires NetworkX 3.x. The atlas portion exhausts all connected, isolate-free,
twin-free, 2-degenerate graphs on at most seven vertices. A separate 14-vertex
example has no perfect matching but does have an LD-partition.
"""
from collections import Counter
import networkx as nx


def twin_free(graph):
    vertices = list(graph)
    for i, u in enumerate(vertices):
        for v in vertices[i + 1:]:
            if set(graph.neighbors(u)) == set(graph.neighbors(v)):
                return False
            if set(graph.neighbors(u)) | {u} == set(graph.neighbors(v)) | {v}:
                return False
    return True


def two_degenerate(graph):
    remaining = graph.copy()
    while remaining:
        low = next((v for v in remaining if remaining.degree(v) <= 2), None)
        if low is None:
            return False
        remaining.remove_node(low)
    return True


def is_locating_dominating(graph, chosen):
    complement = set(graph) - set(chosen)
    signatures = []
    for vertex in complement:
        signature = frozenset(set(graph.neighbors(vertex)) & set(chosen))
        if not signature:
            return False
        signatures.append(signature)
    return len(signatures) == len(set(signatures))


def find_ld_partition(graph):
    vertices = sorted(graph)
    n = len(vertices)
    for mask in range(1, 1 << n, 2):
        first = {vertices[i] for i in range(n) if (mask >> i) & 1}
        second = set(vertices) - first
        if is_locating_dominating(graph, first) and is_locating_dominating(graph, second):
            return first, second
    return None


def check_graph_atlas():
    counts = Counter()
    no_perfect_matching = Counter()
    for graph in nx.graph_atlas_g():
        n = len(graph)
        if n < 2 or not nx.is_connected(graph):
            continue
        if any(degree == 0 for _, degree in graph.degree()):
            continue
        if not twin_free(graph) or not two_degenerate(graph):
            continue
        partition = find_ld_partition(graph)
        assert partition is not None, f"counterexample in graph atlas: {graph.edges()}"
        counts[n] += 1
        matching = nx.max_weight_matching(graph, maxcardinality=True)
        if 2 * len(matching) < n:
            no_perfect_matching[n] += 1
    assert sum(counts.values()) == 189
    assert sum(no_perfect_matching.values()) == 163
    return counts, no_perfect_matching


def check_even_order_no_matching_example():
    graph = nx.Graph()
    graph.add_edge("c", "leaf")
    for name, length in (("A", 5), ("B", 7)):
        cycle = [f"{name}{i}" for i in range(length)]
        graph.add_edges_from(
            (cycle[i], cycle[(i + 1) % length]) for i in range(length)
        )
        graph.add_edge("c", cycle[0])
    assert len(graph) == 14
    assert nx.is_connected(graph)
    assert twin_free(graph) and two_degenerate(graph)
    matching = nx.max_weight_matching(graph, maxcardinality=True)
    assert 2 * len(matching) < len(graph)
    partition = find_ld_partition(graph)
    assert partition is not None
    return graph, matching, partition


def main():
    counts, deficient = check_graph_atlas()
    print("connected isolate-free twin-free 2-degenerate graph atlas:")
    for n in sorted(counts):
        print(f"  order {n}: {counts[n]} graphs; no perfect matching: {deficient[n]}")
    print(f"  total: {sum(counts.values())}; deficient: {sum(deficient.values())}")
    graph, matching, (first, second) = check_even_order_no_matching_example()
    print("14-vertex even-order no-perfect-matching example: PASS")
    print(f"  maximum matching size: {len(matching)}")
    print(f"  LD part A: {sorted(first)}")
    print(f"  LD part B: {sorted(second)}")


if __name__ == "__main__":
    main()
