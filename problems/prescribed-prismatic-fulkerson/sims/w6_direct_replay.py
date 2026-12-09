#!/usr/bin/env python3
"""Reconstructed literal W6 replay for the A24 finite-check scope.

The existing A95 partition and full-order witness routines are reused.
This does not independently establish completeness of the input catalogue.
"""
import argparse
from pathlib import Path

from w6_c17_inputs import load_presentations
from w6_singleton_gluing_agent95 import (
    BLUE_BOUNDARIES, EVEN_ASSIGNMENTS, build_orders, compositions_eeo, extend_partition,
    five_class_partitions, odd_gap,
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
    check_first_certificate_obstruction(fixed)
    return fixed, extra


def check_first_certificate_obstruction(fixed):
    """Regression: a single first C17 certificate cannot serve every lift."""
    blue = canonical(fixed[0])
    assert blue == (0, 2, 9, 7, 10, 16, 14, 4, 15, 8, 5, 1, 12, 6, 13, 11, 3)
    parts = five_class_partitions(blue)
    assert len(parts) == 47 and parts[0][0] == (0, 1, 3)
    red, full_blue = build_orders(blue, (0, 0, 17), (0, 2, 15), BLUE_BOUNDARIES[0])
    def allowed(u):
        return {mask for mask in range(64) if mask.bit_count() % 2 == 0
                and all(odd_gap(order, {u} | {17 + j for j in range(6) if mask >> j & 1})
                        for order in (red, full_blue))}
    allowed_first = [allowed(u) for u in parts[0][0]]
    assert allowed_first == [{0, 9, 48}, {0, 30}, {0, 18}]
    assert not any(all(masks[i] in allowed_first[i] for i in range(3))
                   for masks in EVEN_ASSIGNMENTS)
    assert extend_partition(red, full_blue, [parts[0]]) is None
    good_classes = [
        {0, 17, 20}, {2, 19, 22}, {3, 18, 21},
        {4, 5, 8, 9, 14, 15, 16}, {1, 6, 7, 10, 11, 12, 13},
    ]
    assert set().union(*good_classes) == set(range(23))
    assert sum(map(len, good_classes)) == 23
    assert all(odd_gap(order, cls) for order in (red, full_blue) for cls in good_classes)
    print("PASS quantifier regression: first triple (0,1,3) fails; (0,2,3) succeeds")


def check_orbit(fixed, path):
    """Independently reconstruct the entire independent D17 x D17 orbit."""
    from collections import Counter

    bases = {canonical(b) for b in fixed} | {canonical(inverse(b)) for b in fixed}
    assert len(bases) == 20
    union = set()
    sizes = Counter()
    for b in sorted(bases):
        orbit = set()
        for sign in (1, -1):
            for shift in range(17):
                q = tuple((sign * x + shift) % 17 for x in b)
                for start in range(17):
                    orbit.add(q[start:] + q[:start])
                    orbit.add(tuple(q[(start - i) % 17] for i in range(17)))
        assert not union.intersection(orbit), "canonical orbits overlap"
        sizes[len(orbit)] += 1
        union.update(orbit)
    actual = read_orders(path, len(union))
    assert len(set(actual)) == len(actual) and set(actual) == union
    assert sizes == {578: 8, 1156: 12} and len(union) == 18496
    print("PASS exact orbit: 8 x 578 + 12 x 1156 = 18496 distinct orders")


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
    parser.add_argument("--orbit", help="Compare the C++ orbit output against an independent exact expansion")
    args = parser.parse_args()
    fixed, extra = checked_inputs(args.fixed, args.inverse)
    if args.orbit:
        check_orbit(fixed, args.orbit)
    if not args.inputs_only:
        original = verify_lifts(fixed, "fixed")
        additional = verify_lifts(extra, "additional-inverse")
        print(f"PASS direct fixed={original} additional_inverse={additional}")


if __name__ == "__main__":
    main()
