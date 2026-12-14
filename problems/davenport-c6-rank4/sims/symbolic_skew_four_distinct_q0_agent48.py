#!/usr/bin/env python3
"""Selection-aware exact Laurent-matrix reconstruction for Davenport issue #5339.

Uses only the Python standard library. Rebuilds the 86 x 85 matrix from the
committed profile source, checks its FNV-1a digest and all gap constraints, then
performs exact sparse Gaussian elimination over Q[x^+-1,y^+-1,z^+-1] using
single-monomial pivots. This is an exploratory algebraic reduction, not by
itself a proof over every finite characteristic.
"""
from collections import defaultdict
from fractions import Fraction
from pathlib import Path
import json

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "sims" / "skew_three_values135.json"
E = (4, 5, 8, 10)
U = tuple(g for g in range(4, 16) if g not in E)


def hit(w, g):
    return (w & g).bit_count() & 1


def add(A, B, scale=1):
    C = dict(A)
    for k, v in B.items():
        z = C.get(k, Fraction(0)) + scale * v
        if z:
            C[k] = z
        else:
            C.pop(k, None)
    return C


def shift(A, e):
    return {tuple(a + b for a, b in zip(k, e)): v for k, v in A.items()}


def scale(A, c):
    return {k: v * c for k, v in A.items() if v * c}


def mul(A, B):
    C = defaultdict(Fraction)
    for a, x in A.items():
        for b, y in B.items():
            C[tuple(i + j for i, j in zip(a, b))] += x * y
    return {k: v for k, v in C.items() if v}


def profiles_from_data(data):
    found = set()
    certs = (list(data["same"].values()) + list(data["cross"].values())
             + [data["same_opposite"], data["cross_opposite"]]
             + list(data["parametric"]))
    for cert in certs:
        q = tuple(cert.get("Q", (6, 7)))
        for v, d, _weight in cert["rows"]:
            found.add((int(v), tuple(map(int, d)), q))
    return sorted(found)


def build_matrix(profiles):
    keys = set()
    rows_data = []
    for v, d, q0 in profiles:
        Q = set(q0)
        for g in U:
            if hit(v, g):
                if g in Q:
                    Q.remove(g)
                else:
                    Q.add(g)
        row = []
        for w in range(16):
            gap = sum(hit(w, g) * (1 - 2 * int(g in Q)) for g in U)
            gap += sum(hit(w, g) * (1 - 2 * a) for g, a in zip(E, d))
            if gap < 0:
                raise AssertionError(("negative gap", v, d, w, gap))
            if gap:
                continue
            e = tuple(1 - a if hit(w, g) else a for g, a in zip(E, d))
            s = sum(e)
            if s > 1:
                raise AssertionError(("degree exceeds 1", v, d, w, s))
            if s < -1:
                continue
            for a in range(s + 2):
                for b in range(s + 2 - a):
                    for c in range(s + 2 - a - b):
                        key = (q0, v ^ w, s, a, b, c)
                        keys.add(key)
                        coeff = e[0] ** a * e[1] ** b * e[2] ** c
                        if coeff:
                            row.append((key, (e[1], e[2], e[3]), Fraction(coeff)))
        rows_data.append(row)
    keys = sorted(keys)
    index = {k: i for i, k in enumerate(keys)}
    matrix = []
    for entries in rows_data:
        row = [dict() for _ in range(len(keys) + 1)]
        for key, mon, coeff in entries:
            j = index[key]
            row[j] = add(row[j], {mon: coeff})
        row[-1] = {(0, 0, 0): Fraction(1)}
        matrix.append(row)
    return matrix, keys


def fnv1a(profiles):
    h = 2166136261
    for v, d, q in profiles:
        for x in (v, *d, *q):
            h ^= x & 255
            h = (h * 16777619) & 0xffffffff
    return h


def symbolic_eliminate(matrix, ncols):
    active_rows = list(range(len(matrix)))
    active_cols = list(range(ncols))
    pivots = []
    while True:
        candidates = []
        for r in active_rows:
            for c in active_cols:
                p = matrix[r][c]
                if len(p) == 1:
                    (mon, coeff), = p.items()
                    # Prefer small rational pivots and low-degree monomials.
                    score = (abs(coeff.numerator) + coeff.denominator,
                             sum(abs(x) for x in mon), r, c)
                    candidates.append((score, r, c, mon, coeff))
        if not candidates:
            break
        _, r, c, mon, coeff = min(candidates)
        pivot = matrix[r]
        inv_shift = tuple(-x for x in mon)
        pivot = [scale(shift(p, inv_shift), 1 / coeff) for p in pivot]
        for rr in active_rows:
            if rr == r:
                continue
            factor = matrix[rr][c]
            if not factor:
                continue
            matrix[rr] = [add(matrix[rr][j], mul(factor, pivot[j]), -1)
                          for j in range(ncols + 1)]
        matrix[r] = pivot
        active_rows.remove(r)
        active_cols.remove(c)
        pivots.append((r, c, mon, coeff))
    return pivots, active_rows, active_cols, matrix


def encode_poly(p):
    return [[*k, v.numerator, v.denominator]
            for k, v in sorted(p.items())]


def main():
    data = json.loads(DATA.read_text())
    profiles = profiles_from_data(data)
    digest = fnv1a(profiles)
    assert len(profiles) == 86
    assert digest == 2463755447, digest
    matrix, keys = build_matrix(profiles)
    assert len(keys) == 85
    pivots, residual_rows, residual_cols, reduced = symbolic_eliminate(matrix, len(keys))
    out = {
        "profiles": len(profiles),
        "profile_fnv1a": digest,
        "columns": len(keys),
        "pivot_count": len(pivots),
        "residual_row_count": len(residual_rows),
        "residual_columns": residual_cols,
        "pivot_scalars": [[c.numerator, c.denominator] for _, _, _, c in pivots],
        "residual": [
            {"row": r, "entries": [encode_poly(reduced[r][c])
                                   for c in residual_cols + [len(keys)]]}
            for r in residual_rows
        ],
    }
    output = ROOT / "im-results" / "skew-four-distinct-agent48-q0-symbolic.json"
    output.write_text(json.dumps(out, separators=(",", ":")) + "\n")
    print("profiles=86 fnv1a=2463755447 selection-aware-columns=85")
    print(f"monomial_pivots={len(pivots)} residual_rows={len(residual_rows)}")
    print(f"residual_columns={residual_cols}")
    print(f"max_residual_terms={max((len(reduced[r][c]) for r in residual_rows for c in residual_cols + [len(keys)]), default=0)}")
    print(f"wrote {output} ({output.stat().st_size} bytes)")


if __name__ == "__main__":
    main()
