#!/usr/bin/env python3
"""Verify the extremizer class and matching census emitted by tree_augment_enum."""
from __future__ import annotations

import argparse
from collections import Counter
from functools import lru_cache
from pathlib import Path

import networkx as nx


def reference_graph() -> nx.Graph:
    graph = nx.Graph()
    graph.add_nodes_from(range(10))
    # K_{3,3} with the edge (2,5) deleted.
    for u in range(3):
        for v in range(3, 6):
            if (u, v) != (2, 5):
                graph.add_edge(u, v)
    # A bridge from vertex 0 to a four-cycle.
    graph.add_edges_from([(0, 6), (6, 7), (7, 8), (8, 9), (9, 6)])
    return graph


def graph_from_masks(line: str) -> nx.Graph:
    masks = [int(x) for x in line.split()]
    if len(masks) != 10:
        raise ValueError("each certificate row must contain ten adjacency masks")
    graph = nx.Graph()
    graph.add_nodes_from(range(10))
    for u, mask in enumerate(masks):
        for v in range(u + 1, 10):
            if (mask >> v) & 1:
                graph.add_edge(u, v)
    return graph


def maximal_matching_distribution(graph: nx.Graph) -> Counter[int]:
    n = 10
    adjacency = [
        sum(1 << v for v in graph.neighbors(u))
        for u in range(n)
    ]

    @lru_cache(maxsize=None)
    def visit(todo: int, exposed: int) -> tuple[int, ...]:
        if todo == 0:
            return (1,) + (0,) * (n // 2)
        x = (todo & -todo).bit_length() - 1
        rest = todo ^ (1 << x)
        counts = [0] * (n // 2 + 1)

        # x is exposed/unmatched; reject it if it meets an earlier exposed vertex.
        if (adjacency[x] & exposed) == 0:
            child = visit(rest, exposed | (1 << x))
            for i, value in enumerate(child):
                counts[i] += value

        # Or match x to an unprocessed neighbour.
        choices = rest & adjacency[x]
        while choices:
            bit = choices & -choices
            choices ^= bit
            child = visit(rest ^ bit, exposed)
            for i, value in enumerate(child):
                if i + 1 < len(counts):
                    counts[i + 1] += value
        return tuple(counts)

    values = visit((1 << n) - 1, 0)
    return Counter({size: count for size, count in enumerate(values) if count})


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("maximizers", nargs="?", default="maxgraphs.txt")
    args = parser.parse_args()

    rows = Path(args.maximizers).read_text(encoding="ascii").splitlines()
    graphs = [graph_from_masks(row) for row in rows]
    assert len(graphs) == 60, f"expected 60 maximizing spanning-tree presentations, got {len(graphs)}"

    reference = reference_graph()
    assert reference.number_of_nodes() == 10
    assert reference.number_of_edges() == 13
    assert nx.is_connected(reference)
    assert reference.number_of_edges() - reference.number_of_nodes() + 1 == 4
    assert all(nx.is_isomorphic(graph, reference) for graph in graphs)

    distribution = maximal_matching_distribution(reference)
    assert distribution == Counter({4: 12, 5: 8}), distribution
    total = sum(distribution.values())
    total_size = sum(size * count for size, count in distribution.items())
    assert total == 20 and total_size == 88

    print("maximizing presentations:", len(graphs))
    print("isomorphism classes:", 1)
    print("extremizer: (K_3,3 - e) joined by a bridge to C4")
    print("maximal matching size distribution:", dict(sorted(distribution.items())))
    print("average:", f"{total_size}/{total} = {total_size // 4}/{total // 4}")


if __name__ == "__main__":
    main()
