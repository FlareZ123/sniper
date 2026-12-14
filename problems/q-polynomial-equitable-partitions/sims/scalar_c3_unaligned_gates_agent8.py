#!/usr/bin/env python3
"""Exact finite bridges for Agent 8's unaligned scalar-C3 companion.

No numerical prime/rank truncation is used to infer the analytic theorem.
Only Python's standard library is needed.
"""

import itertools
import json


EDGES = tuple(itertools.combinations(range(4), 2))
FULL = (1 << len(EDGES)) - 1
EDGE_INDEX = {edge: i for i, edge in enumerate(EDGES)}


def graph_mask(edges):
    return sum(1 << EDGE_INDEX[tuple(sorted(e))] for e in edges)


MATCHINGS = tuple(
    graph_mask(edges)
    for edges in (
        ((0, 1), (2, 3)),
        ((0, 2), (1, 3)),
        ((0, 3), (1, 2)),
    )
)


def matchings(g):
    return frozenset(i for i, m in enumerate(MATCHINGS) if g & m == m)


def permute(g, perm):
    return graph_mask(
        (perm[a], perm[b])
        for i, (a, b) in enumerate(EDGES)
        if g & (1 << i)
    )


def covered_vertices(g):
    return frozenset(v for i, e in enumerate(EDGES) if g & (1 << i) for v in e)


def canonical(pair):
    candidates = []
    for perm in itertools.permutations(range(4)):
        a, b = (permute(g, perm) for g in pair)
        candidates.extend(((a, b), (b, a)))
    return min(candidates)


def maximal_pair(a, b):
    for slot in (0, 1):
        old = (a, b)[slot]
        for bit in (1 << i for i in range(len(EDGES))):
            if old & bit:
                continue
            altered = [a, b]
            altered[slot] |= bit
            if matchings(altered[0]).isdisjoint(matchings(altered[1])):
                return False
    return True


def main():
    graphs = tuple(g for g in range(FULL + 1) if matchings(g))
    pairs = tuple(
        (a, b) for a in graphs for b in graphs if matchings(a).isdisjoint(matchings(b))
    )
    assert len(graphs) == 37
    assert len(pairs) == 648

    paw = graph_mask(((0, 1), (1, 2), (1, 3), (2, 3)))
    templates = (
        (paw, FULL ^ graph_mask(((0, 1),))),
        (paw, FULL ^ graph_mask(((2, 3),))),
    )
    template_classes = {canonical(pair) for pair in templates}
    assert len(template_classes) == 2
    maximal = tuple(pair for pair in pairs if maximal_pair(*pair))
    assert len(maximal) == 48
    assert {canonical(pair) for pair in maximal} == template_classes
    assert all(
        any(a & ma == a and b & mb == b for ma, mb in maximal)
        for a, b in pairs
    )

    exclusive_counts = {}
    for a, b in pairs:
        x, y = a & ~b, b & ~a
        assert x and y
        touched = covered_vertices(x | y)
        assert len(touched) >= 3
        exclusive_counts[len(touched)] = exclusive_counts.get(len(touched), 0) + 1
        for g, other in ((a, b), (b, a)):
            for idx in matchings(g):
                assert MATCHINGS[idx] & ~other

    # Abstract five-primary masks with isolated primary 0.  Even after
    # including every singleton and every pair avoiding 0, two first masks
    # cannot cover a coatom missing one of the four nonisolated primaries.
    masks = [0] + [1 << i for i in range(5)] + [
        (1 << i) | (1 << j) for i, j in itertools.combinations(range(1, 5), 2)
    ]
    coatom_checks = 0
    for missing in range(1, 5):
        required = 31 ^ (1 << missing)
        for a, b in itertools.product(masks, repeat=2):
            assert (a | b) & required != required
            coatom_checks += 1

    # Every primary has an opposite pair in the fixed disjoint cover,
    # so saturation would create a first triple.
    pair_masks = ((1 << 1) | (1 << 2), (1 << 3) | (1 << 4))
    for q in range(5):
        choices = [m for m in pair_masks if not m & (1 << q)]
        assert choices
        assert all((m | (1 << q)).bit_count() == 3 for m in choices)

    # The analytic bound is an exact integer <=8.  Its odd prime powers
    # therefore lie in this finite domain; this is not a prime cutoff
    # assumed before the Fourier argument.
    odd_prime_powers = []
    for p in range(3, 9, 2):
        if any(p % d == 0 for d in range(2, p)):
            continue
        value, exponent = p, 1
        while value <= 8:
            odd_prime_powers.append((p, exponent, value))
            value *= p
            exponent += 1
    assert odd_prime_powers == [(3, 1, 3), (5, 1, 5), (7, 1, 7)]
    assert 3 * 5 > 8

    result = {
        "status": "PASS",
        "graphs_with_perfect_matching": len(graphs),
        "ordered_pairs_with_disjoint_matching_sets": len(pairs),
        "maximal_ordered_pairs": len(maximal),
        "maximal_template_classes": len(template_classes),
        "all_pairs_embed_in_a_template": True,
        "exclusive_edge_vertex_union_histogram": exclusive_counts,
        "nonisolated_coatom_two_mask_checks": coatom_checks,
        "saturation_triple_checks": 5,
        "odd_prime_powers_at_most_eight": odd_prime_powers,
        "scope": "finite combinatorial and integer bridges only; analytic Fourier/grid proof separate",
    }
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
