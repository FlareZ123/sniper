#!/usr/bin/env python3
"""Exact certificate: ordinary doubled-edge/singles partition fails at seven sites."""
from collections import Counter
from itertools import permutations


def cycle_edges(order):
    n = len(order)
    return [tuple(sorted((order[i], order[(i + 1) % n]))) for i in range(n)]


def hamilton_paths(n, start, end, available):
    """Enumerate all (n-2)! vertex orders with fixed endpoints."""
    middle = [v for v in range(n) if v not in (start, end)]
    result = []
    for perm in permutations(middle):
        seq = (start,) + perm + (end,)
        uses = Counter(tuple(sorted((seq[i], seq[i + 1]))) for i in range(n - 1))
        if all(uses[e] <= available[e] for e in uses):
            result.append((seq, uses))
    return result


def has_complementary_path_pair(n, available, e1, e2):
    a, b = e1
    c, d = e2
    endpoint_pairings = (
        ((a, c), (b, d)),
        ((a, d), (b, c)),
    )
    for (x, y), (z, w) in endpoint_pairings:
        first = hamilton_paths(n, x, y, available)
        second = hamilton_paths(n, z, w, available)
        for _, uses in first:
            remainder = Counter({
                edge: multiplicity - uses[edge]
                for edge, multiplicity in available.items()
                if multiplicity - uses[edge] > 0
            })
            if any(remainder == other_uses for _, other_uses in second):
                return True
    return False


def main():
    n = 7
    red = cycle_edges(tuple(range(n)))
    blue = cycle_edges((0, 1, 2, 5, 6, 3, 4))
    red_set, blue_set = set(red), set(blue)
    doubled = sorted(red_set & blue_set)
    red_singles = sorted(red_set - blue_set)
    blue_singles = sorted(blue_set - red_set)

    assert doubled == [(0, 1), (1, 2), (3, 4), (5, 6)]
    assert red_singles == [(0, 6), (2, 3), (4, 5)]
    assert blue_singles == [(0, 4), (2, 5), (3, 6)]

    opposite_disjoint = [
        (r, b) for r in red_singles for b in blue_singles
        if set(r).isdisjoint(b)
    ]
    assert opposite_disjoint == [
        ((0, 6), (2, 5)),
        ((2, 3), (0, 4)),
        ((4, 5), (3, 6)),
    ]

    for e1, e2 in opposite_disjoint:
        available = Counter(red + blue)
        available[e1] -= 1
        available[e2] -= 1
        if available[e1] == 0:
            del available[e1]
        if available[e2] == 0:
            del available[e2]
        assert not has_complementary_path_pair(n, available, e1, e2)

    print("PASS: 3 disjoint opposite-single pairs; 0 admit complementary Hamilton paths.")
    print("Red order: 0-1-2-3-4-5-6-0")
    print("Blue order: 0-1-2-5-6-3-4-0")
    print("Doubled edges:", doubled)
    print("Red singles:", red_singles)
    print("Blue singles:", blue_singles)


if __name__ == "__main__":
    main()
