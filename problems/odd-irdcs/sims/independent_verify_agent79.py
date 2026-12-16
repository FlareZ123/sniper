"""Independent positive-certificate check of Agent50's odd length-200 IRDCS.

No author code or search output is used.  The 44 (modulus, least positive
representative) rows are transcribed from the frozen manuscript blob
97bd4ce38546fb4a62cac3268819e2e4637e44a5.  All arithmetic is exact.
"""
from collections import Counter
from fractions import Fraction
from hashlib import sha256
from itertools import combinations
from math import gcd
import json

N = 200
ROWS = (
    (3,1), (9,8), (27,20), (81,11), (45,14), (63,32), (107,3),
    (111,2), (89,30), (97,86), (109,83), (21,21), (95,90),
    (39,18), (93,24), (113,87), (105,93), (51,48), (101,75),
    (99,81), (33,12), (69,33), (57,51), (91,23), (115,5),
    (83,39), (123,41), (87,72), (79,77), (85,38), (127,68),
    (73,56), (129,9), (137,54), (131,36), (103,50), (117,15),
    (125,6), (77,60), (75,66), (121,65), (133,29), (119,27),
    (71,69),
)


def verify():
    moduli = [m for m, r in ROWS]
    assert len(ROWS) == len(set(moduli)) == 44
    assert all(m > 1 and m % 2 == 1 and 1 <= r <= m for m, r in ROWS)
    assert min(moduli) == 3

    # Route 1: the definition, tested independently at every integer.
    memberships = [[i for i, (m, r) in enumerate(ROWS)
                    if (x-r) % m == 0] for x in range(1, N+1)]
    assert all(len(indices) == 1 for indices in memberships)
    hits = Counter(indices[0] for indices in memberships)
    cardinalities = [(N-r)//m+1 for m, r in ROWS]
    assert [hits[i] for i in range(len(ROWS))] == cardinalities
    assert min(cardinalities) >= 2 and sum(cardinalities) == N

    # Route 2: all pairs of full integer progressions, by generalized CRT.
    # A compatible pair first intersects at x0 (mod lcm); normalize to the
    # least positive intersection.  It must lie beyond this finite interval.
    compatible = 0
    first_intersections = []
    for (m, r), (d, a) in combinations(ROWS, 2):
        g = gcd(m, d)
        if (a-r) % g:
            continue
        compatible += 1
        modulus = d//g
        t = 0 if modulus == 1 else ((a-r)//g * pow(m//g, -1, modulus)) % modulus
        period = m * modulus
        first = (r + m*t) % period or period
        assert first > N, (m, r, d, a, first)
        first_intersections.append(first)
    assert sum(cardinalities) == N  # disjoint subsets of [1,N] exhaust it.

    heft = sum((Fraction(1, m) for m in moduli), Fraction())
    assert heft > 1
    cover = [ROWS[indices[0]][0] for indices in memberships]
    canonical = "\n".join(f"{m} {r}" for m, r in ROWS)+"\n"
    return {
        "status": "PASS",
        "reviewed_author_blob": "97bd4ce38546fb4a62cac3268819e2e4637e44a5",
        "rows_sha256": sha256(canonical.encode()).hexdigest(),
        "length": N,
        "classes": len(ROWS),
        "all_moduli_distinct_and_odd": True,
        "minimum_modulus": min(moduli),
        "minimum_class_size": min(cardinalities),
        "sum_class_sizes": sum(cardinalities),
        "class_size_distribution": dict(sorted(Counter(cardinalities).items())),
        "pointwise_coverage_multiplicity": sorted({len(v) for v in memberships}),
        "pairs_checked": len(ROWS)*(len(ROWS)-1)//2,
        "crt_compatible_pairs": compatible,
        "smallest_positive_pairwise_intersection": min(first_intersections),
        "heft_exact": str(heft),
        "heft_decimal_diagnostic": float(heft),
        "moduli_at_positions_100_and_101": cover[99:101],
        "cardinalities_in_manuscript_order": cardinalities,
    }


if __name__ == "__main__":
    print(json.dumps(verify(), indent=2, sort_keys=True))
