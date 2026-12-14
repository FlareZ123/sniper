#!/usr/bin/env python3
"""Exhaustive classification of seven-site orders for the no-two-path-pair obstruction."""
from collections import Counter, defaultdict
from itertools import permutations


def cycle_edges(order):
    return [tuple(sorted((order[i], order[(i + 1) % len(order)]))) for i in range(len(order))]


def all_hamilton_paths(n):
    paths = defaultdict(list)
    for a in range(n):
        for b in range(a + 1, n):
            middle = [v for v in range(n) if v not in (a, b)]
            for p in permutations(middle):
                seq = (a,) + p + (b,)
                paths[(a, b)].append(Counter(
                    tuple(sorted((seq[i], seq[i + 1]))) for i in range(n - 1)
                ))
    return paths


def has_two_path_decomposition(n, red, blue, e1, e2, paths):
    available = Counter(red + blue)
    available[e1] -= 1
    available[e2] -= 1
    if not available[e1]:
        del available[e1]
    if not available[e2]:
        del available[e2]
    a, b = e1
    c, d = e2
    for (x, y), (z, w) in (((a, c), (b, d)), ((a, d), (b, c))):
        first_paths = paths[tuple(sorted((x, y)))]
        second_paths = paths[tuple(sorted((z, w)))]
        for first in first_paths:
            if any(first[e] > available[e] for e in first):
                continue
            remainder = Counter({
                e: count - first[e]
                for e, count in available.items()
                if count - first[e] > 0
            })
            if remainder in second_paths:
                return True
    return False


def canonical_cycle(order):
    variants = []
    for i in range(len(order)):
        q = order[i:] + order[:i]
        variants.extend((q, tuple(reversed(q))))
    return min(variants)


def dihedral_key(order):
    n = len(order)
    return min(
        canonical_cycle(tuple((sign * v + shift) % n for v in order))
        for sign in (1, -1) for shift in range(n)
    )


def main():
    n = 7
    red = cycle_edges(tuple(range(n)))
    red_set = set(red)
    paths = all_hamilton_paths(n)
    obstructed = []

    for tail in permutations(range(1, n)):
        if tail[0] > tail[-1]:
            continue
        order = (0,) + tail
        blue = cycle_edges(order)
        blue_set = set(blue)
        red_singles = sorted(red_set - blue_set)
        blue_singles = sorted(blue_set - red_set)
        disjoint_pairs = [
            (r, b) for r in red_singles for b in blue_singles
            if set(r).isdisjoint(b)
        ]
        if disjoint_pairs and all(
            not has_two_path_decomposition(n, red, blue, r, b, paths)
            for r, b in disjoint_pairs
        ):
            obstructed.append(order)

    orbits = defaultdict(list)
    for order in obstructed:
        orbits[dihedral_key(order)].append(order)

    assert len(obstructed) == 21
    assert len(orbits) == 3
    assert sorted(len(v) for v in orbits.values()) == [7, 7, 7]
    representatives = (
        (0, 1, 2, 5, 6, 3, 4),
        (0, 1, 2, 6, 4, 5, 3),
        (0, 1, 3, 2, 4, 6, 5),
    )
    assert {dihedral_key(x) for x in representatives} == set(orbits)

    print("normalized cyclic orders:", 360)
    print("orders with no decomposable disjoint opposite-single pair:", len(obstructed))
    for rep, members in sorted(orbits.items()):
        print("representative:", rep, "orbit size:", len(members))


if __name__ == "__main__":
    main()
