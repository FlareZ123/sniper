"""Search an exact 1-Lipschitz circuit cochain for a C(19,4) depth-five candidate.

The LP is discovery only. The reported lower bound is certified by exact
integer multiplication against every six-circuit row after rounding.
"""
from itertools import combinations
from pathlib import Path
from runpy import run_path
import json

import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix, vstack

N = 19
K = 105
D = 1_000_000
source = Path(__file__).with_name("verify_c19_fanbalanced_agent50.py")
data = run_path(str(source))
T = set(data["left"])
U = set(data["right"])

# The depth-five disjoint neighbor of U found by exact flip-graph BFS.
remove = {
    (2, 10, 15), (3, 8, 14), (3, 9, 16),
    (4, 6, 17), (7, 9, 11),
}
add = {
    (1, 9, 14), (2, 8, 15), (3, 5, 16),
    (4, 9, 15), (6, 8, 10),
}
S = (U - remove) | add
assert len(T) == len(U) == len(S) == K
assert not (T & S)

# Reproduce a five-flip path from U to S, staying in the fan-bound-176
# subgraph and remaining disjoint from T at every intermediate state.
path = [
    ((1, 9, 14), (2, 10, 15)),
    ((2, 8, 15), (3, 9, 16)),
    ((3, 5, 16), (4, 6, 17)),
    ((4, 9, 15), (3, 8, 14)),
    ((6, 8, 10), (7, 9, 11)),
]


def separated(face):
    a, b, c = face
    return b - a >= 2 and c - b >= 2 and N + a - c >= 2


def intertwines(x, y):
    return (
        x[0] < y[0] < x[1] < y[1] < x[2] < y[2]
        or y[0] < x[0] < y[1] < x[1] < y[2] < x[2]
    )


assert all(separated(f) for f in S)
assert all(
    not intertwines(x, y)
    for i, x in enumerate(sorted(S))
    for y in sorted(S)[i + 1:]
)
current = set(U)
for added, removed in path:
    blockers = [face for face in current if intertwines(added, face)]
    assert blockers == [removed]
    current.remove(removed)
    current.add(added)
    assert len(current) == K and not (T & current)
    assert all(
        not intertwines(x, y)
        for i, x in enumerate(sorted(current))
        for y in sorted(current)[i + 1:]
    )
assert current == S
incidence = [
    sum(v in f for f in T) + sum(v in f for f in S)
    for v in range(N)
]
assert max(incidence) == 34

# Gauge coordinates are 5-subsets avoiding vertex 0, as in the
# established C19 exact-distance cochain certificate.
gauge = list(combinations(range(1, N), 5))
index = {face: i for i, face in enumerate(gauge)}
circuits = list(combinations(range(N), 6))
rows, cols, values = [], [], []
for i, circuit in enumerate(circuits):
    for j in range(6):
        face = circuit[:j] + circuit[j + 1:]
        if face in index:
            rows.append(i)
            cols.append(index[face])
            values.append((-1) ** j)
M0 = csr_matrix(
    (np.asarray(values, dtype=np.int64), (rows, cols)),
    shape=(len(circuits), len(gauge)),
    dtype=np.int64,
)
M = vstack([M0, -M0]).tocsr()


def chain(triangulation):
    return np.asarray([
        all(not separated(face) or face in triangulation
            for face in combinations(five, 3))
        for five in gauge
    ], dtype=np.int64)


q = chain(S) - chain(T)
lp = linprog(
    -q,
    A_ub=M,
    b_ub=np.ones(M.shape[0]),
    bounds=(-1, 1),
    method="highs-ipm",
)
assert lp.success, lp.message
cochain = np.rint(lp.x * (D - 3)).astype(np.int64)
gains = M0 @ cochain
max_gain = int(np.max(np.abs(gains)))
assert max_gain <= D
potential = int(q @ cochain)
lower_bound = (abs(potential) + D - 1) // D
print(json.dumps({
    "candidate": "depth-five disjoint neighbor",
    "triangulation_faces": K,
    "maximum_combined_fan_incidence": max(incidence),
    "lp_objective": float(-lp.fun),
    "integer_potential_difference": potential,
    "maximum_exact_flip_gain": max_gain,
    "certified_distance_lower_bound": int(lower_bound),
    "fan_upper_bound": 176,
    "proves_distance_176": bool(lower_bound >= 176),
}))
