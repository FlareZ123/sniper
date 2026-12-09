"""Exact finite classification of the terminal-quartic simple graph cone."""

from fractions import Fraction
from functools import reduce
from math import gcd, lcm
import json

import numpy as np
import scipy.linalg
from scipy.optimize import linprog
import sympy as sp

import quintic_graph_search_agent60 as q


all_graphs = q.graph_levels(max_v=12, max_e=6, cap=3, general=True)
simple = [g for g in all_graphs if max(g[1]) <= 1]
graphs = []
for graph in simple:
    adjacency = q.matrix(graph)
    full_degree = [i for i, row in enumerate(adjacency) if sum(row) == 3]
    if all(adjacency[i][j] for i in full_degree for j in full_degree if i < j):
        graphs.append(graph)
assert len(all_graphs) == 108 and len(simple) == 52 and len(graphs) == 48
print("COMPLETE FACE:48 simple six-edge graphs of degree<=3 with degree3 vertices forming a clique", flush=True)
dictionaries = [q.graph_coefficients(g) for g in graphs]
rows = sorted(set().union(*(set(d) for d in dictionaries)), reverse=True)
columns = [[d.get(lam, 0) for lam in rows] for d in dictionaries]
(q.ROOT / "quartic_simple_face_agent60.json").write_text(json.dumps({"graphs": graphs, "rows": rows, "columns": columns}, indent=2))


def dual_certificate(n, target, allowed):
    matrix = np.array([columns[j] for j in allowed], dtype=float).T
    scales = np.maximum(1, np.max(np.abs(matrix), axis=1)).astype(int)
    A = matrix / scales[:, None]
    b = np.array([float(target.get(lam, 0)) for lam in rows]) / scales
    b /= np.max(np.abs(b))
    result = linprog(b, A_ub=-A.T, b_ub=np.zeros(len(allowed)), bounds=[(-1, 1)] * len(rows), method="highs", options={"dual_feasibility_tolerance": 1e-9, "primal_feasibility_tolerance": 1e-9})
    if not result.success or result.fun >= -1e-8:
        return None

    def verify(candidate):
        denominator = lcm(*(x.denominator for x in candidate))
        integer = [int(x * denominator) for x in candidate]
        divisor = reduce(gcd, (abs(x) for x in integer if x), 0)
        integer = [x // divisor for x in integer]
        values = [sum(w * c for w, c in zip(integer, columns[j])) for j in allowed]
        value = sum(w * target.get(lam, Fraction(0)) for w, lam in zip(integer, rows))
        if min(values) < 0 or value >= 0:
            return None
        return {"n": n, "rows": rows, "integer_weights": integer, "target_value": str(value), "checked_indices": allowed, "zero_graphs": sum(x == 0 for x in values)}

    for denominator in (10, 100, 1000, 1000000, 1000000000):
        found = verify([Fraction(float(x)).limit_denominator(denominator) / int(s) for x, s in zip(result.x, scales)])
        if found:
            return found
    slacks = A.T @ result.x
    for tolerance in (1e-8, 1e-7, 1e-9):
        equations = [columns[allowed[j]] for j, v in enumerate(slacks) if abs(v) <= tolerance]
        rhs = [Fraction(0)] * len(equations)
        for i, x in enumerate(result.x):
            if abs(abs(x) - 1) <= 1e-8:
                equations.append([int(h == i) for h in range(len(rows))])
                rhs.append(Fraction(1 if x > 0 else -1, int(scales[i])))
        _, R, pivots = scipy.linalg.qr(np.array(equations, dtype=float).T, mode="economic", pivoting=True)
        rank = int(np.sum(np.abs(np.diag(R)) > 1e-8))
        selected = pivots[:rank].tolist()
        exact_A = sp.Matrix([equations[i] for i in selected])
        exact_b = sp.Matrix([sp.Rational(rhs[i]) for i in selected])
        solution, parameters = exact_A.gauss_jordan_solve(exact_b)
        if parameters.rows:
            continue
        found = verify([Fraction(x) for x in solution])
        if found:
            return found
    return None


certificates = []
for n in range(4, 23):
    target = q.target_coefficients(n=n, r=4)
    assert set(target).issubset(rows)
    allowed = [j for j, g in enumerate(graphs) if g[0] <= n]
    A = np.array([columns[j] for j in allowed], dtype=float).T
    scales = np.maximum(1, np.max(np.abs(A), axis=1))
    A /= scales[:, None]
    b = np.array([float(target.get(lam, 0)) for lam in rows]) / scales
    b /= np.max(np.abs(b))
    result = linprog(np.zeros(len(allowed)), A_eq=A, b_eq=b, bounds=(0, None), method="highs", options={"dual_feasibility_tolerance": 1e-9, "primal_feasibility_tolerance": 1e-9})
    if result.success:
        support = [allowed[j] for j, x in enumerate(result.x) if x > 1e-10]
        exact_A = sp.Matrix([[columns[j][i] for j in support] for i in range(len(rows))])
        exact_b = sp.Matrix([sp.Rational(target.get(lam, 0)) for lam in rows])
        solution, parameters = exact_A.gauss_jordan_solve(exact_b)
        assert not parameters.rows and all(x > 0 for x in solution)
        assert exact_A * solution == exact_b
        terms = [{"graph": graphs[j], "coefficient": str(solution[i])} for i, j in enumerate(support)]
        certificate = {"n": n, "kind": "positive", "terms": terms}
        print(f"n={n}: EXACT POSITIVE, {len(terms)} rays", flush=True)
    else:
        assert result.status == 2
        certificate = dual_certificate(n, target, list(range(len(graphs))))
        if certificate is None:
            certificate = dual_certificate(n, target, allowed)
        assert certificate is not None, n
        certificate["kind"] = "negative"
        print(f"n={n}: EXACT NEGATIVE, checked{len(certificate['checked_indices'])} rays, zero{certificate['zero_graphs']}", flush=True)
    certificates.append(certificate)
    (q.ROOT / "quartic_simple_certificates_agent60.json").write_text(json.dumps(certificates, indent=2))
print("EXACT FINITE CLASSIFICATION COMPLETE", flush=True)
