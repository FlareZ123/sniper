#!/usr/bin/env python3
"""Exploratory exact-support scan for the first b=7 adjacent-dyadic case.

Target: X=128, P=27, Q=127.  The known construction has rank 3554;
the coprime two-block CRT rank is 3556.  This scan searches only supports
strictly below 3554, using the proved b<=6 subgroup ranks and the
published outer-axis lower bound to prune the no-XQ-mixed branch.
"""
from collections import Counter
import sys

import dyadic_cover_next49 as cover
from dyadic_exact6_agent49 import exclude
from dyadic_residual62 import analytic

B, P, A, Q = 7, 3, 3, 127
TARGET = 3554


def exact_projection_bound(b, p, a, q):
    if (b, p, a, q) == (5, 3, 3, 31):
        return 866
    if b <= 6 or analytic(b, p, a, q):
        return cover.target((2**b, p**a, q))
    return 0


def main():
    if len(sys.argv) != 2:
        raise SystemExit("usage: dyadic_exact7_agent49.py PATH_TO_COMPILED_COVER_ENGINE")
    cover.exactlb = exact_projection_bound
    T, nodes, minima = cover.search(B, P, A, Q, TARGET, sys.argv[1])
    masks = cover.expand(B, P, A, Q, T, minima)
    counts = Counter()
    survivors = []
    for S in masks:
        kind = exclude(S, B, P, A, Q)
        counts[kind] += 1
        if kind == "surviving":
            cost = sum(cover.phi(2, i) * cover.phi(P, j) * cover.phi(Q, k)
                       for i, j, k in S)
            survivors.append((cost, sorted(S)))
    print("PROFILE", B, P, A, Q, "strict_bound", TARGET,
          "nodes", nodes, "minima", len(minima), "masks", len(masks),
          "exclusions", dict(counts), flush=True)
    print("SURVIVORS", len(survivors), flush=True)
    for item in survivors[:40]:
        print("SURVIVOR", item, flush=True)
    # This is an exploratory falsification scan, not a proof claim.  CI
    # succeeds on a reproducible scan even when residual masks remain.


if __name__ == "__main__":
    main()
