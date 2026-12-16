#!/usr/bin/env python3
"""Search balanced switch partitions for the seven-site exchange argument.

A returned partition is sufficient for the standard shortest-connector proof:
every side choice is a Hamilton tour, and every opposite pair in one part is
either incident or has a complementary two-Hamilton-path decomposition.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, permutations, product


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


def has_two_path_decomposition(n, red, blue, r, b, paths):
    available = Counter(red + blue)
    available[r] -= 1
    available[b] -= 1
    if not available[r]:
        del available[r]
    if not available[b]:
        del available[b]
    a1, a2 = r
    b1, b2 = b
    for (x, y), (z, w) in (((a1, b1), (a2, b2)), ((a1, b2), (a2, b1))):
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


def balanced_partitions(red_singles, blue_singles):
    red_singles = tuple(sorted(red_singles))
    blue_singles = tuple(sorted(blue_singles))

    @lru_cache(maxsize=None)
    def rec(rs, bs):
        if not rs:
            return [()] if not bs else []
        first = rs[0]
        out = []
        for size in range(1, min(len(rs), len(bs)) + 1):
            for rtail in combinations(rs[1:], size - 1):
                rpart = (first,) + rtail
                remaining_r = tuple(e for e in rs if e not in rpart)
                for bpart in combinations(bs, size):
                    remaining_b = tuple(e for e in bs if e not in bpart)
                    for rest in rec(remaining_r, remaining_b):
                        out.append(((rpart, tuple(bpart)),) + rest)
        return out

    return rec(red_singles, blue_singles)


def is_hamilton(edges, n):
    degree = [0] * n
    adjacency = [set() for _ in range(n)]
    for a, b in edges:
        degree[a] += 1
        degree[b] += 1
        adjacency[a].add(b)
        adjacency[b].add(a)
    if any(d != 2 for d in degree):
        return False
    seen = {0}
    stack = [0]
    while stack:
        u = stack.pop()
        for v in adjacency[u] - seen:
            seen.add(v)
            stack.append(v)
    return len(seen) == n


def switchable(parts, common, n):
    for choices in product((0, 1), repeat=len(parts)):
        edges = list(common)
        for choice, (red_part, blue_part) in zip(choices, parts):
            edges.extend(blue_part if choice else red_part)
        if not is_hamilton(edges, n):
            return False
    return True


def valid_exchange_parts(parts, red, blue, paths, n):
    for red_part, blue_part in parts:
        for r in red_part:
            for b in blue_part:
                if set(r).isdisjoint(b) and not has_two_path_decomposition(n, red, blue, r, b, paths):
                    return False
    return True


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
    hard = []
    solved = 0

    for tail in permutations(range(1, n)):
        if tail[0] > tail[-1]:
            continue
        order = (0,) + tail
        blue = cycle_edges(order)
        blue_set = set(blue)
        common = sorted(red_set & blue_set)
        red_singles = sorted(red_set - blue_set)
        blue_singles = sorted(blue_set - red_set)
        found = None

        for parts in balanced_partitions(red_singles, blue_singles):
            if not switchable(parts, common, n):
                continue
            if valid_exchange_parts(parts, red, blue, paths, n):
                found = parts
                break

        if found is None:
            hard.append(order)
        else:
            solved += 1

    orbits = defaultdict(list)
    for order in hard:
        orbits[dihedral_key(order)].append(order)

    print("normalized orders:", 360)
    print("orders with a sufficient switch partition:", solved)
    print("orders with no partition found:", len(hard))
    print("hard dihedral orbits:", len(orbits))
    for rep, members in sorted(orbits.items()):
        print("hard representative:", rep, "orbit size:", len(members))


if __name__ == "__main__":
    main()
