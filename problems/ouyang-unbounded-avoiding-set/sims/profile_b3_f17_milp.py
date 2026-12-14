#!/usr/bin/env python3
"""Exact MILP feasibility test for the b3=1 defect-one profile on F_17^2.

A feasible colouring is a valid 3-target matching configuration of occupancy
325. Infeasibility is computational evidence only; it is not a formal proof.
"""
import argparse
import numpy as np
from scipy.optimize import milp, LinearConstraint, Bounds
from scipy.sparse import lil_matrix, csc_matrix

parser = argparse.ArgumentParser()
parser.add_argument("--p", type=int, default=17)
parser.add_argument("--time-limit", type=float, default=240)
args = parser.parse_args()
p = args.p
if p != 17:
    raise SystemExit("This profile/count model is specialized to p=17.")
N = p * p
V = 2 * N
I, M, B1, B3, G, U1 = range(6)
C = 6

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

# Exactly one vertex type.
for v in range(V):
    add({idx(v, c): 1 for c in range(C)}, 1, 1)

# The b3=1 residual profile for n=289.
counts = [37, 288, 108, 1, 72, 72]
for c, count in enumerate(counts):
    add({idx(v, c): 1 for v in range(V)}, count, count)

# Translation and bipartition symmetry: put the unique B3 at R(0,0).
add({idx(vid(1, 0, 0), B3): 1}, 1, 1)

# If a vertex has a given type, these are exact counts among its 3 neighbours.
# I: isolated occupied; M: matched occupied; B1/B3: bad U0; G: good U0;
# U1: non-isolated U (one U neighbour, two matched neighbours).
rules = {
    I:  {I: 0, M: 0, G: 0, U1: 0},
    M:  {I: 0, M: 1, B3: 0},
    B1: {I: 1, M: 2},
    B3: {I: 3},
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
print("B3_vertices=" + repr([v for v in range(V) if cats[v] == B3]), flush=True)
for v in range(V):
    observed = np.bincount([cats[w] for w in nb[v]], minlength=C)
    for target, want in rules[cats[v]].items():
        if observed[target] != want:
            raise RuntimeError((v, cats[v], target, observed[target], want))
occupied = np.isin(cats, [I, M])
degrees = np.array([sum(occupied[w] for w in nb[v]) for v in range(V)])
if np.any(degrees[occupied] > 1):
    raise RuntimeError("occupied induced graph is not a matching")
print(f"VALID_WITNESS occupancy={int(occupied.sum())} isolated={int((cats == I).sum())} matched={int((cats == M).sum())}", flush=True)
np.save("profile_b3_f17_cats.npy", cats)
