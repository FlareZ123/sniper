"""Exact positive certificate: an odd IRDCS on [1,200] with heft below one.

Agent79, 4 December 2026. Standard-library Python only; no solver, network,
floating-point comparison, search exhaustiveness, or imported data is required.
Each pair is (modulus, least positive representative). Its class is the FULL
intersection of that congruence class with [1,N], not a chosen subprogression.
"""
from fractions import Fraction
from math import gcd
import json

N = 200
ROWS = [
    (17, 7), (19, 13), (23, 19), (25, 12), (27, 23), (29, 14),
    (31, 28), (33, 3), (35, 33), (37, 8), (39, 15), (41, 38),
    (43, 20), (45, 10), (47, 29), (49, 35), (51, 22), (53, 44),
    (55, 30), (57, 39), (59, 46), (61, 52), (63, 53), (65, 21),
    (67, 47), (69, 25), (71, 27), (73, 26), (75, 16), (77, 48),
    (79, 31), (81, 74), (83, 56), (85, 57), (87, 60), (89, 18),
    (91, 4), (93, 61), (95, 34), (97, 81), (99, 49), (101, 40),
    (103, 64), (105, 71), (107, 11), (109, 6), (111, 80), (113, 9),
    (115, 2), (117, 83), (119, 78), (123, 5), (127, 17), (131, 67),
    (133, 66), (135, 1),
]


def verify():
    assert len(ROWS) == 56
    mods = [m for m, r in ROWS]
    assert len(set(mods)) == len(mods)
    assert set(mods) == set(range(17, 136, 2)) - {21, 121, 125, 129}
    assert all(m > 1 and m % 2 == 1 for m in mods)
    assert all(1 <= r <= m and r + m <= N for m, r in ROWS)

    # First route: evaluate each defining congruence independently at every point.
    coverage = [sum((x-r) % m == 0 for m, r in ROWS)
                for x in range(1, N+1)]
    assert coverage == [1] * N

    # Second route: cardinalities plus exact generalized CRT disjointness.
    sizes = [(N-r)//m+1 for m, r in ROWS]
    assert min(sizes) == 2 and sum(sizes) == N
    incompatible = 0
    first_meetings = []
    for i, (m, r) in enumerate(ROWS):
        for k, s in ROWS[i+1:]:
            g = gcd(m, k)
            if (s-r) % g:
                incompatible += 1
                continue
            period = m * (k//g)
            t = ((s-r)//g * pow(m//g, -1, k//g)) % (k//g)
            first = (r+m*t) % period
            if first == 0:
                first = period
            assert first > N
            first_meetings.append(first)
    assert incompatible == 209
    assert len(first_meetings) == 1331
    assert incompatible + len(first_meetings) == 56*55//2
    assert min(first_meetings) == 202

    # A small-integer upper certificate suffices; exact rational sum corroborates it.
    denominator = 100000
    ceilings = [(denominator+m-1)//m for m in mods]
    assert all(m*b >= denominator for m, b in zip(mods, ceilings))
    assert sum(ceilings) == 99834 < denominator
    heft = sum((Fraction(1, m) for m in mods), Fraction())
    assert heft == Fraction(
        10782972696676838101927148441837033607917943764050372,
        10803742884885504674542311918118027341110377483537725)
    assert heft <= Fraction(sum(ceilings), denominator) < 1

    return {
        "status": "PASS",
        "length": N,
        "classes": len(ROWS),
        "minimum_modulus": min(mods),
        "all_moduli_odd_and_distinct": True,
        "class_sizes": sizes,
        "minimum_class_size": min(sizes),
        "sum_class_sizes": sum(sizes),
        "pointwise_coverage_minimum": min(coverage),
        "pointwise_coverage_maximum": max(coverage),
        "crt_pairs": incompatible + len(first_meetings),
        "crt_incompatible_pairs": incompatible,
        "crt_compatible_pairs": len(first_meetings),
        "minimum_positive_crt_meeting": min(first_meetings),
        "ceiling_denominator": denominator,
        "ceiling_numerators": ceilings,
        "ceiling_numerator_sum": sum(ceilings),
        "heft_upper_bound": str(Fraction(sum(ceilings), denominator)),
        "heft_exact": str(heft),
        "shortfall_exact": str(1-heft),
        "heft_strictly_below_one": heft < 1,
    }


if __name__ == "__main__":
    print(json.dumps(verify(), indent=2, sort_keys=True))
