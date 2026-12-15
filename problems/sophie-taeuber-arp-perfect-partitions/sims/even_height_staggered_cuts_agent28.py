#!/usr/bin/env python3
"""Exact diagnostics for even-height staggered cap cancellation.

Checks row-offset identities, the single bent separator's triangular-lattice
dual path, and worst-case mass-defect bounds for arbitrary cell areas in
[A,A+D]. It does not prove the subsequent strip-equation contraction.
"""
from __future__ import annotations

from collections import defaultdict
import random


def offsets(a: int, shift: int) -> list[int]:
    return [j - shift for j in range(2 * a)]


def bent_offsets(a: int) -> list[int]:
    # s=a on rows below the middle, s=a-1 on rows at/above the middle.
    return [j - a for j in range(a)] + [j - a + 1 for j in range(a, 2 * a)]


def cap_delta(rows: list[dict[int, int]], cut: int, row_offsets: list[int]) -> int:
    """Change in cap mass for row-specific integer threshold shifts."""
    total = 0
    for row, d in zip(rows, row_offsets, strict=True):
        if d > 0:
            total -= sum(row[cut + t] for t in range(1, d + 1))
        elif d < 0:
            total += sum(row[cut + t] for t in range(d + 1, 1))
    return total


def dual_edge(kind: str, k: int, j: int) -> tuple[tuple, tuple]:
    # Dual vertices are elementary triangles U(k,j), D(k,j).
    if kind == "H":
        return ("U", k, j), ("D", k, j - 1)
    if kind == "V":
        return ("U", k - 1, j), ("D", k, j)
    if kind == "G":
        return ("U", k, j), ("D", k, j)
    raise ValueError(kind)


def check_bent_dual_path(a: int, cut: int = 100) -> None:
    offsets_ = bent_offsets(a)
    thresholds = [cut + d for d in offsets_]
    jumps = [thresholds[j + 1] - thresholds[j] for j in range(2 * a - 1)]
    assert jumps == [1] * (a - 1) + [2] + [1] * (a - 1)

    boundary = [dual_edge("H", k, j) for j, k in enumerate(thresholds)]
    for j in range(2 * a - 1):
        lo, hi = thresholds[j], thresholds[j + 1]
        boundary.extend(dual_edge("V", k, j) for k in range(lo + 1, hi + 1))
        boundary.extend(dual_edge("G", k, j) for k in range(lo + 1, hi))

    adjacency: dict[tuple, list[tuple]] = defaultdict(list)
    for u, v in boundary:
        adjacency[u].append(v)
        adjacency[v].append(u)
    assert all(len(neighbors) <= 2 for neighbors in adjacency.values())
    assert sum(len(neighbors) == 1 for neighbors in adjacency.values()) == 2
    start = next(vertex for vertex, neighbors in adjacency.items() if len(neighbors) == 1)
    seen: set[tuple] = set()
    stack = [start]
    while stack:
        vertex = stack.pop()
        if vertex in seen:
            continue
        seen.add(vertex)
        stack.extend(neighbor for neighbor in adjacency[vertex] if neighbor not in seen)
    assert len(seen) == len(adjacency)


def check_offset_identities() -> int:
    for a in range(1, 301):
        left = offsets(a, a)
        right = offsets(a, a - 1)
        bent = bent_offsets(a)
        assert sum(left) == -a and sum(right) == a
        assert sum(map(abs, left)) == sum(map(abs, right)) == a * a
        assert sum(bent) == 0
        assert sum(map(abs, bent)) == a * (a + 1)
        check_bent_dual_path(a)
    return 300


def check_area_bounds(seed: int = 0x28A2026, trials: int = 20000) -> int:
    rng = random.Random(seed)
    for _ in range(trials):
        a = rng.randint(1, 30)
        defect = rng.randint(0, 20)
        base = rng.randint(1, 10**8)
        cut = 100
        rows = [
            {k: base + rng.randint(0, defect) for k in range(cut - a - 2, cut + a + 3)}
            for _j in range(2 * a)
        ]
        dl = cap_delta(rows, cut, offsets(a, a))
        dr = cap_delta(rows, cut, offsets(a, a - 1))
        el = dl - a * base
        er = dr + a * base
        assert abs(el) <= defect * a * a
        assert abs(er) <= defect * a * a
        assert abs(dl + dr) <= 2 * defect * a * a

        db = cap_delta(rows, cut, bent_offsets(a))
        assert abs(db) <= defect * a * (a + 1) // 2
    return trials


def main() -> None:
    n = check_offset_identities()
    m = check_area_bounds()
    print(f"PASS: {n} even heights; bent reciprocal-dual boundary is a simple path")
    print(f"PASS: {m} seeded arbitrary-mass trials; two-gauge average and bent cap bounds hold")
    print("SCOPE: finite diagnostics only; no full strip comparison or Q10.2 closure")


if __name__ == "__main__":
    main()
