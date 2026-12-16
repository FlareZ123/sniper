#!/usr/bin/env python3
"""Construct the ten size-two block fibers for the A5 x C2 degree-20 action.

The action is on ordered pairs (i,j), i != j, of five symbols. A5 relabels
symbols and the central C2 swaps the two coordinates. The script computes
the point stabilizer K, its normalizer L=N_G(K), and the block system
{gL/K : g in G}. It writes JSON accepted by c5_transversal_grid_search_agent8.py
when the graph's edge list is supplied separately.
"""
from __future__ import annotations

import itertools
import json
from pathlib import Path

Perm = tuple[int, ...]
GroupElement = tuple[Perm, int]
Vertex = tuple[int, int]


def parity(p: Perm) -> int:
    inversions = sum(
        p[i] > p[j]
        for i in range(5)
        for j in range(i + 1, 5)
    )
    return inversions % 2


def compose(p: Perm, q: Perm) -> Perm:
    """Permutation composition p after q."""
    return tuple(p[q[i]] for i in range(5))


def inverse(p: Perm) -> Perm:
    out = [0] * 5
    for i, image in enumerate(p):
        out[image] = i
    return tuple(out)


def multiply(g: GroupElement, h: GroupElement) -> GroupElement:
    return compose(g[0], h[0]), g[1] ^ h[1]


def inverse_group(g: GroupElement) -> GroupElement:
    return inverse(g[0]), g[1]


def act(g: GroupElement, x: Vertex) -> Vertex:
    i, j = x
    if g[1]:
        i, j = j, i
    p = g[0]
    return p[i], p[j]


def conjugate(g: GroupElement, h: GroupElement) -> GroupElement:
    return multiply(multiply(g, h), inverse_group(g))


def main() -> None:
    a5 = [p for p in itertools.permutations(range(5)) if parity(p) == 0]
    group = [(p, eps) for p in a5 for eps in (0, 1)]
    identity = (tuple(range(5)), 0)
    base: Vertex = (0, 1)
    vertices = [(i, j) for i in range(5) for j in range(5) if i != j]

    stabilizer = [g for g in group if act(g, base) == base]
    normalizer = [
        g for g in group
        if {conjugate(g, k) for k in stabilizer} == set(stabilizer)
    ]
    if len(group) != 120 or len(stabilizer) != 6 or len(normalizer) != 12:
        raise RuntimeError(
            f"unexpected orders |G|={len(group)}, |K|={len(stabilizer)}, "
            f"|N_G(K)|={len(normalizer)}"
        )
    if not set(stabilizer).issubset(normalizer):
        raise RuntimeError("K is not contained in its normalizer")

    representatives = {}
    for g in group:
        representatives.setdefault(act(g, base), g)
    if set(representatives) != set(vertices):
        raise RuntimeError("the action is not transitive on the 20 vertices")

    blocks = []
    covered = set()
    for v in vertices:
        if v in covered:
            continue
        g = representatives[v]
        block = sorted({act(multiply(g, ell), base) for ell in normalizer})
        if len(block) != 2:
            raise RuntimeError(f"expected a size-two block, got {block}")
        blocks.append(block)
        covered.update(block)

    if len(blocks) != 10 or covered != set(vertices):
        raise RuntimeError("the coset fibers do not partition the vertex set")

    vertex_id = {v: i for i, v in enumerate(vertices)}
    output = {
        "group_order": len(group),
        "stabilizer_order": len(stabilizer),
        "normalizer_order": len(normalizer),
        "vertices": list(range(len(vertices))),
        "vertex_pairs": vertices,
        "pairs": [[vertex_id[v] for v in block] for block in blocks],
        "edges": [],
        "note": "Supply the graph edge list in 'edges' before running the pair-block two-color search.",
    }
    print(json.dumps(output, indent=2))


if __name__ == "__main__":
    main()
