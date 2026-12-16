#!/usr/bin/env python3
"""Independent exact arithmetic audit of A75's eight-target packing lemma.

This checks the two extremal incidence cases in the written proof. It does
not enumerate graph instances or verify the upstream graph-to-profile lemmas.
"""
from math import comb

TARGETS = 8
PAIR_TYPES = comb(TARGETS, 2)


def repeated_pair_lower_bound(pair_incidences: int) -> int:
    """For q pair types and total multiplicity s, sum C(m_i,2) >= s-q."""
    return pair_incidences - PAIR_TYPES


def intersection_square_upper_bound(excess: int) -> int:
    """If row intersections k are in {1,2,3}, C(k,2)<=3(k-1)/2."""
    assert excess >= 0
    return (3 * excess) // 2


def main() -> None:
    # Verify the only possible row-intersection sizes used by the bound.
    for intersection in (1, 2, 3):
        assert 2 * comb(intersection, 2) <= 3 * (intersection - 1)

    # Nineteen triple rows: total incidence 57 and minimum degree seven
    # force the target degrees to be (8,7,7,7,7,7,7,7).
    rows = 19
    triple_incidences = 3 * rows
    degrees = [7] * TARGETS
    degrees[-1] += triple_incidences - sum(degrees)
    assert triple_incidences == 57
    assert sorted(degrees) == [7] * 7 + [8]
    intersection_sum = sum(comb(d, 2) for d in degrees)
    excess = intersection_sum - comb(rows, 2)
    lower = repeated_pair_lower_bound(triple_incidences)
    upper = intersection_square_upper_bound(excess)
    assert (intersection_sum, excess, lower, upper) == (175, 4, 29, 6)
    assert lower > upper

    # Eighteen triple rows plus one pair row: all target degrees are seven.
    # The triple rows therefore have degrees (6,6,7,7,7,7,7,7).
    rows = 18
    triple_incidences = 3 * rows
    total_incidences = triple_incidences + 2
    triple_degrees = [7] * TARGETS
    triple_degrees[0] -= 1
    triple_degrees[1] -= 1
    assert total_incidences == 56
    assert sorted(triple_degrees) == [6, 6] + [7] * 6
    intersection_sum = sum(comb(d, 2) for d in triple_degrees)
    excess = intersection_sum - comb(rows, 2)
    lower = repeated_pair_lower_bound(triple_incidences)
    upper = intersection_square_upper_bound(excess)
    assert (intersection_sum, excess, lower, upper) == (156, 3, 26, 4)
    assert lower > upper

    print("PASS A75 eight-target incidence contradictions")
    print("19 triples: intersection sum 175, excess 4, repeated-pair >=29 > 6")
    print("18 triples + pair: intersection sum 156, excess 3, repeated-pair >=26 > 4")


if __name__ == "__main__":
    main()
