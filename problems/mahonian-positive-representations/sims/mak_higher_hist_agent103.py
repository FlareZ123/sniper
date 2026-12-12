#!/usr/bin/env python3
"""Higher-order exact histogram and root-of-unity filter for MAK shell survivors.

The input rows are necessary candidates from the exact q=240/q=264 shell census.
That census already checked the complete Mahonian histograms on S_4, S_5, S_6.
This script checks larger orders without re-running the macro-shell enumeration.

For prime p <= n, a Mahonian score on S_n is uniform modulo p: its q-factorial
generating polynomial [n]_q! contains [p]_q, which vanishes at a primitive
p-th root. Since residue counts are integers, all p residue classes have n!/p
members. This is necessary, not sufficient; the full histogram checks below
are strictly stronger.

Run from the repository root:
  python3 problems/mahonian-positive-representations/sims/mak_higher_hist_agent103.py [candidate-file] [n_min] [n_max]
"""
import itertools as it
import math
import sys
import tempfile
from pathlib import Path

import numpy as np

from mak_extreme_shell_agent7 import prep
from mak_moments_agent14 import features

HERE = Path(__file__).resolve().parent
DEFAULT_CANDIDATES = HERE.parent / "im-results" / "shell_candidates_240_264_agent103.txt"
PRIMES = (2, 3, 5, 7, 11, 13, 17, 19)


def mahonian_hist(n):
    h = [1]
    for j in range(1, n + 1):
        nxt = [0] * (len(h) + j - 1)
        for i, x in enumerate(h):
            for k in range(j):
                nxt[i + k] += x
        h = nxt
    return np.asarray(h, dtype=np.int64)


def read_candidates(path, X, H, G):
    rows = []
    for line_no, line in enumerate(Path(path).read_text().splitlines(), 1):
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        parts = line.split()
        if parts[0] != "SOLUTION":
            raise ValueError(f"{path}:{line_no}: expected SOLUTION row")
        v = list(map(int, parts[1:]))
        if len(v) != 35:
            raise ValueError(f"{path}:{line_no}: expected q + 15 y + 19 p, got {len(v)} integers")
        q = v[0]
        y = np.asarray(v[1:16], dtype=np.int64)
        p = np.asarray(v[16:], dtype=np.int64)
        if int(y @ G @ y) != q:
            raise ValueError(f"{path}:{line_no}: macro norm mismatch")
        raw = X[:, :15] @ y + H @ p
        rows.append((q, tuple(v[1:]), raw))
    if not rows:
        raise ValueError("candidate file is empty")
    if len({(q, y) for q, y, _ in rows}) != len(rows):
        raise ValueError("duplicate candidate row")
    return rows


def feature_matrix(n):
    total = math.factorial(n)
    W = np.empty((total, 51), dtype=np.int64)
    for i, w in enumerate(it.permutations(range(n))):
        W[i] = features(w)
    return W


def check_order(n, candidates):
    W = feature_matrix(n)
    coeff = np.column_stack([np.concatenate((raw, np.asarray([1], dtype=np.int64)))
                             for _, _, raw in candidates])
    scores = W @ coeff
    target = mahonian_hist(n)
    N = n * (n - 1) // 2
    if len(target) != N + 1 or int(target.sum()) != math.factorial(n):
        raise AssertionError("incorrect Mahonian target polynomial")
    survivors = []
    print(f"ORDER n={n} permutations={math.factorial(n)} score_range=[0,{N}]")
    for j, (q, y, _) in enumerate(candidates):
        s = scores[:, j]
        lo, hi = int(s.min()), int(s.max())
        root_tests = {}
        for p in PRIMES:
            if p > n:
                break
            residue = np.bincount(np.mod(s, p), minlength=p)
            root_tests[p] = bool(np.all(residue == math.factorial(n) // p))
        root_ok = all(root_tests.values())
        exact = False
        first_mismatch = None
        if 0 <= lo and hi <= N:
            hist = np.bincount(s, minlength=N + 1)
            exact = bool(np.array_equal(hist, target))
            if not exact:
                ix = np.flatnonzero(hist != target)
                if len(ix):
                    k = int(ix[0])
                    first_mismatch = (k, int(hist[k]), int(target[k]))
        if exact and not root_ok:
            raise AssertionError("exact Mahonian histogram failed a root-of-unity consequence")
        tag = f"q={q} y={','.join(map(str,y))}"
        print(f"  {tag} range=[{lo},{hi}] roots={root_tests} exact_hist={exact}"
              + (f" first_mismatch={first_mismatch}" if first_mismatch else ""))
        if exact:
            survivors.append(j)
    print(f"ORDER_SUMMARY n={n} exact_survivors={len(survivors)}/{len(candidates)}")
    return survivors


def main():
    candidate_path = Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT_CANDIDATES
    n_min = int(sys.argv[2]) if len(sys.argv) > 2 else 7
    n_max = int(sys.argv[3]) if len(sys.argv) > 3 else 9
    if not (4 <= n_min <= n_max <= 10):
        raise ValueError("require 4 <= n_min <= n_max <= 10")
    with tempfile.TemporaryDirectory(prefix="mak-higher-hist-") as td:
        X, H, G = prep(Path(td))
    candidates = read_candidates(candidate_path, X, H, G)
    print(f"INPUT candidates={len(candidates)} path={candidate_path}")
    active = list(range(len(candidates)))
    for n in range(n_min, n_max + 1):
        local = [candidates[i] for i in active]
        passed = check_order(n, local)
        active = [active[i] for i in passed]
        print(f"GLOBAL_SUMMARY through_n={n} survivors={len(active)}/{len(candidates)}")
        if not active:
            break
    print("ALL_ORDER_STATUS=UNRESOLVED (finite-order filters only)")
    if active:
        print("SURVIVOR_INDICES=" + ",".join(map(str, active)))


if __name__ == "__main__":
    main()
