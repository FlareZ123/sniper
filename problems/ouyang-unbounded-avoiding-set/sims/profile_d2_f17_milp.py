#!/usr/bin/env python3
"""Exact MILP searches for the two b3=0,d=2 profiles on F_17^2."""
import argparse
import json
import numpy as np
from scipy.optimize import milp, LinearConstraint, Bounds
from scipy.sparse import lil_matrix, csc_matrix

parser = argparse.ArgumentParser()
parser.add_argument("--profile", choices=["c0f1", "c1f0-x1", "c1f0-x2"], required=True)
parser.add_argument("--time-limit", type=float, default=240)
args = parser.parse_args()
p = 17
N = p * p
V = 2 * N

# Categories: ordinary isolated, exceptional isolated, matched occupied,
# B1, good U0, exceptional non-B1 U1, ordinary nonisolated U.
I0, I1, M, B1, G, X, U1 = range(7)
C = 7

if args.profile == "c0f1":
    counts = [36, 1, 288, 109, 72, 2, 70]
    rules = {
        I0: [([B1], 3)],
        I1: [([B1], 1), ([X], 2)],
        M:  [([I0, I1], 0), ([M], 1)],
        B1: [([I0, I1], 1), ([M], 2)],
        G:  [([M], 3)],
        X:  [([I1], 1), ([M], 1), ([U1], 1)],
        U1: [([I0, I1], 0), ([M], 2), ([U1], 1)],
    }
    fixed = [(0, 0, 0, I1), (1, 0, 0, B1), (1, 1, 0, X), (1, 0, 1, X)]
elif args.profile == "c1f0-x1":
    counts = [35, 2, 288, 109, 72, 2, 70]
    rules = {
        I0: [([B1], 3)],
        I1: [([B1], 2), ([X], 1)],
        M:  [([I0, I1], 0), ([M], 1)],
        B1: [([I0, I1], 1), ([M], 2)],
        G:  [([M], 3)],
        X:  [([I1], 1), ([M], 1), ([U1], 1)],
        U1: [([I0, I1], 0), ([M], 2), ([U1], 1)],
    }
    fixed = [(0, 0, 0, I1)]
else:
    counts = [35, 2, 288, 109, 72, 1, 71]
    rules = {
        I0: [([B1], 3)],
        I1: [([B1], 2), ([X], 1)],
        M:  [([I0, I1], 0), ([M], 1)],
        B1: [([I0, I1], 1), ([M], 2)],
        G:  [([M], 3)],
        X:  [([I1], 2), ([M], 0), ([U1], 1)],
        U1: [([I0, I1], 0), ([M], 2), ([U1], 1)],
    }
    fixed = [(0, 0, 0, I1), (1, 0, 0, X)]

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
for c, count in enumerate(counts):
    add({idx(v, c): 1 for v in range(V)}, count, count)
for side, x, y, cat in fixed:
    add({idx(vid(side, x, y), cat): 1}, 1, 1)

for v in range(V):
    for own, constraints in rules.items():
        for target_types, want in constraints:
            terms = {}
            for w in nb[v]:
                for target in target_types:
                    terms[idx(w, target)] = terms.get(idx(w, target), 0) + 1
            terms[idx(v, own)] = terms.get(idx(v, own), 0) + 3
            add(terms, -np.inf, 3 + want)
            terms = {}
            for w in nb[v]:
                for target in target_types:
                    terms[idx(w, target)] = terms.get(idx(w, target), 0) + 1
            terms[idx(v, own)] = terms.get(idx(v, own), 0) - 3
            add(terms, want - 3, np.inf)

A = lil_matrix((len(rows), num_vars), dtype=float)
for i, row in enumerate(rows):
    for j, value in row.items():
        A[i, j] = value
A = csc_matrix(A)
print(f"profile={args.profile} variables={num_vars} constraints={len(rows)} nnz={A.nnz}", flush=True)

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
    for target_types, want in rules[cats[v]]:
        got = sum(observed[target] for target in target_types)
        if got != want:
            raise RuntimeError((v, cats[v], target_types, got, want))
occupied = np.isin(cats, [I0, I1, M])
degrees = np.array([sum(occupied[w] for w in nb[v]) for v in range(V)])
if np.any(degrees[occupied] > 1):
    raise RuntimeError("occupied induced graph is not a matching")
witness = {
    "p": p,
    "targets": [[0, 0], [1, 0], [0, 1]],
    "A_left": [list(divmod(v, p)) for v in range(N) if cats[v] in (I0, I1, M)],
    "D_right": [list(divmod(v - N, p)) for v in range(N, V) if cats[v] in (I0, I1, M)],
}
out = f"profile_{args.profile.replace('-', '_')}_f17_witness.json"
with open(out, "w", encoding="utf-8") as handle:
    json.dump(witness, handle, separators=(",", ":"))
print(f"VALID_WITNESS profile={args.profile} occupancy={int(occupied.sum())} file={out}", flush=True)
