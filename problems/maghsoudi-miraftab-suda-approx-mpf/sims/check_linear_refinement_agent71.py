#!/usr/bin/env python3
"""Focused exact tests of the new local rank and one-endpoint count.

Tests literal matrices with nonempty clean sets, including nonempty error rows
whose degree defect vanishes. Uses exact rational ranks, never floating rank.
"""
import json
import numpy as np
import sympy as sp
from check_error_nullity_agent71 import cyclic


def check(B, C, label):
    n = len(B)
    P = B @ C
    E = P - (np.ones((n, n), dtype=np.int64) - np.eye(n, dtype=np.int64))
    wrong = E != 0
    e = int(wrong.sum())
    rows = set(np.flatnonzero(wrong.any(axis=1)).tolist())
    cols = set(np.flatnonzero(wrong.any(axis=0)).tolist())
    T, U = sorted(rows | cols), sorted(set(range(n)) - rows - cols)
    a, b, i = len(rows - cols), len(cols - rows), len(rows & cols)
    m, t = len(U), len(T)
    assert n >= 2 and n % 4 != 1 and e >= 2
    assert n <= 3 * e + t + 2 * min(a, b) <= 7 * e - 3 * i
    assert n <= 5 * e - 2 * i
    categories = {"empty_clean_neighborhood": 0, "empty_error_row": 0,
                  "nonzero_degree_defect": 0, "zero_degree_defect_nonempty_error_row": 0}
    if not m:
        return {"label": label, "n": n, "e": e, "m": m, "categories": categories, "status": "PASS"}
    for B1, C1, E1, only_columns in [(B, C, E, b), (C, B, E.T, a)]:
        r = int(B1[U[0], :].sum())
        assert r > 0 and all(int(B1[u, :].sum()) == r for u in U)
        B0, C0 = B1[np.ix_(U, U)], C1[np.ix_(U, U)]
        bu, cu = B0.sum(axis=1), C0.sum(axis=1)
        bmax, cmax = int(bu.max()), int(cu.max())
        p = bmax * cmax
        assert p <= e
        row_set = set(np.flatnonzero((E1 != 0).any(axis=1)).tolist())
        col_set = set(np.flatnonzero((E1 != 0).any(axis=0)).tolist())
        if p:
            assert len(row_set) <= e - p + bmax
            assert len(col_set) <= e - p + cmax
            assert t <= 2 * e - p + 1 - i
            assert 2 * min(a, b) <= 2 * e - p + 1 - 2 * i
        LB = r * m - int(bu.sum())
        for z in T:
            X = [u for u in U if B1[z, u]]
            F = np.flatnonzero(E1[z, :]).tolist()
            if not X:
                categories["empty_clean_neighborhood"] += 1
                continue
            Q = B1[np.ix_(X, F)]
            L = np.ones((len(X), len(X)), dtype=np.int64) - Q @ C1[np.ix_(F, X)]
            assert set(L.ravel()) <= {0, 1}
            assert np.all(np.diag(L) == 1)
            assert np.all(L.sum(axis=1) <= r)
            if not F:
                categories["empty_error_row"] += 1
                assert len(X) <= r
                continue
            defect = int(B1[z, :].sum()) - r
            f = E1[z, F]
            assert np.all(f != 0)
            assert np.array_equal(Q @ f, np.full(len(X), defect))
            assert sp.Matrix(L).rank() <= len(F)
            assert len(X) <= r * len(F)
            if defect:
                categories["nonzero_degree_defect"] += 1
            else:
                categories["zero_degree_defect_nonempty_error_row"] += 1
                assert sp.Matrix(Q).rank() <= len(F) - 1
        assert LB <= r * (e + only_columns)
        # All quantities below are multiplied by r to remain integral.
        Wnum = int(bu.sum())
        clean = int(bu @ C0 @ bu)
        dirty = sum(int(B1[z, U].sum()) * int(C1[z, U] @ bu) for z in T)
        assert (m - 1) * Wnum == clean + dirty
        assert clean <= p * Wnum
        assert dirty <= m * LB
        assert (m - 1 - p) * Wnum <= m * LB
        # Directed split, with all weighted counts multiplied by r.
        row_only = sorted(row_set - col_set)
        f = int(np.count_nonzero(E1[row_only, :]))
        assert f >= len(row_only)
        s = int(C1[U[0], :].sum())
        assert all(int(C1[z, :].sum()) == s for z in row_only)
        dirty_row_only = sum(int(B1[z, U].sum()) * int(C1[z, U] @ bu)
                             for z in row_only)
        assert dirty_row_only <= r * bmax * s * f
        assert dirty - dirty_row_only <= m * r * (e - f + only_columns)
        assert m * cmax >= s * (m - e - len(row_only))
    E0 = e + min(a, b)
    if m > E0:
        assert m * m - (p + 2 * E0 + 1) * m + E0 * (p + 1) <= 0
    return {"label": label, "n": n, "e": e, "m": m, "a": a, "b": b, "i": i,
            "categories": categories, "status": "PASS"}


if __name__ == "__main__":
    cases = []
    for r, s in [(4, 4), (4, 6)]:
        B, C = cyclic(r, s, {0})
        cases.append(check(B, C, f"puncture-{r}-{s}"))
    # One C-edge toggle creates nonzero error rows with zero B-degree defect;
    # a B-edge toggle supplies the opposite orientation too.
    for side, u, v in [("C", 0, 1), ("C", 3, 7), ("B", 0, 1), ("B", 4, 9)]:
        B, C = cyclic(4, 6, {0})
        A = B if side == "B" else C
        A[u, v] = A[v, u] = 1 - A[u, v]
        cases.append(check(B, C, f"puncture-4-6-toggle-{side}-{u}-{v}"))
    counts = {key: sum(case["categories"][key] for case in cases)
              for key in cases[0]["categories"]}
    assert counts["empty_error_row"] > 0
    assert counts["nonzero_degree_defect"] > 0
    assert counts["zero_degree_defect_nonempty_error_row"] > 0
    print(json.dumps({"cases": cases, "category_totals": counts,
                      "arithmetic": "exact integers and rational ranks", "status": "PASS"}, indent=2))
