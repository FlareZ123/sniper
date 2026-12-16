#!/usr/bin/env python3
"""Exact checks for the fixed-multiplier six-square obstruction.

The exhaustive check tests all norm-four vectors v and norm-eight vectors z
in Z^5 with v.z=4, and all residue classes a modulo eight. These preserve
the factors of two in the inner-product constraints as well as squared norms.
This supplements, rather than replaces, the proof's reduction to these norms.
"""

import json
from itertools import product
from petrov_min_squares_check117 import add, scale, mul, square, const
from petrov_first_interval_check117 import check_integral_polynomials


def norm(v):
    return sum(x * x for x in v)


def dot(v, w):
    return sum(x * y for x, y in zip(v, w))


def run():
    m, x = {(1, 0, 0): 1}, {(0, 0, 1): 1}
    q = add(square(x), scale(-1, square(m)), const(1))
    f = add(square(q), x, m)
    right = add(
        square(add(scale(2, x), scale(2, m))),
        square(add(scale(-1, q), const(2))),
        mul(add(scale(8, m), const(-1)), square(q)),
    )
    assert right == mul(scale(8, m), f)

    all_small = list(product(range(-2, 3), repeat=5))
    v_options = [v for v in all_small if norm(v) == 4]
    z_options = [z for z in all_small if norm(z) == 8]
    a_options = [a for a in product(range(8), repeat=5) if norm(a) % 8 == 0]
    pair_count = 0
    residue_tests = 0
    for v in v_options:
        relevant_a = [a for a in a_options if dot(a, v) % 8 == 0]
        for z in z_options:
            if dot(v, z) != 4:
                continue
            pair_count += 1
            for a in relevant_a:
                residue_tests += 1
                assert dot(a, z) % 8 != 6, ("Unexpected residue solution", a, v, z)

    check_integral_polynomials(2, 16, [
        (-2, 2, 3), (1, 1, 2), (-3, -1, 0), (1, 0, 1), (1, 0, 0),
    ])
    check_integral_polynomials(3, 24, [
        (0, 2, 6), (-1, 0, 2), (3, 0, 0), (3, 0, 0), (2, 0, 0), (1, 0, 0),
    ])
    return {
        "universal_identity_over_Z_m_X": "PASS",
        "norm_four_vectors_in_Z5": len(v_options),
        "norm_eight_vectors_in_Z5": len(z_options),
        "pairs_with_inner_product_four": pair_count,
        "a_mod8_classes_with_norm_zero_mod8": len(a_options),
        "relevant_residue_tests": residue_tests,
        "five_coordinate_residue_obstruction": "PASS; no residue solution",
        "m2_five_square_identity": "PASS",
        "m3_six_square_identity": "PASS",
        "scope": "Exact finite residue certificate after the analytic norm reduction in the proof.",
    }


if __name__ == "__main__":
    print(json.dumps(run(), indent=2, sort_keys=True))
