#!/usr/bin/env python3
"""Exact regression checks for the near-complete bipartite ULC theorem."""
from fractions import Fraction
from itertools import combinations
from math import comb
import random


def hall_bad_bound(n: int, k: int, s: int) -> int:
    total = 0
    for t in range(max(1, k - s + 1), k + 1):
        r = k - t + 1
        if r <= s:
            total += comb(n, k) * comb(k, t) * comb(s, r) * comb(n, t - 1)
    return total


def has_perfect_matching(A, B, adj) -> bool:
    owner = {}

    def augment(left, seen):
        for right in B:
            if adj[left][right] and right not in seen:
                seen.add(right)
                if right not in owner or augment(owner[right], seen):
                    owner[right] = left
                    return True
        return False

    return all(augment(left, set()) for left in A)


def exact_parameter_checks() -> None:
    for s in range(1, 21):
        n0 = 16 * s ** 3
        assert n0 >= 8 * s and n0 >= 4 * s and n0 > 2 * s
        for k in range(1, 2 * s):
            for n in (n0, n0 + 1, 2 * n0 + 17):
                y = Fraction(s * k * k, n - 2 * s + 2)
                eps = Fraction(2 * s * k, n - 2 * s + 2)
                assert y <= 1
                assert eps <= Fraction(1, 4 * s)
                ratio = Fraction((k + 1) * (n - k + 1), k * (n - k))
                assert ratio >= Fraction(2 * s, 2 * s - 1)
        x = Fraction(1, 4 * s)
        assert (1 - x) ** 2 * Fraction(2 * s, 2 * s - 1) > 1


def random_graph_checks() -> None:
    rng = random.Random(731214)
    for n in range(5, 10):
        for s in range(1, min(3, n // 3) + 1):
            for _ in range(25):
                missing = [set() for _ in range(n)]
                indeg = [0] * n
                candidates = [(i, j) for i in range(n) for j in range(n)]
                rng.shuffle(candidates)
                for i, j in candidates:
                    if len(missing[i]) < s and indeg[j] < s and rng.random() < 0.28:
                        missing[i].add(j)
                        indeg[j] += 1
                adj = [[j not in missing[i] for j in range(n)] for i in range(n)]
                for k in range(1, n + 1):
                    bad = 0
                    for A in combinations(range(n), k):
                        for B in combinations(range(n), k):
                            if not has_perfect_matching(A, B, adj):
                                bad += 1
                    if k >= 2 * s:
                        assert bad == 0, (n, s, k, missing, bad)
                    elif k < 2 * s:
                        assert bad <= hall_bad_bound(n, k, s), (
                            n, s, k, missing, bad, hall_bad_bound(n, k, s)
                        )


def main() -> None:
    exact_parameter_checks()
    random_graph_checks()
    print("PASS: exact 16s^3-threshold/margin checks and seeded Hall-witness regression")


if __name__ == "__main__":
    main()
