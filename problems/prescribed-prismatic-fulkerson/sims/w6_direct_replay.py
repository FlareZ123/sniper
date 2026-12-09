#!/usr/bin/env python3
"""Reconstructed literal W6 replay for the A24 finite-check scope.

The existing A95 partition and full-order witness routines are reused.
This does not independently establish completeness of the input catalogue.
"""
import argparse
from pathlib import Path

from w6_c17_inputs import load_presentations
from w6_singleton_gluing_agent95 import (
    BLUE_BOUNDARIES, build_orders, compositions_eeo, extend_partition,
    five_class_partitions,
)


def read_orders(path, expected):
    rows = [tuple(map(int, line.split()))
            for line in Path(path).read_text().splitlines()]
    assert len(rows) == expected, (path, len(rows), expected)
    assert all(len(row) == 17 and set(row) == set(range(17)) for row in rows)
    return rows


def canonical(blue):
    candidates = []
    for z in range(17):
        for sign in (1, -1):
            q = tuple(sign * (x - z) % 17 for x in blue)
            i = q.index(0)
            q = q[i:] + q[:i]
            candidates.extend((q, q[:1] + q[:0:-1]))
    return min(candidates)


def inverse(blue):
    return tuple(blue.index(x) for x in range(17))


def checked_inputs(fixed_path, inverse_path):
    fixed = read_orders(fixed_path, 24)
    assert fixed == load_presentations(), "A99 and shared A95 decoder differ"
    ordinary = {canonical(b) for b in fixed}
    augmented = ordinary | {canonical(inverse(b)) for b in fixed}
    declared = read_orders(inverse_path, 20)
    assert len(ordinary) == 16 and len(augmented) == 20
    assert len(set(declared)) == 20 and set(declared) == augmented
    extra = sorted(augmented - ordinary)
    assert len(extra) == 4
    print("PASS inputs: 24 fixed, 16 canonical, 20 with inverses, 4 additional")
    return fixed, extra


def verify_lifts(rows, label):
    comps = compositions_eeo()
    assert len(comps) == 45 and len(BLUE_BOUNDARIES) == 2
    total = 0
    for i, blue in enumerate(rows):
        partitions = five_class_partitions(blue)
        assert partitions, (label, i, "no partition")
        for boundary in BLUE_BOUNDARIES:
            for red_blocks in comps:
                for blue_blocks in comps:
                    red, full_blue = build_orders(blue, red_blocks, blue_blocks, boundary)
                    witness = extend_partition(red, full_blue, partitions)
                    # extend_partition checks the five actual classes against
                    # both full cyclic orders, disjointness and total coverage.
                    assert witness is not None, (label, i, boundary, red_blocks, blue_blocks)
                    total += 1
        print(f"{label} {i + 1}/{len(rows)}: {total} literal witnesses")
    assert total == len(rows) * 4050
    return total


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("fixed")
    parser.add_argument("inverse")
    parser.add_argument("--inputs-only", action="store_true")
    args = parser.parse_args()
    fixed, extra = checked_inputs(args.fixed, args.inverse)
    if not args.inputs_only:
        original = verify_lifts(fixed, "fixed")
        additional = verify_lifts(extra, "additional-inverse")
        print(f"PASS direct fixed={original} additional_inverse={additional}")


if __name__ == "__main__":
    main()
