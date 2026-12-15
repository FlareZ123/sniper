#!/usr/bin/env python3
"""Reproduce the W5 exposed-face integer optimization (exploratory evidence).

The model encodes only the published necessary inequalities:
  triangle: sum(pair excesses) + 2 * triangle excess >= 2;
  tetrahedron: 2 * pair excess + 3 * triangle excess
               + 4 * tetrahedron excess >= 21;
  tetrahedron: tetrahedron excess >= sum(pair excesses).

Its optimum is a candidate strengthening of the published e_6 bound. This
is a reproducible integer-program experiment, NOT a proof certificate: the
MILP solver's optimality claim still needs an independent analytic or Lean
proof before the candidate can be promoted to an established theorem.
"""
from itertools import combinations
import math

import numpy as np
from scipy.optimize import Bounds, LinearConstraint, milp

LABELS = tuple(range(6))
POSITIVE = {0, 1, 2}
NEGATIVE = {3, 4, 5}
PAIRS = tuple(combinations(LABELS, 2))
TRIANGLES = tuple(
    t for t in combinations(LABELS, 3)
    if not (set(t) <= POSITIVE or set(t) <= NEGATIVE)
)
TETRAHEDRA = tuple(
    d for d in combinations(LABELS, 4)
    if len(set(d) & POSITIVE) == 2 and len(set(d) & NEGATIVE) == 2
)
assert (len(PAIRS), len(TRIANGLES), len(TETRAHEDRA)) == (15, 18, 9)

INDEX = {
    **{("p", p): i for i, p in enumerate(PAIRS)},
    **{("t", t): len(PAIRS) + i for i, t in enumerate(TRIANGLES)},
    **{("q", d): len(PAIRS) + len(TRIANGLES) + i
       for i, d in enumerate(TETRAHEDRA)},
}
N = len(INDEX)
OBJECTIVE = np.array(
    [3] * len(PAIRS) + [2] * len(TRIANGLES) + [1] * len(TETRAHEDRA),
    dtype=float,
)


def row():
    return np.zeros(N, dtype=float)


CONSTRAINTS = []
LOWER = []
UPPER = []

# The 18 mixed triangles: x_ab + x_ac + x_bc + 2 y_abc >= 2.
for t in TRIANGLES:
    r = row()
    for p in combinations(t, 2):
        r[INDEX[("p", p)]] = 1
    r[INDEX[("t", t)]] = 2
    CONSTRAINTS.append(r)
    LOWER.append(2)
    UPPER.append(np.inf)

# The 9 exposed tetrahedra: local L >= 21 and z_D >= x_D.
for d in TETRAHEDRA:
    r = row()
    for p in combinations(d, 2):
        r[INDEX[("p", p)]] = 2
    for t in combinations(d, 3):
        if t in TRIANGLES:
            r[INDEX[("t", t)]] = 3
    r[INDEX[("q", d)]] = 4
    CONSTRAINTS.append(r)
    LOWER.append(21)
    UPPER.append(np.inf)

    g = row()
    for p in combinations(d, 2):
        g[INDEX[("p", p)]] = -1
    g[INDEX[("q", d)]] = 1
    CONSTRAINTS.append(g)
    LOWER.append(0)
    UPPER.append(np.inf)

A = np.vstack(CONSTRAINTS)
LB = np.array(LOWER, dtype=float)
UB = np.array(UPPER, dtype=float)
BASE = LinearConstraint(A, LB, UB)
BOUNDS = Bounds(np.zeros(N), np.full(N, np.inf))
INTEGER = np.ones(N, dtype=int)


def check_integer_solution(values):
    rounded = np.rint(values).astype(int)
    assert np.max(np.abs(values - rounded)) < 1e-7
    assert np.all(rounded >= 0)
    assert np.all(A @ rounded >= LB - 1e-8)
    assert int(OBJECTIVE @ rounded) == 60
    return rounded


def solve(extra=None):
    constraints = [BASE] + ([] if extra is None else [extra])
    return milp(
        OBJECTIVE,
        integrality=INTEGER,
        bounds=BOUNDS,
        constraints=constraints,
        options={"mip_rel_gap": 0.0, "time_limit": 60},
    )


PAIR_INDEX = {p: i for i, p in enumerate(PAIRS)}
TRIANGLE_INDEX = {t: i for i, t in enumerate(TRIANGLES)}
TRIANGLE_PAIRS = [
    [PAIR_INDEX[p] for p in combinations(t, 2)] for t in TRIANGLES
]
TETRA_PAIRS = [
    [PAIR_INDEX[p] for p in combinations(d, 2)] for d in TETRAHEDRA
]
TETRA_TRIANGLES = [
    [TRIANGLE_INDEX[t] for t in combinations(d, 3)] for d in TETRAHEDRA
]
SAME_PAIR_INDICES = [
    i for i, p in enumerate(PAIRS)
    if set(p) <= POSITIVE or set(p) <= NEGATIVE
]
MIXED_PAIR_INDICES = [
    i for i, p in enumerate(PAIRS)
    if not (set(p) <= POSITIVE or set(p) <= NEGATIVE)
]


def weak_compositions(total, parts):
    if parts == 1:
        yield (total,)
        return
    for first in range(total + 1):
        for rest in weak_compositions(total - first, parts - 1):
            yield (first,) + rest


def finite_pair_cost(x):
    triangle_sums = [
        sum(x[i] for i in edge_indices) for edge_indices in TRIANGLE_PAIRS
    ]
    deficient = [value <= 1 for value in triangle_sums]
    bad_count = sum(deficient)
    pair_same = sum(x[i] for i in SAME_PAIR_INDICES)
    pair_mixed = sum(x[i] for i in MIXED_PAIR_INDICES)
    local_cost = 0
    for edge_indices, triangle_indices in zip(TETRA_PAIRS, TETRA_TRIANGLES):
        x_d = sum(x[i] for i in edge_indices)
        b_d = sum(deficient[i] for i in triangle_indices)
        local_cost += max(0, 7 - 2 * x_d - b_d)
    return 6 * pair_same + 7 * pair_mixed + 2 * bad_count + local_cost


def check_finite_pair_certificate():
    count = 0
    minimum = math.inf
    for total in range(8):
        for x in weak_compositions(total, len(PAIRS)):
            count += 1
            minimum = min(minimum, finite_pair_cost(x))
    assert count == 170544, count
    assert minimum == 60, minimum
    print("PASS: exhaustive pair-excess certificate: 170544 vectors, minimum 60")

def main():
    check_finite_pair_certificate()
    result = solve()
    assert result.status == 0, (result.status, result.message)
    assert result.mip_gap == 0.0, result.mip_gap
    witness = check_integer_solution(result.x)
    assert round(result.fun) == 60

    # Ask the solver independently for a feasible point of objective <= 59.
    no_better = solve(LinearConstraint(OBJECTIVE, -np.inf, 59))
    assert no_better.status == 2, (no_better.status, no_better.message)

    print("PASS: 42 integer variables; 36 exact-coefficient face constraints")
    print("PASS: feasible objective-60 certificate independently checked")
    print("PASS: MILP solver reports no feasible objective <= 59")
    print("RESEARCH STATUS: candidate e6 excess >= 60; optimality is not formalized")
    print("witness variables:", witness.tolist())


if __name__ == "__main__":
    main()
