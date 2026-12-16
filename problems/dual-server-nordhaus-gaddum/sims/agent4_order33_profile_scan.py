#!/usr/bin/env python3
"""SUPERSEDED exploratory profile scan; NOT a proof of the order-33 row.

Use maximal_anchor_order33_agent4.py instead. The proposed subprofile
extraction below was not justified (discarded W vertices need not be
exterior), and the unrestricted inherited scan has six residual rows.
The current proof does not use this experiment.

The residual proof has M=30, b=7, t=3, A=13, common-neighborhood
spectrum L=(8,3), and global anchor bounds (degree, pair-common)=(3,1).
A minimum complement-dominating triple D has seven possible nonempty
proper adjacency masks on R. For an anchor-neighbor union W of size u,
the complement-repair inequalities imply, writing a_i for singleton
mask counts and P for the total pair-mask count:
    u-a_i >= 4,  a_i+P >= 4,  deg_D(i) >= 1.
The proposed extraction reduces any feasible W with |W|>=9 to a
feasible subprofile of size 9, 10, or 12. This script tests the exact
residual profile certificate on every canonical profile of those sizes.
All arithmetic is Fraction/integer; no numerical solver is used.
"""
from fractions import Fraction as Q
import residual_witness_agent23 as E
import intersection_spectrum_agent23 as U

M, B, T, A = 30, 7, 3, 13
L, LG = (8, 3), (3, 1)
G = B - T

def best_strategy(labels):
    u = len(labels)
    V = M - u
    ts = E.traces(labels, T, LG[1])
    if not ts:
        return Q(0), ("no-exterior-trace",), ts
    allmask = (1 << u) - 1
    best = None
    best_info = None
    for red in range(1, allmask):
        if not (red & 1):
            continue
        blue = allmask ^ red
        r, s = red.bit_count(), u - red.bit_count()
        bad = sum(
            not any((red >> i) & 1 and (a >> j) & 1 for i, a in enumerate(labels))
            or not any((blue >> i) & 1 and (a >> j) & 1 for i, a in enumerate(labels))
            for j in range(T)
        )
        K = A - u - bad
        if K < 0:
            continue
        xr = tuple(int(not (m & red)) for m in ts)
        yr = tuple(int(not (m & blue)) for m in ts)
        front = E.failfront(
            M, B, G, L, T, LG, T, T, r, s, K, V,
            V if any(xr) else 0, V if any(yr) else 0
        )
        if not front:
            return Q(0), ("all-caps", red, bad), ts
        for alpha, beta in U.lin2(front):
            row = tuple(alpha*x + beta*y for x, y in zip(xr, yr))
            score = V * max(row)
            if best is None or score < best:
                best = score
                best_info = (red, bad, alpha, beta, tuple(front), row)
    return (best if best is not None else Q(10**9)), best_info, ts

def main():
    total = passed = 0
    worst = (Q(-1), None)
    failures = []
    for u in (9, 10, 12):
        profiles = E.profiles(T, G, u, 1)
        print("PROFILE_COUNT", u, len(profiles), flush=True)
        for labels in profiles:
            total += 1
            score, info, traces = best_strategy(labels)
            if score < 1:
                passed += 1
            else:
                failures.append((u, labels, score, info, traces))
            if score > worst[0]:
                worst = (score, (u, labels, info, traces))
        print("PROFILE_PROGRESS", u, "checked", len(profiles),
              "failures", sum(1 for x in failures if x[0] == u), flush=True)
    print("PROFILE_SUMMARY", {"total": total, "single_strategy_pass": passed,
                              "failures": len(failures), "worst": str(worst[0])}, flush=True)
    for u, labels, score, info, traces in failures:
        print("FAILPROFILE", u, labels, "score", str(score),
              "strategy", info, "traces", traces, flush=True)
    if failures:
        raise SystemExit(1)
    print("PASS: all canonical anchor profiles of sizes 9,10,12 have an exact single strategy", flush=True)

if __name__ == "__main__":
    main()
