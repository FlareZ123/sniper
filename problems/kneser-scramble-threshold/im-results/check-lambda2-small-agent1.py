#!/usr/bin/env python3
"""Exhaustive egg-cut checks for small Kneser graphs (N <= 21)."""
from itertools import combinations
from math import comb


def exact_eggcut(n: int, k: int):
    vertices = list(combinations(range(n), k))
    N = len(vertices)
    if N > 21:
        raise ValueError("exhaustive check intentionally limited to N<=21")
    full = (1 << N) - 1
    adjacency = []
    for i, x in enumerate(vertices):
        sx = set(x)
        mask = 0
        for j, y in enumerate(vertices):
            if i != j and sx.isdisjoint(y):
                mask |= 1 << j
        adjacency.append(mask)

    target = 2 * (comb(n - k, k) - 1)
    best = None
    witness = None
    for s in range(2, N // 2 + 1):
        for subset in combinations(range(N), s):
            mask = sum(1 << i for i in subset)
            comp = full ^ mask
            has_left = any(adjacency[i] & mask for i in subset)
            if not has_left:
                continue
            has_right = any(
                adjacency[i] & comp for i in range(N) if (comp >> i) & 1
            )
            if not has_right:
                continue
            boundary = sum((adjacency[i] & comp).bit_count() for i in subset)
            if best is None or boundary < best:
                best, witness = boundary, subset
    return best, target, witness


def main() -> None:
    for n, k in [(5, 2), (6, 2), (7, 2)]:
        best, target, witness = exact_eggcut(n, k)
        assert best == target, (n, k, best, target, witness)
        print(f"KG({n},{k}): exact egg-cut {best} = 2(d-1)")


if __name__ == "__main__":
    main()
