#!/usr/bin/env python3
"""Generate one representative of every unlabeled tree on ten vertices.

Requires NetworkX. The output format is one tree per line, as nine
zero-based endpoint pairs. This is the input consumed by tree_augment_enum.cpp.
"""
from __future__ import annotations

import argparse
from pathlib import Path

import networkx as nx


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("output", nargs="?", default="trees10.txt")
    args = parser.parse_args()

    trees = list(nx.nonisomorphic_trees(10))
    assert len(trees) == 106, f"expected 106 unlabeled trees, got {len(trees)}"

    rows: list[str] = []
    for tree in trees:
        assert tree.number_of_nodes() == 10
        assert tree.number_of_edges() == 9
        assert nx.is_tree(tree)
        edges = sorted((min(u, v), max(u, v)) for u, v in tree.edges())
        rows.append(" ".join(f"{u} {v}" for u, v in edges))

    # Guard against accidental duplicates in the generator output.
    for i, tree in enumerate(trees):
        for other in trees[:i]:
            assert not nx.is_isomorphic(tree, other)

    Path(args.output).write_text("\n".join(rows) + "\n", encoding="ascii")
    print(f"wrote {len(rows)} pairwise nonisomorphic trees to {args.output}")
    print(f"NetworkX version: {nx.__version__}")


if __name__ == "__main__":
    main()
