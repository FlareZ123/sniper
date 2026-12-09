#!/usr/bin/env python3
"""Exact C8 {1,3} lift search via a small integer program.

Input JSON: {"n": number_of_vertices, "edges": [[u,v], ...]}.
Returned assignments are independently checked using integer arithmetic.
An infeasible MILP status is computational evidence, not a formal proof.
Requires numpy and scipy (HiGHS MILP backend).
"""
from __future__ import annotations
import argparse
import json
from pathlib import Path


def direct_check(n: int, edges: list[tuple[int, int]], bits: list[int]) -> dict:
    if len(bits) != len(edges) or any(x not in (0, 1) for x in bits):
        raise ValueError("one 0/1 bit is required per edge")
    weights = [0] * n
    degrees = [0] * n
    for (u, v), bit in zip(edges, bits):
        label = 1 + 2 * bit
        weights[u] = (weights[u] + label) % 8
        weights[v] = (weights[v] + label) % 8
        degrees[u] += 1
        degrees[v] += 1
    bad = [(u, v) for u, v in edges if weights[u] == weights[v]]
    return {"proper": not bad, "weights": weights, "degrees": degrees,
            "bad_edges": bad}


def solve_fixed13(n: int, edges: list[tuple[int, int]],
                  time_limit: float = 60.0) -> dict:
    """Find F with labels 3 on F and 1 off F, or report MILP infeasibility.

    For uv in H1, properness is equivalent to
      floor(d(u)/2)+d_F(u) != floor(d(v)/2)+d_F(v) (mod 4).
    """
    import numpy as np
    from scipy.optimize import Bounds, LinearConstraint, milp
    from scipy.sparse import lil_matrix

    edges = [tuple(map(int, e)) for e in edges]
    seen = set()
    degree = [0] * n
    incident = [[] for _ in range(n)]
    for i, (u, v) in enumerate(edges):
        if not (0 <= u < n and 0 <= v < n) or u == v:
            raise ValueError(f"invalid edge {(u, v)}")
        e = (min(u, v), max(u, v))
        if e in seen:
            raise ValueError(f"duplicate edge {e}")
        seen.add(e)
        degree[u] += 1
        degree[v] += 1
        incident[u].append(i)
        incident[v].append(i)

    h1 = [(u, v, i) for i, (u, v) in enumerate(edges)
          if degree[u] % 2 == degree[v] % 2]
    m, h = len(edges), len(h1)
    ny, nk = 3 * h, h
    nv = m + ny + nk
    A = lil_matrix((2 * h, nv), dtype=float)
    lower = np.zeros(nv)
    upper = np.ones(nv)
    integrality = np.ones(nv, dtype=int)
    lb = np.zeros(2 * h)
    ub = np.zeros(2 * h)

    for j, (u, v, edge_index) in enumerate(h1):
        constant = degree[u] // 2 - degree[v] // 2
        for ei in incident[u]:
            if ei != edge_index:
                A[j, ei] += 1
        for ei in incident[v]:
            if ei != edge_index:
                A[j, ei] -= 1
        y0 = m + 3 * j
        for residue in (1, 2, 3):
            A[j, y0 + residue - 1] = -residue
        k_index = m + ny + j
        A[j, k_index] = -4
        delta_min = constant - (degree[v] - 1)
        delta_max = constant + (degree[u] - 1)
        lower[k_index] = int(np.floor(delta_min / 4)) - 1
        upper[k_index] = int(np.ceil(delta_max / 4)) + 1
        lb[j] = ub[j] = -constant
        row = h + j
        for residue in (1, 2, 3):
            A[row, y0 + residue - 1] = 1
        lb[row] = ub[row] = 1

    result = milp(
        np.zeros(nv), integrality=integrality,
        bounds=Bounds(lower, upper),
        constraints=LinearConstraint(A.tocsr(), lb, ub),
        options={"time_limit": float(time_limit), "disp": False},
    )
    answer = {
        "solver_status": int(result.status),
        "solver_message": str(result.message),
        "vertices": n, "edges": m, "H1_edges": len(h1),
        "infeasible_is_formal_proof": False,
    }
    if result.x is None:
        answer["feasible"] = None
        return answer
    bits = [int(round(x)) for x in result.x[:m]]
    checked = direct_check(n, edges, bits)
    if not checked["proper"]:
        raise AssertionError(f"MILP candidate failed exact check: {checked['bad_edges']}")
    answer.update({
        "feasible": True, "edge_bits": bits,
        "edge_labels": [1 + 2 * x for x in bits],
        "weights_mod8": checked["weights"],
    })
    return answer


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("graph_json", type=Path)
    parser.add_argument("--time-limit", type=float, default=60.0)
    args = parser.parse_args()
    data = json.loads(args.graph_json.read_text())
    result = solve_fixed13(data["n"], [tuple(e) for e in data["edges"]], args.time_limit)
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
