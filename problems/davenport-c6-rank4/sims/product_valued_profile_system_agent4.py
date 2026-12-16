#!/usr/bin/env python3
"""Exact product-valued incidence systems for Agent 4's two fractional profiles.

The two marked-profile families have a five-position exceptional fibre F.
Writing A0=e_2(F), A1=e_3(F), the actual-position factor switches between
A0 and A1 when a zero-gap character flips F.  This script verifies the exact
weighted incidence matrices and their one-dimensional kernels.
"""
from fractions import Fraction
from itertools import product

CASES = [
    {
        "name": "C={5,8}, S=4, F=12",
        "C": (5, 8), "S": 4, "F": 12,
        "P": [(4, 6, 7, 10, 13), (4, 6, 10, 11, 13),
              (4, 6, 10, 12, 13), (4, 9, 10, 11, 13)],
        "zeros": {
            5: (1, 2, 3), 6: (1, 2, 3),
            7: (0, 2, 3), 13: (0, 1, 2),
        },
        "vector": lambda x, y: (y*y, y*y, -2*x*y, 2*x*x-y*y),
        "rank": 3,
    },
    {
        "name": "C={5,12}, S=4, F=8",
        "C": (5, 12), "S": 4, "F": 8,
        "P": [(4, 6, 7, 8, 9), (4, 6, 7, 9, 11),
              (4, 6, 7, 9, 13), (4, 6, 8, 9, 11),
              (4, 6, 9, 10, 11), (4, 8, 9, 10, 11)],
        "zeros": {
            5: (1, 3, 4), 10: (0, 2),
            12: (0, 1, 3, 4, 5), 13: (0, 2, 3, 4, 5),
            15: (0, 1, 2, 3, 5),
        },
        "vector": lambda x, y: (-y*y, x*y, x*y, -2*x*x, x*y, 2*x*x-y*y),
        "rank": 5,
    },
]


def hit(w, g):
    return (w & g).bit_count() % 2 == 1


def gap(case, P, w):
    return sum(1 - 2 * (-1 if g in case["C"] else 1 if g in P else 0)
               for g in range(4, 16) if hit(w, g))


def zero_rows(case):
    return {
        w: tuple(i for i, P in enumerate(case["P"]) if gap(case, P, w) == 0)
        for w in range(1, 16)
        if (any(gap(case, P, w) == 0 for P in case["P"])
            and (any(hit(w, g) for g in case["C"])
                 or (hit(w, case["S"]) and hit(w, case["F"]))))
    }


def product_matrix(case, A0, A1):
    rows = []
    for w, indices in sorted(case["zeros"].items()):
        row = []
        for P in case["P"]:
            if gap(case, P, w) != 0:
                row.append(Fraction(0))
            else:
                # The selected F-count is m_F+1 precisely when P-membership
                # and the character flip of F disagree.
                row.append(A1 if ((case["F"] in P) != hit(w, case["F"])) else A0)
        rows.append(row)
    return rows


def rank(matrix):
    a = [[Fraction(x) for x in row] for row in matrix]
    if not a:
        return 0
    r, cols = 0, len(a[0])
    for c in range(cols):
        pivot = next((i for i in range(r, len(a)) if a[i][c]), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        q = a[r][c]
        a[r] = [x / q for x in a[r]]
        for i in range(len(a)):
            if i != r and a[i][c]:
                q = a[i][c]
                a[i] = [x - q*y for x, y in zip(a[i], a[r])]
        r += 1
        if r == len(a):
            break
    return r


def mat_vec(matrix, vector):
    return [sum((x*y for x, y in zip(row, vector)), Fraction(0))
            for row in matrix]


def elementary(values, k, p):
    out = 0
    for indices in __import__("itertools").combinations(range(len(values)), k):
        term = 1
        for i in indices:
            term = term * values[i] % p
        out = (out + term) % p
    return out


def finite_field_examples():
    p = 5
    examples = [
        ((4, 3, 1, 1, 1), "case A"),
        ((4, 4, 3, 2, 2), "case B"),
    ]
    for values, label in examples:
        assert all(values)
        assert sum(values) % p == 0
        A0, A1 = elementary(values, 2, p), elementary(values, 3, p)
        if label == "case A":
            obstruction = (A1*A1 - 2*A0*A1 + 2*A0*A0) % p
        else:
            obstruction = (3*A0 - 2*A1) % p
        assert A0 and A1 and obstruction == 0
        print(f"  F5 {label} obstruction witness {values}: e2={A0}, e3={A1}")


def main():
    for case in CASES:
        observed = zero_rows(case)
        assert observed == case["zeros"], (case["name"], observed)
        # A0,A1 are arbitrary nonzero scalars for the generic rank/kernel check.
        for A0, A1 in ((Fraction(2), Fraction(3)),
                       (Fraction(3), Fraction(5)),
                       (Fraction(-1), Fraction(4))):
            M = product_matrix(case, A0, A1)
            v = case["vector"](A0, A1)
            assert rank(M) == case["rank"]
            assert mat_vec(M, v) == [0] * len(M)
            assert any(v)
            total = sum(v, Fraction(0))
            if case["name"].startswith("C={5,8}"):
                expected = A1*A1 - 2*A0*A1 + 2*A0*A0
            else:
                expected = A1*(3*A0 - 2*A1)
            assert total == expected, (case["name"], total, expected)
        print(f"{case['name']}: {len(case['zeros'])} weighted rows, "
              f"rank {case['rank']}, kernel dimension 1")
    finite_field_examples()
    print("PASS: exact product-valued incidence matrices and F5 obstruction witnesses")


if __name__ == "__main__":
    main()
