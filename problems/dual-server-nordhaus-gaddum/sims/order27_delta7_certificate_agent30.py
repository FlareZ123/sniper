#!/usr/bin/env python3
"""Exact finite certificate for the order-27 minimum-degree-seven branch.

No numerical optimizer or imported project module is used.  The two checks are:
1. the 6,212 cross-intersecting ordered pairs of graphs on five vertices;
2. each integer deficit state in the one-sided 16-to-zero repair schedule.

See order27-delta7-agent30.md for the graph-theoretic reduction.
"""
from fractions import Fraction
from itertools import combinations
from math import comb
import json


def choose(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def bad_seed_probability(x, d):
    """Probability one of two disjoint random pairs lies in a fixed d-set."""
    assert x >= 4
    return (2 * Fraction(choose(d, 2), choose(x, 2))
            - Fraction(choose(d, 4), choose(x, 4)))


def complement_expectation(white, deficient, coverage):
    answer = ((white - deficient)
              * bad_seed_probability(deficient, coverage))
    if deficient > 4:
        answer += ((deficient - 4)
                   * bad_seed_probability(deficient - 1, coverage - 1))
    return answer


def verify_repairs():
    schedule = [(24, 16, 11), (23, 11, 7), (22, 7, 4),
                (21, 4, 2), (20, 2, 1), (19, 1, 0)]
    checked = 0
    exceptional = []
    for white, cap, target in schedule:
        for deficient in range(1, cap + 1):
            checked += 1
            if deficient <= target:
                continue
            # A counterexample to this transition would have every white
            # closed neighborhood meeting the deficient set in at most d.
            d = deficient - target - 1
            if d < 1:
                continue  # Selecting one deficient vertex covers itself.
            if white * d < 6 * deficient:
                continue  # Degree >=7, at most two opposite-color vertices.
            assert deficient >= 4
            value = complement_expectation(white, deficient, d)
            assert value < 2, (white, deficient, d, value)
            exceptional.append([white, deficient, d, str(value)])
    return {"schedule": schedule, "integer_states_checked": checked,
            "complement_expectations": exceptional}


def verify_cross_intersecting_graphs():
    edges = [sum(1 << x for x in e) for e in combinations(range(5), 2)]
    meet = [sum(1 << j for j, f in enumerate(edges) if e & f)
            for e in edges]
    disjoint = [sum(1 << j for j, f in enumerate(edges) if not e & f)
                for e in edges]
    checked = 0
    minimum = 20
    minimizers = 0
    for first in range(1 << 10):
        allowed = (1 << 10) - 1
        for i in range(10):
            if first >> i & 1:
                allowed &= meet[i]
        second = allowed
        while True:
            checked += 1
            forced = (first.bit_count() + second.bit_count()
                      + sum(not (first >> i & 1)
                            and not (second & disjoint[i])
                            for i in range(10))
                      + sum(not (second >> i & 1)
                            and not (first & disjoint[i])
                            for i in range(10)))
            assert forced >= 6, (first, second, forced)
            if forced < minimum:
                minimum = forced
                minimizers = 1
            elif forced == minimum:
                minimizers += 1
            if second == 0:
                break
            second = (second - 1) & allowed
    assert (checked, minimum, minimizers) == (6212, 6, 100)
    return {"cross_intersecting_graph_pairs": checked,
            "minimum_forced_trace_types": minimum,
            "minimizers": minimizers}


if __name__ == "__main__":
    print(json.dumps({"five_point_check": verify_cross_intersecting_graphs(),
                      "repair_check": verify_repairs()}, indent=2))
