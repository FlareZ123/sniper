#!/usr/bin/env python3
"""Independent exact checks for Agent44's excess degree-sum work.

The scalar loop is finite corroboration of the analytic lemma, not its
unbounded proof. The CSV replay reconstructs literal factor/target graphs
without importing either C++ enumerator. All matrix products are integer.
"""
import argparse
import csv
import hashlib
import itertools
import json
from pathlib import Path


def scalar_check(bound):
    admitted = 0
    tested = 0
    for D in range(2, bound + 1):
        # A finite rectangle deliberately includes r or s larger than D.
        for r in range(3, D + 4):
            for s in range(3, r + 1):
                if r + s <= D + 2:
                    continue
                rs = r * s
                # Follows from b,c >= 1 and the two upper width bounds.
                max_k = min((rs + D - s) // (s - 1),
                            (rs + D - r) // (r - 1))
                for k in range(1, max_k + 1):
                    max_b = (rs + D + k) // s - k
                    max_c = (rs + D + k) // r - k
                    for b in range(1, max_b + 1):
                        # Use both bounds on d_w, but no lower bound on d_u,d_v.
                        min_c = max(1, (rs - D - k + b - 1) // b)
                        end_c = min(max_c, (rs + D - k) // b)
                        for c in range(min_c, end_c + 1):
                            tested += 1
                            du = (b + k) * s - k
                            dv = r * (c + k) - k
                            dw = b * c + k
                            if max(du - rs, dv - rs, rs - dw,
                                   dw - rs, du - dw, dv - dw) > D:
                                continue
                            admitted += 1
                            assert k == 1 and ((c == s and b >= r) or
                                               (b == r and c >= s))
    return {"D_min": 2, "D_max": bound,
            "r_s_range": "3 <= s <= r <= D+3; r+s>D+2",
            "tested_after_elementary_bounds": tested,
            "six_width_admitted": admitted,
            "scalar_collapse_counterexamples": 0}


def replay_csv(path):
    data = path.read_bytes()
    rows = list(csv.DictReader(data.decode().splitlines()))
    profiles = set()
    for item in rows:
        row = {k: int(v) for k, v in item.items()}
        n = row["n"]
        pairs = list(itertools.combinations(range(n), 2))
        matrices = []
        for key in ("red_mask", "blue_mask", "target_mask"):
            matrix = [[0] * n for _ in range(n)]
            for i, (x, y) in enumerate(pairs):
                if row[key] >> i & 1:
                    matrix[x][y] = matrix[y][x] = 1
            matrices.append(matrix)
        B, C, A = matrices
        assert all(B[i][j] + C[i][j] <= 1 for i in range(n) for j in range(n))
        P = [[sum(B[i][z] * C[z][j] for z in range(n))
              for j in range(n)] for i in range(n)]
        errors = [(i, j) for i in range(n) for j in range(n) if P[i][j] != A[i][j]]
        u, v = row["u"], row["v"]
        assert errors == [(u, v)]
        assert P[u][v] == row["k"] + 1 and P[v][u] == A[u][v] == 1
        D = n - 1 - min(map(sum, A))
        r, s = sum(B[v]), sum(C[u])
        assert (D, r, s, r + s - D) == (row["D"], row["r"], row["s"], row["gap"])
        if D >= 2:
            assert r + s <= D + 2
            assert n <= (D + 2) ** 2 // 4 + D + 1
        reverse = [w for w in range(n) if B[v][w] and C[w][u]]
        assert len(reverse) == 1
        w = reverse[0]
        if "w" in row:
            assert w == row["w"]
        b, c = sum(B[w]), sum(C[w])
        assert sum(A[u]) == (b + row["k"]) * s - row["k"]
        assert sum(A[v]) == r * (c + row["k"]) - row["k"]
        assert sum(A[w]) == b * c + row["k"]
        profiles.add((n, row["k"], D, r, s, row["gap"]))
    return {"path": path.name, "sha256": hashlib.sha256(data).hexdigest(),
            "rows": len(rows), "profiles_n_k_D_r_s_gap": sorted(profiles),
            "status": "literal integer replay PASS"}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--scalar-max", type=int, default=60)
    parser.add_argument("--csv", type=Path, action="append", default=[])
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    result = {"scalar": scalar_check(args.scalar_max),
              "witnesses": [replay_csv(p) for p in args.csv]}
    rendered = json.dumps(result, indent=2) + "\n"
    if args.output:
        args.output.write_text(rendered)
    print(rendered, end="")


if __name__ == "__main__":
    main()
