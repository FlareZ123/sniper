#!/usr/bin/env python3
"""Exact arithmetic diagnostic for the weighted signed-cube support hierarchy.

The unbounded proof is analytic in the companion manuscript. This independent
comparison checks the positive-splitting recurrence against actual simplicial
closed neighborhoods, with ordinary integer arithmetic and no matrix numerics.
"""
from itertools import combinations
from math import comb


def splitting_step(previous):
    """previous[r] is the smaller-cube generalized weight, previous[0] = 0."""
    dimension = len(previous) - 1
    result = [0]
    for rank in range(1, 2 * dimension + 1):
        result.append(min(
            previous[k] + max(rank, previous[rank-k])
            for k in range((rank + 1)//2, min(rank, dimension) + 1)
        ))
    return result


def direct_harper_profile(n):
    """Return r + |N[I_r]| by constructing every initial segment in Q_(n-1)."""
    d = n - 1
    vertices = (
        sum(1 << i for i in subset)
        for size in range(d + 1)
        for subset in combinations(range(d), size)
    )
    neighborhood = set()
    profile = [0]
    for rank, vertex in enumerate(vertices, 1):
        neighborhood.add(vertex)
        neighborhood.update(vertex ^ (1 << i) for i in range(d))
        profile.append(rank + len(neighborhood))
    return profile


def main():
    profile = [0, 2]
    checked = 1
    for n in range(1, 10):
        if n > 1:
            profile = splitting_step(profile)
        direct = direct_harper_profile(n)
        assert profile == direct, (n, profile, direct)
        assert all(profile[r] == r*n-comb(r, 2)+1
                   for r in range(1, n+1))
        assert all(a < b for a, b in zip(profile, profile[1:]))
        # Parity switching identifies the orthogonal complementary eigenspace
        # with the same support hierarchy. Wei duality predicts this partition.
        positive = set(profile[1:])
        reflected = {2**n + 1 - value for value in profile[1:]}
        assert not positive & reflected
        assert positive | reflected == set(range(1, 2**n + 1))
        print(f"n={n}: all {len(profile)-1} ranks PASS; "
              f"first n weights {profile[1:n+1]}")
        if n > 1:
            checked += len(profile) - 1
    print(f"PASS: {checked} exact rank values through dimension 9")


if __name__ == "__main__":
    main()

