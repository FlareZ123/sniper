#!/usr/bin/env python3
"""Exact local checks for the activation-policy sharpness proof.

No graph-wide minimax claim is made. The all-length argument is analytic;
this script checks its finite path, cycle, and K4-correlation ingredients.
"""

from fractions import Fraction
from itertools import combinations, product
import json


EDGES = tuple(combinations(range(4), 2))


def path_free(word, alpha, beta):
    return (
        int(alpha == 1 and word[0] == 0)
        + sum(x == 1 and y == 0 for x, y in zip(word, word[1:]))
        + int(beta == 1 and word[-1] == 1)
    )


def check():
    correlations = {"adjacent": 0, "opposite": 0}
    for edge, other in combinations(EDGES, 2):
        observations = [(int(v in edge), int(v in other)) for v in range(4)]
        both = Fraction(sum(x and y for x, y in observations), 4)
        either = Fraction(sum(x or y for x, y in observations), 4)
        if set(edge) & set(other):
            assert (both, either) == (Fraction(1, 4), Fraction(3, 4))
            correlations["adjacent"] += 1
        else:
            assert (both, either) == (Fraction(0), Fraction(1))
            correlations["opposite"] += 1
        assert sum(x for x, _ in observations) == 2
        assert sum(y for _, y in observations) == 2

    endpoint_laws = {
        "distinct_B_cores": [(0, 0), (0, 1), (1, 0), (1, 1)],
        "same_B_adjacent": [(0, 0), (0, 1), (1, 0), (1, 1)],
        "same_B_opposite": [(0, 1), (0, 1), (1, 0), (1, 0)],
    }
    path_cases = 0
    path_rows = []
    for length in range(1, 11):
        optima = {}
        for alpha, beta in product(range(2), repeat=2):
            optimum = max(
                path_free(word, alpha, beta)
                for word in product(range(2), repeat=length)
            )
            assert optimum == (length + alpha + beta) // 2
            optima[alpha, beta] = optimum
            path_cases += 1
        expectations = {}
        for name, outcomes in endpoint_laws.items():
            expectation = sum(Fraction(optima[x, y], 4) for x, y in outcomes)
            assert expectation >= Fraction(length + 1, 3)
            expectations[name] = str(expectation)
        path_rows.append({"length": length, "expectations": expectations})

    cycle_rows = []
    for length in range(2, 13):
        optimum = max(
            sum(word[i] == 1 and word[(i + 1) % length] == 0
                for i in range(length))
            for word in product(range(2), repeat=length)
        )
        assert optimum == length // 2
        assert optimum >= Fraction(length, 3)
        assert (optimum == Fraction(length, 3)) == (length == 3)
        cycle_rows.append({"length": length, "maximum_free": optimum})

    return {
        "status": "PASS",
        "scope": "finite local ingredients of the analytic activation-policy theorem",
        "K4_edge_pair_correlations": correlations,
        "path_availability_cases": path_cases,
        "paths": path_rows,
        "cycles": cycle_rows,
        "not_claimed": "unrestricted indicated-domination game upper bound",
    }


if __name__ == "__main__":
    print(json.dumps(check(), indent=2, sort_keys=True))
