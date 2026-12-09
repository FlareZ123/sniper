#!/usr/bin/env python3
"""Search C5-compatible equitable grids from supplied C5-orbits.

This deliberately searches only partitions invariant under the chosen C5
action. It does NOT enumerate all transversal partitions. Orbit entries must
be listed in cyclic order, and all orbits must be disjoint 5-sets.

Input JSON:
  {
    "vertices": [vertex_id, ...],
    "orbits": [[v0,...,v4], ...],
    "edges": [[u,v], ...],
    "pairs": [[u,v], ...]   # optional involution pairs for a 2 x n search
  }

The script uses only the Python standard library.
"""
from __future__ import annotations

import argparse
import itertools
import json
from typing import Hashable, Iterable


def build_adjacency(vertices: list[Hashable],
                    edges: Iterable[tuple[Hashable, Hashable]]) -> dict[Hashable, set[Hashable]]:
    adjacency = {v: set() for v in vertices}
    for u, v in edges:
        if u == v:
            raise ValueError("loops are not supported")
        if u not in adjacency or v not in adjacency:
            raise ValueError(f"edge endpoint outside vertex set: {(u, v)!r}")
        adjacency[u].add(v)
        adjacency[v].add(u)
    return adjacency


def validate_orbits(vertices: list[Hashable],
                    orbits: list[list[Hashable]]) -> None:
    flattened = [v for orbit in orbits for v in orbit]
    if not orbits:
        raise ValueError("at least one C5-orbit is required")
    if any(len(orbit) != 5 for orbit in orbits):
        raise ValueError("every C5-orbit must contain exactly five vertices")
    if len(flattened) != len(set(flattened)):
        raise ValueError("C5-orbits must be pairwise disjoint")
    if set(flattened) != set(vertices):
        raise ValueError("C5-orbits must partition the vertex set")


def is_equitable(adjacency: dict[Hashable, set[Hashable]],
                 cells: list[list[Hashable]]) -> tuple[bool, list[list[int]] | None]:
    """Return equitability and the quotient matrix if equitable."""
    cell_of = {}
    for i, cell in enumerate(cells):
        for v in cell:
            if v in cell_of:
                raise ValueError(f"vertex occurs in multiple cells: {v!r}")
            cell_of[v] = i
    if set(cell_of) != set(adjacency):
        raise ValueError("cells must partition the vertex set")

    quotient = []
    for cell in cells:
        expected = None
        for v in cell:
            counts = [0] * len(cells)
            for w in adjacency[v]:
                counts[cell_of[w]] += 1
            if expected is None:
                expected = counts
            elif counts != expected:
                return False, None
        quotient.append(expected or [0] * len(cells))
    return True, quotient


def phase_transversals(orbits: list[list[Hashable]]):
    """Yield C5-compatible transversals, modulo a common phase shift.

    Fixing the first orbit's phase at zero removes the global relabeling of
    the five cells. With r orbits this enumerates 5**(r-1) partitions.
    """
    r = len(orbits)
    for tail in itertools.product(range(5), repeat=r - 1):
        phases = (0,) + tail
        cells = [
            [orbits[j][(t + phases[j]) % 5] for j in range(r)]
            for t in range(5)
        ]
        yield phases, cells


def search_phase_grids(adjacency: dict[Hashable, set[Hashable]],
                       orbits: list[list[Hashable]]) -> list[dict]:
    results = []
    for phases, cells in phase_transversals(orbits):
        equitable, quotient = is_equitable(adjacency, cells)
        if equitable:
            results.append({
                "phases": list(phases),
                "cells": cells,
                "quotient": quotient,
            })
    return results


def search_involution_two_colorings(
    adjacency: dict[Hashable, set[Hashable]],
    pairs: list[list[Hashable]],
) -> list[dict]:
    """Search 2 x n grids whose n two-sets are involution orbits.

    Each pair must have two vertices. Fixing the first pair's orientation
    removes global color reversal, leaving 2**(n-1) candidate colorings.
    """
    flattened = [v for pair in pairs for v in pair]
    if any(len(pair) != 2 for pair in pairs):
        raise ValueError("each involution orbit must have size two")
    if len(flattened) != len(set(flattened)) or set(flattened) != set(adjacency):
        raise ValueError("pairs must partition the vertex set")

    results = []
    n = len(pairs)
    for mask in range(1 << max(0, n - 1)):
        positive, negative = [], []
        for i, (a, b) in enumerate(pairs):
            flip = bool(mask & (1 << (i - 1))) if i else False
            positive.append(b if flip else a)
            negative.append(a if flip else b)
        cells = [positive, negative]
        equitable, quotient = is_equitable(adjacency, cells)
        if equitable:
            results.append({
                "orientation_mask": mask,
                "cells": cells,
                "quotient": quotient,
            })
    return results


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input_json", help="JSON file describing the graph and orbit partitions")
    parser.add_argument("--two-color", action="store_true",
                        help="also search 2-cell partitions transversal to supplied involution pairs")
    args = parser.parse_args()

    with open(args.input_json, encoding="utf-8") as f:
        data = json.load(f)
    vertices = data["vertices"]
    orbits = data["orbits"]
    validate_orbits(vertices, orbits)
    adjacency = build_adjacency(vertices, data["edges"])

    output = {
        "vertex_count": len(vertices),
        "c5_orbit_count": len(orbits),
        "c5_compatible_candidates": 5 ** (len(orbits) - 1),
        "c5_compatible_grids": search_phase_grids(adjacency, orbits),
        "warning": "Only C5-compatible transversals are searched; a negative result does not rule out other grids.",
    }
    if args.two_color:
        pairs = data.get("pairs")
        if pairs is None:
            raise ValueError("--two-color requires a 'pairs' array")
        output["two_color_candidates"] = 1 << max(0, len(pairs) - 1)
        output["two_color_grids"] = search_involution_two_colorings(adjacency, pairs)
    print(json.dumps(output, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
