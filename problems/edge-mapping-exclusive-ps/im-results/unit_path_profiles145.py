#!/usr/bin/env python3
"""Extend the odd unit-site one-path census to all three other site holes.

The imported A11 generator enumerates path words, sink colours, residual/K5
capacities, hole allocations, and the remaining all-cycle parity.  This file
adds the four-unit case a+b=3, where every other deficient site is a hole and
therefore no outward anomaly can target a good deficient site.
"""
from collections import defaultdict
from itertools import product

from unit_path_profiles11 import capacities, main as check_previous_census, words


def extended_profiles():
    profiles = defaultdict(set)
    configurations = defaultdict(set)
    for n in range(2, 17):
        for k in range(n - 1):
            for left_anomaly, right_anomaly in product(range(2), repeat=2):
                if (left_anomaly and k == 0) or (right_anomaly and k == n - 2):
                    continue
                if n == 2 and (left_anomaly or right_anomaly):
                    continue
                anomaly_count = left_anomaly + right_anomaly
                for word, crosses, counts in words(
                    n, k, left_anomaly, right_anomaly
                ):
                    for sink_left, sink_right in product(range(2), repeat=2):
                        if (k > 0 and not sink_left) or (
                            k + 1 < n - 1 and not sink_right
                        ):
                            continue
                        rr = sink_left * sink_right
                        bb = (1 - sink_left) * (1 - sink_right)
                        if rr and (
                            (word[k] == 0) + (word[k + 1] == 0) != 1
                        ):
                            continue
                        if crosses + rr > 2:
                            continue
                        residual_left = (
                            (1 - sink_left) if k == 0 else left_anomaly
                        )
                        residual_right = (
                            (1 - sink_right)
                            if k == n - 2
                            else right_anomaly
                        )
                        inward_red = (
                            residual_left
                            + residual_right
                            - left_anomaly
                            - right_anomaly
                            - 2 * bb
                        )
                        if inward_red < 0:
                            continue
                        for mutual_holes in range(2):
                            for asym_holes, residual_parity, holes, extra in capacities(
                                counts, mutual_holes
                            ):
                                if asym_holes + mutual_holes != 3:
                                    continue
                                # Every other deficient site is residual at
                                # this centre.  There is no good deficient
                                # target for an outward anomaly.
                                if anomaly_count:
                                    continue
                                if not residual_parity:
                                    continue
                                assert n % 2 == (
                                    residual_parity - 1 - asym_holes - mutual_holes
                                ) % 2
                                key = (asym_holes, mutual_holes)
                                profile = (
                                    crosses,
                                    rr,
                                    anomaly_count,
                                    inward_red,
                                )
                                profiles[key].add(profile)
                                configurations[key].add(
                                    (
                                        n,
                                        word,
                                        k,
                                        sink_left,
                                        sink_right,
                                        holes,
                                        extra,
                                    )
                                )
    return profiles, configurations


def main():
    # Re-run the established a+b<=2 assertions first, guarding against drift
    # in the imported finite generator.
    check_previous_census()
    profiles, configurations = extended_profiles()
    expected = {
        (2, 1): {
            (0, 0, 0, 1),
            (0, 1, 0, 0),
            (1, 0, 0, 1),
        },
        (3, 0): {
            (0, 0, 0, 1),
            (1, 0, 0, 1),
        },
    }
    for key, target in expected.items():
        assert profiles[key] == target, (key, profiles[key], target)
        lengths = sorted({c[0] for c in configurations[key]})
        print(
            f"{key}: {sorted(profiles[key])}; "
            f"{len(configurations[key])} labelled configurations; "
            f"path lengths {lengths}"
        )
    assert set(profiles) == set(expected)
    print("All four-site a+b=3 one-path profile assertions passed.")


if __name__ == "__main__":
    main()
