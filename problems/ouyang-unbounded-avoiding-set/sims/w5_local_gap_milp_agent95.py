"""W5 local 22/23 exclusion experiment.

Adds A28's local observation that
L_D = 2*x(D) + 3*y(D) + 4*z_D
cannot equal 22 or 23, on top of H/L/G. This is an exploratory MILP;
its output is not itself a proof certificate.
"""
from itertools import combinations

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
INDEX = {
    **{("p", p): i for i, p in enumerate(PAIRS)},
    **{("t", t): 15 + i for i, t in enumerate(TRIANGLES)},
    **{("z", d): 33 + i for i, d in enumerate(TETRAHEDRA)},
}
N = 51
OBJECTIVE = np.array([3] * 15 + [2] * 18 + [1] * 9 + [0] * 9, dtype=float)
ROWS, LOWER, UPPER = [], [], []


def add(row, lower, upper=np.inf):
    ROWS.append(row)
    LOWER.append(lower)
    UPPER.append(upper)


for triangle in TRIANGLES:
    row = np.zeros(N)
    for pair in combinations(triangle, 2):
        row[INDEX["p", pair]] = 1
    row[INDEX["t", triangle]] = 2
    add(row, 2)

for k, tetra in enumerate(TETRAHEDRA):
    row = np.zeros(N)
    for pair in combinations(tetra, 2):
        row[INDEX["p", pair]] = 2
    for triangle in combinations(tetra, 3):
        row[INDEX["t", triangle]] = 3
    row[INDEX["z", tetra]] = 4
    add(row, 21)

    geq = np.zeros(N)
    for pair in combinations(tetra, 2):
        geq[INDEX["p", pair]] = -1
    geq[INDEX["z", tetra]] = 1
    add(geq, 0)

    # Binary gap flag g: g=0 forces L_D=21; g=1 forces L_D>=24.
    # M=1000 safely exceeds any L_D in a candidate with objective <=100.
    upper_gap = row.copy()
    upper_gap[42 + k] = -1000
    add(upper_gap, -np.inf, 21)
    lower_gap = row.copy()
    lower_gap[42 + k] = -3
    add(lower_gap, 21, np.inf)

lower_bounds = np.zeros(N)
upper_bounds = np.full(N, np.inf)
upper_bounds[42:] = 1
integrality = np.ones(N)

result = milp(
    OBJECTIVE,
    integrality=integrality,
    bounds=Bounds(lower_bounds, upper_bounds),
    constraints=LinearConstraint(np.asarray(ROWS), np.asarray(LOWER), np.asarray(UPPER)),
    options={"mip_rel_gap": 0.0, "time_limit": 120},
)

print("local-gap status:", result.status, result.message)
print("local-gap objective:", result.fun)
print("local-gap MIP gap:", result.mip_gap)
if result.status != 0:
    raise SystemExit(f"local-gap MILP did not prove optimality: status={result.status}")
assert result.fun >= 61, result.fun
assert result.mip_gap is not None and result.mip_gap <= 1e-9, result.mip_gap
if result.x is not None:
    print("local-gap pair excesses:", [int(round(v)) for v in result.x[:15]])
    print("local-gap triangle excesses:", [int(round(v)) for v in result.x[15:33]])
    print("local-gap tetra excesses:", [int(round(v)) for v in result.x[33:42]])
    print("local-gap flags:", [int(round(v)) for v in result.x[42:]])
