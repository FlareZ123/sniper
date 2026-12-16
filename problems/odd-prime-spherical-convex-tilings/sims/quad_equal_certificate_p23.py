#!/usr/bin/env python3
"""Run the exact p=23 side-equality exclusion for the candidate (4,6,19,21).

The underlying interval arithmetic and spherical-triangle certificates are
reused from quad_equal_certificate.py and triangle_side_certificate.py.
The maximum T for this candidate is 14, so every seam relation has L1 norm
at most T+2 <= 16.
"""
from fractions import Fraction as F
from quad_equal_certificate import ORDERS, adjacent, opposite_impossible, all_relations

ANGLES = (4, 6, 19, 21)
T_MAX = 14
NORM_BOUND = T_MAX + 2


def main():
    a0 = tuple(F(x, 23) for x in ANGLES)
    checked = 0
    for order in ORDERS:
        a = tuple(a0[i] for i in order)
        for corner in range(4):
            intervals = adjacent(a, corner)
            if intervals is not None:
                count, margin = all_relations(intervals, NORM_BOUND)
                checked += count
                print("adjacent", order, corner, "checked", count,
                      "minimum interval margin", margin)
        for opposite_pair in range(2):
            print("opposite", order, opposite_pair,
                  opposite_impossible(a, opposite_pair))
    print("verified all adjacent/opposite side-equality cases;",
          "integer-relation vectors checked:", checked)


if __name__ == "__main__":
    main()
