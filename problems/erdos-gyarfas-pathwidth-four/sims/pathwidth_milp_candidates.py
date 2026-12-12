#!/usr/bin/env python3
"""MILP test for pathwidth <= k of the three 106-vertex cubic candidates.

Requires numpy and scipy (scipy.optimize.milp / HiGHS). A feasible output
contains an explicit vertex ordering; verify_order checks its vertex-separation
width exactly using integer graph operations. An infeasible/time-limit status
is computational evidence, not by itself a formal lower-bound certificate.
"""
import argparse
import json
from itertools import combinations

import numpy as np
from scipy.optimize import Bounds, LinearConstraint, milp
from scipy.sparse import coo_matrix

from build_106_cubic_candidates import close_terminals, split_degree_four


def candidate_graphs():
    core = close_terminals()
    vertex = next(v for v, row in enumerate(core) if len(row) == 4)
    neighbors = sorted(core[vertex])
    for side in combinations(neighbors, 2):
        if min(neighbors) in side:
            yield list(map(set, split_degree_four(core, vertex, side)))


def boundary_sizes(graph, order):
    seen = set()
    sizes = []
    for v in order:
        seen.add(v)
        sizes.append(sum(any(w not in seen for w in graph[u]) for u in seen))
    return sizes


def solve(graph, width, time_limit):
    n = len(graph)
    # L[v,k]=1 iff v belongs to the first k+1 vertices.
    # B[v,k]=1 iff v is processed at cut k and has an unprocessed neighbor.
    nL = n * n
    nB = n * n

    def L(v, k):
        return v * n + k

    def B(v, k):
        return nL + v * n + k

    nvar = nL + nB
    row_ids, col_ids, values = [], [], []
    lower, upper = [], []
    row = 0

    def constraint(coefficients, lo=-np.inf, hi=np.inf):
        nonlocal row
        for col, value in coefficients.items():
            if value:
                row_ids.append(row)
                col_ids.append(col)
                values.append(value)
        lower.append(lo)
        upper.append(hi)
        row += 1

    # Nested prefixes with exactly k+1 vertices define a total ordering.
    for k in range(n):
        constraint({L(v, k): 1 for v in range(n)}, k + 1, k + 1)
    for v in range(n):
        for k in range(n - 1):
            constraint({L(v, k): 1, L(v, k + 1): -1}, hi=0)

    # A processed vertex is active iff it has at least one later neighbor.
    for v in range(n):
        for u in graph[v]:
            for k in range(n):
                constraint({B(v, k): 1, L(v, k): -1, L(u, k): 1}, lo=0)

    for k in range(n):
        constraint({B(v, k): 1 for v in range(n)}, hi=width)

    matrix = coo_matrix(
        (values, (row_ids, col_ids)), shape=(row, nvar), dtype=float
    ).tocsr()
    objective = np.zeros(nvar)
    objective[nL:] = 1.0
    integrality = np.zeros(nvar, dtype=np.int8)
    integrality[:nL] = 1
    bounds = Bounds(np.zeros(nvar), np.ones(nvar))
    result = milp(
        objective,
        integrality=integrality,
        bounds=bounds,
        constraints=LinearConstraint(
            matrix, np.asarray(lower), np.asarray(upper)
        ),
        options={
            "time_limit": time_limit,
            "mip_rel_gap": 0.0,
            "presolve": True,
            "disp": True,
        },
    )
    record = {
        "status": int(result.status),
        "message": str(result.message),
        "objective": None if result.fun is None else float(result.fun),
        "mip_nodes": getattr(result, "mip_node_count", None),
    }
    if result.x is None:
        return record

    order = []
    for k in range(n):
        entered = [
            v for v in range(n)
            if result.x[L(v, k)] > 0.5
            and (k == 0 or result.x[L(v, k - 1)] < 0.5)
        ]
        if len(entered) != 1:
            raise RuntimeError(f"prefix {k} has entering vertices {entered}")
        order.extend(entered)

    if len(set(order)) != n:
        raise RuntimeError("MILP output is not a permutation")
    sizes = boundary_sizes(graph, order)
    record.update({
        "order": order,
        "boundary_sizes": sizes,
        "verified_width": max(sizes, default=0),
    })
    if record["verified_width"] > width:
        raise RuntimeError("MILP ordering failed exact boundary verification")
    return record


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--width", type=int, default=4)
    parser.add_argument("--time-limit", type=int, default=1800)
    parser.add_argument("--candidate", type=int, default=-1,
                        help="-1 tests all; otherwise 0, 1, or 2")
    args = parser.parse_args()
    graphs = list(candidate_graphs())
    selected = range(3) if args.candidate < 0 else [args.candidate]
    for index in selected:
        graph = graphs[index]
        print(json.dumps({
            "candidate": index,
            "vertices": len(graph),
            "edges": sum(map(len, graph)) // 2,
            "degree_sequence": sorted(map(len, graph)),
        }), flush=True)
        result = solve(graph, args.width, args.time_limit)
        result["candidate"] = index
        print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
