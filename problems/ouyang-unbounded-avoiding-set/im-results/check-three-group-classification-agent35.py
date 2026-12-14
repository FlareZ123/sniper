#!/usr/bin/env python3
"""Check the literal order-16/order-25 witnesses; no search or third-party imports.

The written note proves the unrestricted classification relative to A28's
density/parity theorems. This script checks only the displayed finite data.
"""
import json
from collections import Counter
from itertools import product
from math import prod

WITNESSES = (
    {
        "group": "C16",
        "moduli": (16,),
        "sizes": (9, 9),
        "defect": 0,
        "targets": (0, 1, 4),
        "A": (0, 1, 4, 8, 9, 10, 12, 13, 14),
        "D": (1, 2, 3, 5, 6, 7, 11, 14, 15),
        "edges": (
            (1, 1, 0), (14, 14, 0),
            (0, 15, 1), (4, 3, 1), (8, 7, 1), (12, 11, 1),
            (9, 5, 4), (10, 6, 4),
        ),
    },
    {
        "group": "C2 x C8",
        "moduli": (2, 8),
        "sizes": (9, 9),
        "defect": 0,
        "targets": (0, 2, 5),
        "A": (0, 2, 3, 5, 6, 11, 13, 14, 15),
        "D": (1, 2, 4, 5, 7, 8, 9, 10, 12),
        "edges": (
            (2, 2, 0), (5, 5, 0),
            (3, 1, 2), (6, 4, 2), (11, 9, 2), (14, 12, 2),
            (13, 8, 5), (15, 10, 5),
        ),
    },
    {
        "group": "C4 x C4",
        "moduli": (4, 4),
        "sizes": (9, 9),
        "defect": 0,
        "targets": (0, 1, 4),
        "A": (0, 1, 3, 4, 7, 12, 13, 14, 15),
        "D": (1, 2, 4, 5, 6, 8, 9, 10, 11),
        "edges": (
            (1, 1, 0), (4, 4, 0),
            (3, 2, 1), (7, 6, 1),
            (12, 8, 4), (13, 9, 4), (14, 10, 4), (15, 11, 4),
        ),
    },
    {
        "group": "C5 x C5",
        "moduli": (5, 5),
        "sizes": (14, 14),
        "defect": 1,
        "targets": (0, 1, 5),
        "A": (0, 1, 2, 4, 5, 6, 9, 10, 14, 20, 21, 22, 23, 24),
        "D": (2, 3, 6, 7, 8, 10, 11, 12, 13, 15, 16, 17, 18, 19),
        "edges": (
            (2, 2, 0), (6, 6, 0), (10, 10, 0),
            (4, 3, 1), (9, 8, 1), (14, 13, 1),
            (20, 15, 5), (21, 16, 5), (22, 17, 5),
            (23, 18, 5), (24, 19, 5),
        ),
    },
)


def require(condition, message):
    """Remain active under python -O, unlike an assert statement."""
    if not condition:
        raise ValueError(message)


def coordinates(value, moduli):
    result = []
    for modulus in moduli:
        value, coordinate = divmod(value, modulus)
        result.append(coordinate)
    require(value == 0, "element outside coordinate range")
    return tuple(result)


def subtract(left, right, moduli):
    """Mixed-radix encoding: first coordinate is the least significant."""
    output = 0
    stride = 1
    for a, d, modulus in zip(
        coordinates(left, moduli), coordinates(right, moduli), moduli
    ):
        output += ((a - d) % modulus) * stride
        stride *= modulus
    return output


def check_witness(witness):
    moduli = witness["moduli"]
    order = prod(moduli)
    require(order in (16, 25), "unexpected base group order")
    targets, left, right = (
        witness["targets"], witness["A"], witness["D"]
    )
    for name, elements, expected_size in (
        ("targets", targets, 3),
        ("A", left, witness["sizes"][0]),
        ("D", right, witness["sizes"][1]),
    ):
        require(len(elements) == len(set(elements)) == expected_size,
                f"{witness['group']}: wrong cardinality for {name}")
        require(all(0 <= element < order for element in elements),
                f"{witness['group']}: out-of-range {name}")

    edges = []
    for a, d in product(left, right):
        target = subtract(a, d, moduli)
        if target in targets:
            edges.append((a, d, target))

    require(len(witness["edges"]) == len(set(witness["edges"])),
            "duplicate certificate edge")
    require(sorted(edges) == sorted(witness["edges"]),
            f"{witness['group']}: complete edge list disagrees")
    left_degrees = Counter(a for a, d, target in edges)
    right_degrees = Counter(d for a, d, target in edges)
    require(all(left_degrees[a] <= 1 for a in left),
            f"{witness['group']}: repeated left endpoint")
    require(all(right_degrees[d] <= 1 for d in right),
            f"{witness['group']}: repeated right endpoint")
    occupancy = len(left) + len(right)
    require(9 * order - 8 * occupancy == witness["defect"],
            f"{witness['group']}: wrong density defect")
    require(occupancy == (9 * order) // 8,
            f"{witness['group']}: integer density upper bound not attained")
    counts = Counter(target for a, d, target in edges)
    return {
        "group": witness["group"],
        "order": order,
        "occupancy": occupancy,
        "density_defect": 9 * order - 8 * occupancy,
        "cross_pairs_checked": len(left) * len(right),
        "edges": len(edges),
        "counts_by_target": {str(target): counts[target] for target in targets},
        "maximum_left_degree": max(left_degrees.values(), default=0),
        "maximum_right_degree": max(right_degrees.values(), default=0),
    }


def main():
    old_U = {1, 2, 5, 9, 10, 11, 13, 14, 15}
    require({(element - 1) % 16 for element in old_U}
            == set(WITNESSES[0]["A"]), "A28 cyclic left-set conversion failed")
    require({(-element) % 16 for element in old_U}
            == set(WITNESSES[0]["D"]), "A28 cyclic right-set conversion failed")
    results = [check_witness(witness) for witness in WITNESSES]
    print(json.dumps({
        "status": "PASS",
        "scope": "Four literal finite witnesses and cyclic coordinate conversion",
        "witnesses": results,
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
