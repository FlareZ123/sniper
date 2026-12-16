#!/usr/bin/env python3
"""Exhaustive and seeded checks for multicyclic 2-degenerate LD partitions.

Requires NetworkX 3.x. The graph-atlas portion exhausts all connected,
isolate-free, twin-free graphs on at most seven vertices and separately counts
the 2-degenerate and multicyclic subclasses. A seeded sample extends the
2-degenerate search to orders 8--15. Explicit examples test even-order
matching deficiency and the failure of a naive maximum-cut argument.
"""
from collections import Counter
import random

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
    all_counts = Counter()
    all_no_perfect_matching = Counter()
    deg2_counts = Counter()
    deg2_no_perfect_matching = Counter()
    multi_counts = Counter()
    multi_no_perfect_matching = Counter()
    for graph in nx.graph_atlas_g():
        n = len(graph)
        if n < 2 or not nx.is_connected(graph):
            continue
        if any(degree == 0 for _, degree in graph.degree()) or not twin_free(graph):
            continue
        partition = find_ld_partition(graph)
        assert partition is not None, f"counterexample in graph atlas: {graph.edges()}"
        all_counts[n] += 1
        matching = nx.max_weight_matching(graph, maxcardinality=True)
        deficient = 2 * len(matching) < n
        if deficient:
            all_no_perfect_matching[n] += 1
        if two_degenerate(graph):
            deg2_counts[n] += 1
            if deficient:
                deg2_no_perfect_matching[n] += 1
            if graph.number_of_edges() - n + 1 >= 2:
                multi_counts[n] += 1
                if deficient:
                    multi_no_perfect_matching[n] += 1
    assert sum(all_counts.values()) == 330
    assert sum(all_no_perfect_matching.values()) == 298
    assert sum(deg2_counts.values()) == 189
    assert sum(deg2_no_perfect_matching.values()) == 163
    assert sum(multi_counts.values()) == 164
    assert sum(multi_no_perfect_matching.values()) == 146
    return (all_counts, all_no_perfect_matching, deg2_counts,
            deg2_no_perfect_matching, multi_counts, multi_no_perfect_matching)


def check_seeded_sample():
    rng = random.Random(150)
    tested = Counter()
    deficient = Counter()
    multi_tested = Counter()
    multi_deficient = Counter()
    for n in range(8, 16):
        for _ in range(250):
            graph = nx.Graph()
            graph.add_node(0)
            for vertex in range(1, n):
                k = min(rng.choice((1, 1, 2)), vertex)
                graph.add_edges_from(
                    (vertex, neighbour) for neighbour in rng.sample(range(vertex), k)
                )
            if not twin_free(graph):
                continue
            assert two_degenerate(graph) and nx.is_connected(graph)
            tested[n] += 1
            matching = nx.max_weight_matching(graph, maxcardinality=True)
            is_deficient = 2 * len(matching) < n
            if is_deficient:
                deficient[n] += 1
            if graph.number_of_edges() - n + 1 >= 2:
                multi_tested[n] += 1
                if is_deficient:
                    multi_deficient[n] += 1
            assert find_ld_partition(graph) is not None, (
                f"counterexample in seeded sample: n={n}, edges={list(graph.edges())}"
            )
    assert sum(tested.values()) == 911
    assert sum(deficient.values()) == 571
    assert sum(multi_tested.values()) == 808
    assert sum(multi_deficient.values()) == 525
    return tested, deficient, multi_tested, multi_deficient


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
    assert graph.number_of_edges() - len(graph) + 1 == 2
    assert nx.is_connected(graph)
    assert twin_free(graph) and two_degenerate(graph)
    matching = nx.max_weight_matching(graph, maxcardinality=True)
    assert 2 * len(matching) < len(graph)
    partition = find_ld_partition(graph)
    assert partition is not None
    return matching, partition


def check_max_cut_counterexample():
    graph = nx.Graph()
    graph.add_edges_from([(0, 1), (0, 3), (0, 4), (1, 2), (2, 3), (3, 4)])
    assert graph.number_of_edges() - len(graph) + 1 == 2
    assert nx.is_connected(graph) and twin_free(graph) and two_degenerate(graph)
    vertices = sorted(graph)
    best = -1
    maximum_cuts = []
    for mask in range(1, 1 << len(vertices), 2):
        first = {vertices[i] for i in range(len(vertices)) if (mask >> i) & 1}
        second = set(vertices) - first
        cut_size = sum(1 for u, v in graph.edges if (u in first) != (v in first))
        if cut_size > best:
            best, maximum_cuts = cut_size, [(first, second)]
        elif cut_size == best:
            maximum_cuts.append((first, second))
    assert best == 5 and len(maximum_cuts) == 2
    assert not any(
        is_locating_dominating(graph, first) and is_locating_dominating(graph, second)
        for first, second in maximum_cuts
    )
    first, second = {0, 3}, {1, 2, 4}
    assert is_locating_dominating(graph, first)
    assert is_locating_dominating(graph, second)
    return best, maximum_cuts, first, second


def main():
    (all_counts, all_deficient, deg2_counts, deg2_deficient,
     multi_counts, multi_deficient) = check_graph_atlas()
    print(f"all isolate-free twin-free atlas: {sum(all_counts.values())}, "
          f"no perfect matching: {sum(all_deficient.values())}")
    print(f"2-degenerate atlas: {sum(deg2_counts.values())}, "
          f"no perfect matching: {sum(deg2_deficient.values())}")
    print(f"multicyclic 2-degenerate atlas (beta>=2): {sum(multi_counts.values())}, "
          f"no perfect matching: {sum(multi_deficient.values())}")
    tested, deficient, multi_tested, multi_deficient = check_seeded_sample()
    print(f"seeded sample (seed=150): {sum(tested.values())}, "
          f"no perfect matching: {sum(deficient.values())}")
    print(f"multicyclic part of sample: {sum(multi_tested.values())}, "
          f"no perfect matching: {sum(multi_deficient.values())}")
    matching, (first, second) = check_even_order_no_matching_example()
    print(f"14-vertex even-order no-perfect-matching example: matching size {len(matching)}")
    print(f"  LD part A: {sorted(first)}")
    print(f"  LD part B: {sorted(second)}")
    best, cuts, first, second = check_max_cut_counterexample()
    print(f"maximum-cut obstruction: {len(cuts)} cuts of size {best}, neither LD")
    print(f"  smaller LD cut: {sorted(first)} | {sorted(second)}")


if __name__ == "__main__":
    main()
