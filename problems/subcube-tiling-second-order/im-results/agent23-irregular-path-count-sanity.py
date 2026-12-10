#!/usr/bin/env python3
"""Finite sanity checks for the irregular path-tree excess-child count.

This is not a proof.  It checks the proposed bound
    B_{l+1} <= S * Delta**l + l**3 * W * Delta**(l-2)
on reproducibly sampled finite simple graphs, where B_{l+1} is the sum
of excess children over all simple paths of length l.  The analytic
argument is in the corresponding workplace note.
"""
from __future__ import annotations

import random
from typing import Sequence


def check_graph(adj: Sequence[set[int]]) -> None:
    n = len(adj)
    degrees = [len(neighbors) for neighbors in adj]
    d = min(degrees)
    delta = max(degrees)
    if d < 2:
        return

    surplus = sum(degree - d for degree in degrees)
    open_wedges = sum(
        1
        for a in range(n)
        for b in adj[a]
        for c in adj[b]
        if c != a and c not in adj[a]
    )

    paths = [(v,) for v in range(n)]
    for length in range(min(7, n)):
        excess_children = 0
        next_paths: list[tuple[int, ...]] = []
        for path in paths:
            endpoint = path[-1]
            previous_neighbors = sum(
                1 for vertex in path[:-1] if vertex in adj[endpoint]
            )
            excess_children += (
                degrees[endpoint] - previous_neighbors - (d - length)
            )
            for child in adj[endpoint]:
                if child not in path:
                    next_paths.append(path + (child,))

        wedge_term = (
            length**3 * open_wedges * delta ** (length - 2)
            if length >= 2
            else 0
        )
        bound = surplus * delta**length + wedge_term
        assert excess_children <= bound, (
            n,
            d,
            delta,
            length,
            surplus,
            open_wedges,
            excess_children,
            bound,
        )
        paths = next_paths
        if not paths:
            break


def main() -> None:
    rng = random.Random(23)
    checked = 0
    for n in range(4, 16):
        for _ in range(200):
            probability = rng.uniform(0.15, 0.9)
            adj = [set() for _ in range(n)]
            for u in range(n):
                for v in range(u + 1, n):
                    if rng.random() < probability:
                        adj[u].add(v)
                        adj[v].add(u)
            if min(map(len, adj)) >= 2:
                check_graph(adj)
                checked += 1
    print(f"passed {checked} finite irregular-graph checks")


if __name__ == "__main__":
    main()
