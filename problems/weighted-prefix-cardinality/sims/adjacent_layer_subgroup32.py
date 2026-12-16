#!/usr/bin/env python3
"""Exact literal diagnostics for the adjacent-composition subgroup lemma.

This verifies the finite folding statements only. It does not numerically
certify the scalar asymptotic cardinality lower bound.
"""

import itertools
import json
from math import gcd

from subgroup_kraft_gap32 import folded_positive_core, ud


def band(k, t):
    return ["".join(w) for w in itertools.product("ab", repeat=k)
            if w.count("a") in (t, t + 1)]


def cyclic_index(words):
    maps = folded_positive_core(words)
    assert maps[0] == maps[1]
    n = len(maps[0])
    assert min(maps[0]) >= 0
    visited, v = set(), 0
    while v not in visited:
        visited.add(v)
        v = maps[0][v]
    assert v == 0 and len(visited) == n
    rank = sum(x >= 0 for a in maps for x in a) - n + 1
    assert rank == n + 1
    return n


def main():
    adjacent_cases = 0
    for k in range(2, 9):
        for t in range(k):
            assert cyclic_index(band(k, t)) == k
            adjacent_cases += 1
    gcd_cases = 0
    for k in (3, 5, 7):
        words = band(k, k // 2)
        for h in range(1, 7):
            source = sorted(set(words + ["a" + "b" * (h - 1)]))
            assert cyclic_index(source) == gcd(k, h)
            gcd_cases += 1

    u, v = "abb", "aa"
    example = sorted(set(band(5, 2) + [u]))
    assert u in example and u + v in example and v + u in example
    assert u + v != v + u
    assert u + (v + u) == (u + v) + u
    assert not ud(example)
    assert cyclic_index(example) == 1
    print(json.dumps({
        "status": "PASS",
        "adjacent_layer_cases": adjacent_cases,
        "lengths": [2, 8],
        "gcd_cases": gcd_cases,
        "gcd_lengths": [3, 5, 7],
        "short_lengths": [1, 6],
        "explicit_non_ud_example": {
            "u": u, "v": v, "left_factors": [u, v + u],
            "right_factors": [u + v, u], "cardinality": len(example),
            "subgroup_index": 1,
        },
        "scope": "Exact subgroup and ambiguity diagnostics; no numerical asymptotic claim."
    }, indent=2))


if __name__ == "__main__":
    main()
