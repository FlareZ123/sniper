#!/usr/bin/env python3
"""Exact MILP feasibility test for the b3=0,d=0 profile on F_17^2."""
import argparse
import json
import numpy as np
from scipy.optimize import milp, LinearConstraint, Bounds
from scipy.sparse import lil_matrix, csc_matrix

parser = argparse.ArgumentParser()
parser.add_argument("--time-limit", type=float, default=240)
args = parser.parse_args()
p = 17
N = p * p
V = 2 * N
I, M, B1, G, U1 = range(5)
C = 5

def vid(side, x, y):
    return side * N + (x % p) * p + (y % p)

def neighbours(v):
    side = v // N
    q = v % N
    x, y = divmod(q, p)
    if side == 0:
        return [vid(1, x, y), vid(1, x + 1, y), vid(1, x, y + 1)]
    return [vid(0, x, y), vid(0, x - 1, y), vid(0, x, y - 1)]

nb = [neighbours(v) for v in range(V)]
num_vars = V * C
idx = lambda v, c: v * C + c
rows, lower, upper = [], [], []

def add(terms, lo, hi):
    rows.append(terms)
    lower.append(lo)
    upper.append(hi)

for v in range(V):
    add({idx(v, c): 1 for c in range(C)}, 1, 1)

# Profile: b3=d=0, c=2, s0=z=35, e=37.
counts = [35, 290, 105, 74, 74]
for c, count in enumerate(counts):
    add({idx(v, c): 1 for v in range(V)}, count, count)

# Translation and side-swap symmetry: place one isolated vertex at L(0,0).
add({idx(vid(0, 0, 0), I): 1}, 1, 1)

rules = {
    I:  {I: 0, M: 0, G: 0, U1: 0},
    M:  {I: 0, M: 1},
    B1: {I: 1, M: 2},
    G:  {M: 3},
    U1: {I: 0, M: 2, U1: 1},
}
for v in range(V):
    for own, targets in rules.items():
        for target, want in targets.items():
            terms = {idx(w, target): 1 for w in nb[v]}
            terms[idx(v, own)] = terms.get(idx(v, own), 0) + 3
            add(terms, -np.inf, 3 + want)
            terms = {idx(w, target): 1 for w in nb[v]}
            terms[idx(v, own)] = terms.get(idx(v, own), 0) - 3
            add(terms, want - 3, np.inf)

A = lil_matrix((len(rows), num_vars), dtype=float)
for i, row in enumerate(rows):
    for j, value in row.items():
        A[i, j] = value
A = csc_matrix(A)
print(f"variables={num_vars} constraints={len(rows)} nnz={A.nnz}", flush=True)

res = milp(
    np.zeros(num_vars),
    integrality=np.ones(num_vars),
    bounds=Bounds(np.zeros(num_vars), np.ones(num_vars)),
    constraints=LinearConstraint(A, np.array(lower), np.array(upper)),
    options={"time_limit": args.time_limit, "mip_rel_gap": 0.0, "presolve": True},
)
print(f"status={res.status} message={res.message}", flush=True)
if res.x is None:
    raise SystemExit(0)

cats = np.argmax(res.x.reshape(V, C), axis=1)
actual_counts = np.bincount(cats, minlength=C)
print("category_counts=" + ",".join(map(str, actual_counts)), flush=True)
if not np.array_equal(actual_counts, np.array(counts)):
    raise RuntimeError(("global category counts", actual_counts, counts))
for v in range(V):
    observed = np.bincount([cats[w] for w in nb[v]], minlength=C)
    for target, want in rules[cats[v]].items():
        if observed[target] != want:
            raise RuntimeError((v, cats[v], target, observed[target], want))
occupied = np.isin(cats, [I, M])
degrees = np.array([sum(occupied[w] for w in nb[v]) for v in range(V)])
if np.any(degrees[occupied] > 1):
    raise RuntimeError("occupied induced graph is not a matching")
witness = {
    "p": p,
    "targets": [[0, 0], [1, 0], [0, 1]],
    "A_left": [list(divmod(v, p)) for v in range(N) if cats[v] in (I, M)],
    "D_right": [list(divmod(v - N, p)) for v in range(N, V) if cats[v] in (I, M)],
}
with open("profile_b3zero_f17_witness.json", "w", encoding="utf-8") as handle:
    json.dump(witness, handle, separators=(",", ":"))
print(f"VALID_WITNESS occupancy={int(occupied.sum())}", flush=True)
