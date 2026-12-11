#!/usr/bin/env python3
"""Verify the extremizer class and matching census emitted by tree_augment_enum."""
from __future__ import annotations

import argparse
from collections import Counter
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
    """Independent brute-force enumeration of all matchings, filtered at leaves."""
    n = 10
    adjacency = [
        sum(1 << v for v in graph.neighbors(u))
        for u in range(n)
    ]
    full = (1 << n) - 1
    distribution: Counter[int] = Counter()

    def visit(todo: int, chosen: int, covered: int) -> None:
        if todo == 0:
            exposed = full ^ covered
            if all(
                not ((exposed >> u) & 1) or (adjacency[u] & exposed) == 0
                for u in range(n)
            ):
                distribution[chosen] += 1
            return

        x = (todo & -todo).bit_length() - 1
        rest = todo ^ (1 << x)

        # Leave x unmatched.
        visit(rest, chosen, covered)

        # Match x to any remaining neighbour.
        choices = rest & adjacency[x]
        while choices:
            bit = choices & -choices
            choices ^= bit
            y = bit.bit_length() - 1
            visit(rest ^ bit, chosen + 1, covered | (1 << x) | (1 << y))

    visit(full, 0, 0)
    return distribution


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
