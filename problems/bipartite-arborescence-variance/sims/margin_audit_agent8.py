"""Independent exact checks for the balanced-table margin and cancellation lemmas.

No asymptotic conclusion is inferred from this finite diagnostic.  It checks
the identities on which the separate analytic proof reconstruction rests.
Run with Python 3; only the standard library is needed.
"""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import comb
import json


def binary_rows(m):
    result = []
    for selected in combinations(range(m), m // 2):
        row = [0] * m
        for j in selected:
            row[j] = 1
        result.append(tuple(row))
    return result


def margin_checks(n, m):
    rows = binary_rows(m)
    counts = Counter()
    differing = defaultdict(Counter)
    for chosen in product(rows, repeat=n):
        margin = tuple(sum(row[j] for row in chosen) for j in range(m))
        q = sum(row[0] != row[1] for row in chosen)
        counts[margin] += 1
        differing[margin][q] += 1
    transfer_cases = 0
    dominance_cases = 0
    for c, count in counts.items():
        a, b = c[:2]
        if a >= b and a < n and b > 0:
            d = a - b
            more = (a + 1, b - 1) + c[2:]
            exact = sum(Fraction(v * (q - d), q + d + 2)
                        for q, v in differing[c].items())
            assert exact == counts[more], (n, m, c, exact, counts[more])
            transfer_cases += 1

        # With one subset fixed, intersection distribution is hypergeometric.
        q0 = Counter()
        for t in range(max(0, a + b - n), min(a, b) + 1):
            q0[a + b - 2 * t] += comb(a, t) * comb(n - a, b - t)
        denominator = comb(n, b)
        for threshold in range(n + 1):
            left = sum(v for q, v in differing[c].items() if q <= threshold)
            right = sum(v for q, v in q0.items() if q <= threshold)
            assert left * denominator <= right * count, (n, m, c, threshold)
            dominance_cases += 1

    central = (n // 2,) * m
    assert counts[central] == max(counts.values())
    return dict(n=n, m=m, tables=len(rows) ** n,
                distinct_margin_vectors=len(counts),
                exact_transfer_cases=transfer_cases,
                stochastic_domination_inequalities=dominance_cases,
                balanced_table_count=counts[central])


def cancellation_checks(m):
    rows = [tuple(2 * x - 1 for x in row) for row in binary_rows(m)]
    k = len(rows)
    dot = [[sum(x * y for x, y in zip(a, b)) for b in rows] for a in rows]
    totals = [0, 0, 0]
    triangle_given_first = [0] * k
    for a, b, c, d in product(range(k), repeat=4):
        t = (dot[a][b] + dot[a][c] + dot[a][d] +
             dot[b][c] + dot[b][d] + dot[c][d])
        # Scaled centered squared overlaps; no floating-point arithmetic.
        z12 = (m - 1) * dot[a][b] ** 2 - m ** 2
        z34 = (m - 1) * dot[c][d] ** 2 - m ** 2
        totals[0] += z12 * z34
        totals[1] += z12 * z34 * t
        totals[2] += z12 * z34 * t ** 2
    assert totals == [0, 0, 0], (m, totals)
    for a, b, c in product(range(k), repeat=3):
        triangle_given_first[a] += dot[a][b] * dot[b][c] * dot[c][a]
    assert len(set(triangle_given_first)) == 1
    expected = Fraction(m ** 3, (m - 1) ** 2)
    assert Fraction(triangle_given_first[0], k ** 2) == expected
    return dict(m=m, four_row_patterns=k ** 4,
                centered_product_moments_against_1_T_T2=totals,
                triangle_conditional_mean=str(expected))


def main():
    result = {
        "margin_checks": [margin_checks(n, m)
                          for n, m in [(2, 4), (4, 4), (6, 4), (4, 6)]],
        "cancellation_checks": [cancellation_checks(m) for m in [4, 6]],
        "status": "PASS",
    }
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
