#!/usr/bin/env python3
"""Cached deeper/large-source extension of the exact rank-two census."""
from itertools import combinations
from rank_two_joint106 import (
    demand_profile,
    exact_joint_optimum,
    source_words,
    uniquely_decipherable,
)


def run_census():
    total_tested = total_ud = total_nonprefix = 0
    cache = {}
    for max_depth, sizes in ((5, (5,)), (6, (1, 2, 3, 4))):
        tested = ud = nonprefix = 0
        worst = (0.0, None)
        worst_nonprefix = (0.0, None)
        words = source_words(max_depth)
        marker_depth = 2 * max_depth + 1
        marker = "0" * marker_depth
        for size in sizes:
            for code in combinations(words, size):
                tested += 1
                if not uniquely_decipherable(code):
                    continue
                if not uniquely_decipherable(code + (marker,)):
                    raise AssertionError(("marker extension failed", code))
                ud += 1
                prefix = all(
                    not (v != u and v.startswith(u))
                    for u in code for v in code
                )
                if not prefix:
                    nonprefix += 1
                demands = tuple(demand_profile(code, max_depth))
                key = (demands, marker_depth)
                if key not in cache:
                    cache[key] = exact_joint_optimum(demands, marker_depth)
                optimum = cache[key]
                if optimum is None or optimum > 2 * size:
                    raise AssertionError(("2n finite gate failed", code, demands, optimum))
                ratio = optimum / size
                witness = (code, demands, optimum)
                if ratio > worst[0]:
                    worst = (ratio, witness)
                if not prefix and ratio > worst_nonprefix[0]:
                    worst_nonprefix = (ratio, witness)
        total_tested += tested
        total_ud += ud
        total_nonprefix += nonprefix
        print(
            f"K={max_depth}, sizes={sizes}: {ud}/{tested} UD; "
            f"non-prefix={nonprefix}; worst={worst}; "
            f"worst non-prefix={worst_nonprefix}"
        )
    print(
        f"TOTAL deeper census: {total_ud}/{total_tested} UD; "
        f"non-prefix={total_nonprefix}; distinct profiles={len(cache)}"
    )


if __name__ == "__main__":
    run_census()
