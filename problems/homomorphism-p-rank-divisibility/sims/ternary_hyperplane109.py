"""Exact F_3 census of codimension-one quadratic shear spaces in dimension 3.

No external dependencies.  Cubic tensors are dual to ordinary cubic monomials,
so the desired dimension is dim P_3/(q P_1 + <x_i^3 + Q x_i>).
"""

from collections import Counter
from itertools import product
import json

QMON = [(2, 0, 0), (1, 1, 0), (1, 0, 1),
        (0, 2, 0), (0, 1, 1), (0, 0, 2)]
CMON = [(3, 0, 0), (2, 1, 0), (2, 0, 1),
        (1, 2, 0), (1, 1, 1), (1, 0, 2),
        (0, 3, 0), (0, 2, 1), (0, 1, 2), (0, 0, 3)]


def rank(rows):
    a = [[x % 3 for x in row] for row in rows]
    p = 0
    for j in range(len(a[0]) if a else 0):
        k = next((k for k in range(p, len(a)) if a[k][j]), None)
        if k is None:
            continue
        a[p], a[k] = a[k], a[p]
        inv = pow(a[p][j], -1, 3)
        a[p] = [(x * inv) % 3 for x in a[p]]
        for k in range(len(a)):
            if k != p:
                c = a[k][j]
                a[k] = [(x - c * y) % 3 for x, y in zip(a[k], a[p])]
        p += 1
    return p


def times_var(q, i):
    row = [0] * len(CMON)
    for coef, mon in zip(q, QMON):
        e = list(mon)
        e[i] += 1
        row[CMON.index(tuple(e))] = coef
    return row


def quotient_reps(q):
    pivot = next(i for i, x in enumerate(q) if x)
    free = [i for i in range(len(q)) if i != pivot]
    for cs in product(range(3), repeat=len(free)):
        Q = [0] * len(q)
        for i, c in zip(free, cs):
            Q[i] = c
        yield Q


def defect(q, Q):
    ideal = [times_var(q, i) for i in range(3)]
    assert rank(ideal) == 3
    constraints = [times_var(Q, i) for i in range(3)]
    for i, row in enumerate(constraints):
        cube = tuple(3 if j == i else 0 for j in range(3))
        k = CMON.index(cube)
        row[k] = (row[k] + 1) % 3
    return 10 - rank(ideal + constraints)


def main():
    classes = {
        "double_line_x2": (1, 0, 0, 0, 0, 0),
        "split_xy": (0, 1, 0, 0, 0, 0),
        "anisotropic_x2_plus_y2": (1, 0, 0, 1, 0, 0),
        "rank3_x2_plus_y2_plus_z2": (1, 0, 0, 1, 0, 1),
    }
    expected = {
        "double_line_x2": {4: 222, 5: 21},
        "split_xy": {4: 217, 5: 25, 6: 1},
        "anisotropic_x2_plus_y2": {4: 230, 5: 13},
        "rank3_x2_plus_y2_plus_z2": {4: 230, 5: 13},
    }
    report = {}
    for name, q in classes.items():
        hist = Counter()
        maximizers = []
        for Q in quotient_reps(q):
            d = defect(q, Q)
            hist[d] += 1
            if d == 6:
                maximizers.append(Q)
        assert dict(hist) == expected[name], (name, hist)
        report[name] = {"histogram": dict(sorted(hist.items())),
                        "delta_six_representatives": maximizers,
                        "Q_monomials": QMON}
    assert defect(classes["split_xy"], [2, 0, 0, 2, 0, 0]) == 6
    report["scope"] = "All 243 power classes for each of four projective GL3(F3) quadratic types; no group enumeration."
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
