#!/usr/bin/env python3
"""Search equitable grids transversal to supplied C5-orbits.

Orbit entries must be listed in cyclic order and must partition the vertices
into disjoint 5-sets. The default search enumerates only C5-compatible
transversals (5**(r-1) candidates for r orbits). The optional --all-transversals
search removes that symmetry restriction; it is practical for r=4 (1,728,000
candidates) but not for r=6 (24,883,200,000 candidates).

Input JSON:
  {
    "vertices": [vertex_id, ...],
    "orbits": [[v0,...,v4], ...],
    "edges": [[u,v], ...],
    "pairs": [[u,v], ...]   # optional involution pairs for a 2 x n search
  }

This script uses only the Python standard library. A negative restricted
search does not rule out other grids.
"""
from __future__ import annotations

import argparse
import itertools
import json
import math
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
    """Yield C5-compatible transversals modulo common phase translation."""
    r = len(orbits)
    for tail in itertools.product(range(5), repeat=r - 1):
        phases = (0,) + tail
        cells = [
            [orbits[j][(t + phases[j]) % 5] for j in range(r)]
            for t in range(5)
        ]
        yield phases, cells


def all_transversals(orbits: list[list[Hashable]]):
    """Yield all transversals, fixing the first orbit's cell labeling."""
    r = len(orbits)
    perms = list(itertools.permutations(range(5)))
    for chosen in itertools.product(perms, repeat=r - 1):
        cells = [
            [orbits[0][t]] + [orbits[j][chosen[j - 1][t]] for j in range(1, r)]
            for t in range(5)
        ]
        yield chosen, cells


def search(adjacency: dict[Hashable, set[Hashable]],
           partitions) -> list[dict]:
    results = []
    for parameters, cells in partitions:
        equitable, quotient = is_equitable(adjacency, cells)
        if equitable:
            results.append({
                "parameters": [list(p) if isinstance(p, tuple) else p for p in parameters]
                    if isinstance(parameters, tuple) else parameters,
                "cells": cells,
                "quotient": quotient,
            })
    return results


def search_involution_two_colorings(
    adjacency: dict[Hashable, set[Hashable]],
    pairs: list[list[Hashable]],
) -> list[dict]:
    """Search 2 x n grids whose n two-sets are involution orbits."""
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
    parser.add_argument("--all-transversals", action="store_true",
                        help="remove the C5-invariance restriction (can be expensive)")
    parser.add_argument("--max-candidates", type=int, default=2_000_000,
                        help="refuse searches larger than this (default: 2,000,000)")
    parser.add_argument("--two-color", action="store_true",
                        help="also search 2-cell partitions transversal to supplied involution pairs")
    args = parser.parse_args()

    with open(args.input_json, encoding="utf-8") as f:
        data = json.load(f)
    vertices = data["vertices"]
    orbits = data["orbits"]
    validate_orbits(vertices, orbits)
    adjacency = build_adjacency(vertices, data["edges"])

    r = len(orbits)
    if args.all_transversals:
        candidate_count = math.factorial(5) ** (r - 1)
        if candidate_count > args.max_candidates:
            raise SystemExit(
                f"refusing {candidate_count} candidates; raise --max-candidates explicitly"
            )
        partitions = all_transversals(orbits)
        search_kind = "all_transversals_to_supplied_C5_orbits"
    else:
        candidate_count = 5 ** (r - 1)
        partitions = phase_transversals(orbits)
        search_kind = "C5_compatible_transversals_only"

    output = {
        "vertex_count": len(vertices),
        "c5_orbit_count": r,
        "search_kind": search_kind,
        "candidate_count": candidate_count,
        "equitable_grids": search(adjacency, partitions),
        "warning": "Only grids transversal to the supplied C5-orbits are searched; other grid shapes or other second partitions are not ruled out.",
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
