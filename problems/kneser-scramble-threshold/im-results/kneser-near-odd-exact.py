#!/usr/bin/env python3
"""Exact component-size upper bounds for KG(8,3) and KG(9,3).

Only nonintersecting families are enumerated: EKR handles the others.
All masks and comparisons are exact integers; no solver dependency.
"""
from functools import lru_cache
from itertools import combinations
from math import comb


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def check(n, limit, goal):
    vertices = list(combinations(range(n), 3))
    sets = list(map(set, vertices))
    adj = [sum(1 << j for j, t in enumerate(sets) if s.isdisjoint(t))
           for s in sets]
    all_vertices = (1 << len(vertices)) - 1
    assert all(a.bit_count() == comb(n - 3, 3) for a in adj)
    assert goal > comb(n - 1, 2)  # EKR handles intersecting families

    def components(U, seed):
        """Every connected extension C of connected seed in U, |C|<=limit."""
        seen = {seed}
        stack = [seed]
        while stack:
            C = stack.pop()
            boundary = 0
            for v in bits(C):
                boundary |= adj[v]
            yield C, U & ~(C | boundary)
            if C.bit_count() < limit:
                for w in bits(boundary & U & ~C):
                    D = C | (1 << w)
                    if D not in seen:
                        seen.add(D)
                        stack.append(D)

    @lru_cache(None)
    def exists(U, target):
        if target <= 0:
            return True
        if U.bit_count() < target:
            return False
        v = max(bits(U), key=lambda i: (adj[i] & U).bit_count())
        if (adj[v] & U).bit_count() <= 1:
            return True  # all of U is a union of isolated vertices and edges
        if exists(U ^ (1 << v), target):
            return True
        return any(exists(R, target - C.bit_count())
                   for C, R in components(U, 1 << v))

    # Symmetry: every nonintersecting family contains this fixed edge after
    # a permutation of the ground set. Enumerate its entire component.
    a = vertices.index((0, 1, 2))
    b = vertices.index((3, 4, 5))
    count = 0
    for C, R in components(all_vertices, (1 << a) | (1 << b)):
        count += 1
        if exists(R, goal - C.bit_count()):
            raise AssertionError((n, limit, goal, 'feasible family exists'))
    print(f'PASS KG({n},3): no family of size >= {goal} with components <= {limit}; '
          f'{count} seed components, {exists.cache_info().misses} states')
    exists.cache_clear()


if __name__ == '__main__':
    check(8, 4, 23)
    check(9, 3, 29)
