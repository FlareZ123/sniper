#!/usr/bin/env python3
"""Independent exact checks for X_{a,n}; no author checker is imported.

For each supplied a:n pair, inspect every deletion of size 2a-1 and 2a.
The first layer verifies the lower connectivity bound; the second is compared
against the complete analytic classification, including every a=3 exception.
"""

from __future__ import annotations

import argparse
import itertools
import json
import time


def adjacency(a: int, n: int) -> list[int]:
    result = []
    for v in range(a * n):
        i, j = divmod(v, a)
        bits = 0
        for w in range(a * n):
            h, k = divmod(w, a)
            if j != k and ((i - h) % n in (0, 1, n - 1)):
                bits |= 1 << w
        result.append(bits)
    return result


def component_sizes(adj: list[int], alive: int) -> tuple[int, ...]:
    sizes = []
    unseen = alive
    while unseen:
        frontier = unseen & -unseen
        reached = frontier
        unseen ^= frontier
        while frontier:
            new = 0
            while frontier:
                bit = frontier & -frontier
                frontier ^= bit
                new |= adj[bit.bit_length() - 1]
            frontier = new & unseen
            reached |= frontier
            unseen ^= frontier
        sizes.append(reached.bit_count())
    return tuple(sorted(sizes))


def predicted_cuts(a: int, n: int, adj: list[int]) -> dict[int, str]:
    layers = [((1 << a) - 1) << (a * i) for i in range(n)]
    cuts: dict[int, str] = {}
    for i, j in itertools.combinations(range(n), 2):
        if (i - j) % n not in (1, n - 1):
            cuts[layers[i] | layers[j]] = "two_nonconsecutive_layers"
    if a == 3:
        for v, neighbors in enumerate(adj):
            assert neighbors not in cuts, ("unexpected duplicate", v)
            cuts[neighbors] = "vertex_neighborhood"
    expected = n * (n - 3) // 2 + (3 * n if a == 3 else 0)
    assert len(cuts) == expected
    return cuts


def check(a: int, n: int) -> dict:
    assert a >= 3 and n >= 4
    started = time.monotonic()
    order, kappa = a * n, 2 * a
    adj = adjacency(a, n)
    assert all(row.bit_count() == 3 * (a - 1) for row in adj)
    full = (1 << order) - 1
    predicted = predicted_cuts(a, n, adj)
    checked = {kappa - 1: 0, kappa: 0}
    actual: dict[int, tuple[int, ...]] = {}
    for k in (kappa - 1, kappa):
        for vertices in itertools.combinations(range(order), k):
            deleted = sum(1 << v for v in vertices)
            components = component_sizes(adj, full ^ deleted)
            checked[k] += 1
            if len(components) > 1:
                assert k == kappa, ("smaller cut", a, n, vertices)
                actual[deleted] = components
    assert set(actual) == set(predicted), {
        "unexpected": sorted(set(actual) - set(predicted)),
        "missing": sorted(set(predicted) - set(actual)),
    }
    assert all(len(sizes) == 2 for sizes in actual.values())
    profiles: dict[str, int] = {}
    for sizes in actual.values():
        key = "+".join(map(str, sizes))
        profiles[key] = profiles.get(key, 0) + 1

    # The explicit generator subgroup and invariant used to identify all layers.
    permutations = [
        [((v // a + 1) % n) * a + v % a for v in range(order)],
        [((-(v // a)) % n) * a + v % a for v in range(order)],
    ]
    for j in range(a - 1):
        permutations.append([
            (v // a) * a + (j + 1 if v % a == j else j if v % a == j + 1 else v % a)
            for v in range(order)
        ])
    for perm in permutations:
        assert sorted(perm) == list(range(order))
        for v in range(order):
            image = sum(1 << perm[w] for w in range(order) if adj[v] >> w & 1)
            assert image == adj[perm[v]]
    counts = {"within_layer": set(), "consecutive_layers": set()}
    for v, w in itertools.combinations(range(order), 2):
        if adj[v] >> w & 1:
            kind = "within_layer" if v // a == w // a else "consecutive_layers"
            counts[kind].add((adj[v] & adj[w]).bit_count())
    assert counts == {"within_layer": {3 * (a - 2)}, "consecutive_layers": {2 * (a - 2)}}
    return {
        "a": a, "n": n, "vertices": order, "degree": 3 * (a - 1),
        "connectivity": kappa, "checked_deletions": checked,
        "minimum_cut_count": len(actual),
        "two_layer_cuts": sum(kind == "two_nonconsecutive_layers" for kind in predicted.values()),
        "neighborhood_cuts": sum(kind == "vertex_neighborhood" for kind in predicted.values()),
        "component_size_profiles": profiles,
        "common_neighbor_counts": {key: sorted(value) for key, value in counts.items()},
        "verified_automorphism_generators": len(permutations),
        "seconds": round(time.monotonic() - started, 6),
        "status": "PASS",
    }


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("cases", nargs="*", default=["3:4", "3:5", "3:6", "3:7", "4:4", "4:5", "5:4"])
    parser.add_argument("--output")
    args = parser.parse_args()
    cases = [check(*map(int, item.split(":"))) for item in args.cases]
    out = {"checker": "independent_agent146_minimum_cuts", "cases": cases,
           "total_deletions": sum(sum(c["checked_deletions"].values()) for c in cases),
           "status": "PASS"}
    data = json.dumps(out, indent=2, sort_keys=True) + "\n"
    if args.output:
        with open(args.output, "w", encoding="utf-8") as handle:
            handle.write(data)
    print(data)


if __name__ == "__main__":
    main()
