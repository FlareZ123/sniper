"""Exact-positive exploration of the next k=2 pair (n,r)=(8,6).

Candidate supports are simple complements of Henneberg-generated Laman graphs.
Only exact recovered and fully checked identities are accepted.
"""

from collections import defaultdict
from fractions import Fraction
from math import comb
from pathlib import Path
import json
import time

import sympy as sp

import quintic_graph_search_agent60 as q


def frontier_coefficients(key, include_ones=False):
    """Sum labelled coefficients by exponent partition with closed-vertex merging.

    Once all incident edges of a vertex have been processed, its exponent will
    never change. Permuting these finished exponents cannot affect future
    multiplication or the final partition, so their coefficient sums may merge.
    """
    a = q.matrix(key)
    v = len(a)
    pending = {(i, j): a[i][j] for i in range(v) for j in range(i + 1, v) if a[i][j]}
    counts = [sum(a[i][j] != 0 for j in range(v)) for i in range(v)]
    finished = set(i for i, d in enumerate(counts) if d == 0)
    poly = {0: 1}
    while pending:
        i, j = min(pending, key=lambda pair: (min(counts[pair[0]], counts[pair[1]]), max(counts[pair[0]], counts[pair[1]]), -pending[pair], pair))
        multiplicity = pending.pop((i, j))
        counts[i] -= 1
        counts[j] -= 1
        newly = [h for h in (i, j) if counts[h] == 0]
        finished.update(newly)
        terms = [(h * (1 << (4 * i)) + (2 * multiplicity - h) * (1 << (4 * j)), (-1) ** h * comb(2 * multiplicity, h)) for h in range(2 * multiplicity + 1)]
        nxt = defaultdict(int)
        for code, coeff in poly.items():
            for shift, scale in terms:
                new = code + shift
                if not include_ones and any(((new >> (4 * h)) & 15) == 1 for h in newly):
                    continue
                nxt[new] += coeff * scale
        if newly:
            ordered = sorted(finished)
            mask = sum(15 << (4 * h) for h in ordered)
            compressed = defaultdict(int)
            for code, coefficient in nxt.items():
                if not coefficient:
                    continue
                values = sorted((code >> (4 * h)) & 15 for h in ordered)
                new = code & ~mask
                for h, exponent in zip(ordered, values):
                    new |= exponent << (4 * h)
                compressed[new] += coefficient
            nxt = compressed
        poly = {code: c for code, c in nxt.items() if c}
    answer = defaultdict(int)
    for code, c in poly.items():
        lam = tuple(sorted(((code >> (4 * i)) & 15 for i in range(v) if ((code >> (4 * i)) & 15)), reverse=True))
        answer[lam] += c
    return {lam: c for lam, c in answer.items() if c}


def main():
    import numpy as np
    from scipy.optimize import linprog

    started = time.monotonic()
    graphs = [(v, tuple(flat)) for v, flat in json.loads((q.ROOT / "laman_complements_n8_agent60.json").read_text())]
    for g in graphs:
        assert g[0] == 8 and sum(g[1]) == 15 and max(g[1]) == 1
    # Cross-check the new expansion algorithm against the previous ordinary
    # labelled expansion on a fixed sample before its larger application.
    small = [(v, tuple(flat)) for v, flat in json.loads((q.ROOT / "quintic_graphs_n7_agent60.json").read_text())]
    for g in small[::79]:
        assert frontier_coefficients(g) == q.graph_coefficients(g)
        assert frontier_coefficients(g, True) == q.graph_coefficients(g, True)
    print("PASS frontier aggregation against ordinary expansion on 10 quintic graphs, full and no-one coordinates", flush=True)
    target = q.target_coefficients(n=8, r=6)
    print(f"sextic target ready: {len(target)} no-one coordinates; {time.monotonic()-started:.2f}s", flush=True)
    cache = q.ROOT / "sextic_n8_laman_columns_agent60.json"
    if cache.exists():
        raw = json.loads(cache.read_text())
        rows = [tuple(lam) for lam in raw["rows"]]
        columns = raw["columns"]
    else:
        dictionaries = []
        for j, g in enumerate(graphs):
            dictionaries.append(frontier_coefficients(g))
            if j % 20 == 19:
                print(f"expanded {j+1}/{len(graphs)}; {time.monotonic()-started:.2f}s", flush=True)
        rows = sorted(set(target).union(*(set(d) for d in dictionaries)), reverse=True)
        columns = [[d.get(lam, 0) for lam in rows] for d in dictionaries]
        cache.write_text(json.dumps({"rows": rows, "columns": columns}))
    A = np.array(columns, dtype=float).T
    scale = np.maximum(1, np.max(np.abs(A), axis=1))
    A /= scale[:, None]
    b = np.array([float(target.get(lam, 0)) for lam in rows]) / scale
    b /= np.max(np.abs(b))
    result = linprog(np.zeros(len(graphs)), A_eq=A, b_eq=b, bounds=(0, None), method="highs", options={"dual_feasibility_tolerance": 1e-9, "primal_feasibility_tolerance": 1e-9})
    print(f"LP {result.status}: {result.message}; {time.monotonic()-started:.2f}s", flush=True)
    if not result.success:
        print("No conclusion about the full multigraph cone from restricted-subcone infeasibility", flush=True)
        return
    support = np.where(result.x > 1e-9)[0].tolist()
    exact_A = sp.Matrix([[columns[j][i] for j in support] for i in range(len(rows))])
    exact_b = sp.Matrix([sp.Rational(target.get(lam, 0)) for lam in rows])
    sol, params = exact_A.gauss_jordan_solve(exact_b)
    assert not params.rows and all(x > 0 for x in sol)
    assert exact_A * sol == exact_b
    certificate = [{"graph": graphs[j], "coefficient": str(sol[i])} for i, j in enumerate(support)]
    (q.ROOT / "sextic_n8_laman_primal_agent60.json").write_text(json.dumps(certificate, indent=2))
    print(f"EXACT PRIMAL PASS, {len(support)} positive rational rays; {time.monotonic()-started:.2f}s", flush=True)
    full_target = q.target_coefficients(n=8, r=6, include_ones=True)
    full_actual = defaultdict(Fraction)
    for i, j in enumerate(support):
        c = Fraction(sol[i])
        for lam, value in frontier_coefficients(graphs[j], include_ones=True).items():
            full_actual[lam] += c * value
    full_rows = set(full_target) | set(full_actual)
    assert all(full_target.get(lam, 0) == full_actual.get(lam, 0) for lam in full_rows)
    print(f"FULL COEFFICIENT PASS, {len(full_rows)} partitions; {time.monotonic()-started:.2f}s", flush=True)


if __name__ == "__main__":
    main()
