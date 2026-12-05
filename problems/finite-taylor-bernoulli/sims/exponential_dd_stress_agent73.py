#!/usr/bin/env python3
"""Exact targeted stress checks for confluent grouping and GT coefficient transfer.

Exponential values are independent formal atoms. No analytic or floating-point
evaluation is performed. This file supplements, but does not edit, the proof.
"""
from fractions import Fraction as Q
from math import comb, factorial
from itertools import permutations
import json


def add(a, b, scale=Q(1)):
    out = a.copy()
    for k, v in b.items():
        out[k] = out.get(k, Q(0)) + scale * v
        if not out[k]:
            del out[k]
    return out


def dd(nodes, jets):
    nodes = tuple(sorted(nodes))
    if nodes[0] == nodes[-1]:
        return jets(nodes[0], len(nodes) - 1)
    a = dd(nodes[1:], jets)
    b = dd(nodes[:-1], jets)
    out = add(a, b, Q(-1))
    return {k: v / (nodes[-1] - nodes[0]) for k, v in out.items()}


def exp_jets(x, j):
    # Divided-difference all-equal convention is derivative/j!.
    return {x: Q(1, factorial(j))}


def quotient_jets(outside):
    def jets(x, degree):
        # Coefficients of exp(z)/prod(x+z-b), multiplied by the atom Exp(x).
        coeff = [Q(1, factorial(k)) for k in range(degree + 1)]
        for b in outside:
            inv = [(-1)**k / (x - b)**(k + 1) for k in range(degree + 1)]
            coeff = [sum((coeff[j] * inv[k - j] for j in range(k + 1)), Q(0))
                     for k in range(degree + 1)]
        return {x: coeff[degree]}
    return jets


def group_check(groups):
    nodes = [x for group in groups for x in group]
    lhs = dd(nodes, exp_jets)
    rhs = {}
    for i, group in enumerate(groups):
        outside = [x for j, g in enumerate(groups) if j != i for x in g]
        rhs = add(rhs, dd(group, quotient_jets(outside)))
    assert lhs == rhs
    return {"multiplicities": [len(g) for g in groups],
            "distinct_exponential_atoms": len(lhs), "status": "PASS"}


def det3(columns):
    return sum(((-1)**sum(p[i] > p[j] for i in range(3) for j in range(i + 1, 3))
                * columns[p[0]][0] * columns[p[1]][1] * columns[p[2]][2]
                for p in permutations(range(3))), Q(0))


def gt3_check(y):
    vertices = {"A": (0, 1, 0), "B": (0, 1, 1), "C": (0, 2, 0),
                "D": (0, 2, 2), "E": (1, 1, 1), "F": (1, 2, 1),
                "G": (1, 2, 2)}
    # Cone from A over a=1, b=2 and c=b boundary triangulations.
    tetrahedra = ["AEFG", "ACDG", "ACGF", "ABDG", "ABGE"]
    rhs = {}
    total_volume = Q(0)
    for tetra in tetrahedra:
        pts = [vertices[v] for v in tetra]
        cols = [tuple(Q(pts[j][k] - pts[0][k]) for k in range(3))
                for j in range(1, 4)]
        six_volume = abs(det3(cols))
        assert six_volume > 0
        total_volume += six_volume / 6
        values = [Q(3 * y[2] + (y[1] - y[2]) * (a + b)
                    + (y[0] - y[1]) * c) for a, b, c in pts]
        rhs = add(rhs, dd(values, exp_jets), six_volume)
    lhs = {}
    vandy = Q((y[1] - y[0]) * (y[2] - y[0]) * (y[2] - y[1]))
    for p in permutations(range(3)):
        parity = (-1)**sum(p[i] > p[j] for i in range(3) for j in range(i + 1, 3))
        rate = Q(y[p[1]] + 2 * y[p[2]])
        lhs = add(lhs, {rate: Q(parity) / vandy})
    assert rhs == lhs
    assert total_volume == 1
    return {"y": list(y), "positive_tetrahedra": len(tetrahedra),
            "volume": str(total_volume), "surviving_exponential_atoms": len(lhs),
            "identity_coefficients": {str(k): str(v) for k, v in sorted(lhs.items())},
            "status": "PASS"}


if __name__ == "__main__":
    tiny, huge = Q(1, 10**30), Q(10**30)
    print(json.dumps({
        "confluent_group_checks": [
            group_check([[Q(0), Q(0)], [Q(2), Q(2)]]),
            group_check([[Q(0), Q(0), tiny, tiny], [huge, huge]]),
            group_check([[Q(-3), Q(-3), Q(-3)], [tiny, tiny], [huge, huge, huge]])
        ],
        "exact_gt_coefficient_checks": [gt3_check((0, 1, 3)), gt3_check((0, 1, 2))]
    }, indent=2))
