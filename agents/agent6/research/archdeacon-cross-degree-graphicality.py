#!/usr/bin/env python3
"""Necessary simple-graph degree-sequence filter for Archdeacon cross quartets."""
from itertools import combinations
from random import Random

N = 9


def erdos_gallai(degrees):
    if len(degrees) != N or any(d < 0 or d >= N for d in degrees):
        return False
    d = sorted(degrees, reverse=True)
    if sum(d) % 2:
        return False
    prefix = [0]
    for x in d:
        prefix.append(prefix[-1] + x)
    for k in range(1, N + 1):
        rhs = k * (k - 1) + sum(min(k, x) for x in d[k:])
        if prefix[k] > rhs:
            return False
    return True


def graphical_completion(lower_bounds, edge_count):
    """Return a graphical degree completion, or None if none exists.

    lower_bounds[v] is the required cross-quartet degree of common vertex v.
    A cross quartet {a,b,u,v} is an edge uv in a simple graph on nine vertices.
    """
    if len(lower_bounds) != N or any(x < 0 or x > N - 1 for x in lower_bounds):
        return None
    slack = 2 * edge_count - sum(lower_bounds)
    if slack < 0:
        return None
    caps = [N - 1 - x for x in lower_bounds]
    seq = list(lower_bounds)

    def rec(i, remaining):
        if i == N:
            return tuple(seq) if remaining == 0 and erdos_gallai(seq) else None
        for extra in range(min(caps[i], remaining) + 1):
            seq[i] += extra
            found = rec(i + 1, remaining - extra)
            if found is not None:
                return found
            seq[i] -= extra
        return None

    return rec(0, slack)


def degree_sequence_from_edges(edges):
    d = [0] * N
    for u, v in edges:
        d[u] += 1
        d[v] += 1
    return d


def self_test():
    assert erdos_gallai([2] * 9)
    assert not erdos_gallai([8] + [0] * 8)
    assert graphical_completion([2] * 9, 9) is not None
    positive_slack = graphical_completion([1] * 9, 6)
    assert positive_slack is not None and sum(positive_slack) == 12
    assert graphical_completion([8] + [0] * 8, 4) is None

    rng = Random(20261216)
    all_edges = list(combinations(range(N), 2))
    for _ in range(1000):
        chosen = [e for e in all_edges if rng.randrange(2)]
        actual = degree_sequence_from_edges(chosen)
        witness = graphical_completion(actual, len(chosen))
        assert witness is not None
        assert all(witness[i] >= actual[i] for i in range(N))
        assert sum(witness) == 2 * len(chosen)
        assert erdos_gallai(witness)

    print("PASS: Erdős-Gallai and 1,000 generated graph completion checks")


if __name__ == "__main__":
    self_test()
