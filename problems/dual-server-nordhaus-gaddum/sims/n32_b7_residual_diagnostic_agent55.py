#!/usr/bin/env python3
"""Explain the first uncovered exact frontier row for a small-order b>=7 case.

This diagnostic companion does not interpret an uncertified row as a
counterexample; it exposes the exact parameter and branch where the existing
inequalities stop certifying.
"""
import json
import sys
import residual_witness_agent23 as R
import intersection_spectrum_agent23 as U

B = R.B


def main():
    n = int(sys.argv[1]) if len(sys.argv) > 1 else 32
    b = int(sys.argv[2]) if len(sys.argv) > 2 else 7
    A = max(b - 1, 3 * (n - 1) // b)
    s = R.global_pair_lower(n, b, A)
    print("GLOBAL", json.dumps({
        "n": n, "b": b, "A": A, "pair_lower": s,
        "sequential": B.sequential(n, b, 0),
        "global_interleave": U.interleave(n, b, (0, 0), A, 0) is not None,
        "residual_test": R.test(n, b, A),
    }, sort_keys=True), flush=True)

    for t in range(1, b + 1):
        g = b - t
        if B.gb3(n, 0, t, b, A) or B.gb3(n - t, t, b - t, b - t, A):
            print("T_PASS", t, "gb3", flush=True)
            continue
        if U.interleave(n, b, (max(s + 1 if s else 0, t - 1),
                               max(s, t - 2)), A, t) is not None:
            print("T_PASS", t, "interleave", flush=True)
            continue
        gs = R.global_spec(n, b, A, s, t)
        rs = R.residual_spec(n, b, A, s, t)
        print("T_STATUS", json.dumps({
            "t": t, "g": g, "global_spec": gs, "residual_spec": rs
        }, sort_keys=True), flush=True)
        if gs or rs:
            continue

        M = n - t
        q = max(1, g - 2)
        ss = max(s, t - 2)
        d0 = R.improved_degree(n, b, A, ss, t)
        c = max(0, d0 - t + 1)
        print("RESIDUAL_PARAMETERS", json.dumps({
            "M": M, "g": g, "A_residual": A - t, "q": q,
            "s_global": s, "s_residual": ss, "d0": d0, "c": c,
        }, sort_keys=True), flush=True)

        for l in range(q, M - 1):
            if B.ginterleave(M, g, g, l, A) is not None or B.paircase(M, t, 0, l, A):
                continue
            if g >= 4 and (B.disjoint(M, t, l, A) or
                           (q >= 3 and B.pair_repair2(M, t, 0, q, l, A))):
                continue
            dd = max(l + 1, d0 - (t - 1))
            if U.interleave(M, g, (dd, l), A - t, g) is not None:
                continue
            if g >= 4 and U.monochrome(M, g, g, l, (dd, l), A - t):
                continue
            for d in range(dd, M):
                if B.dense(M, t, 0, d, A) or B.low(M, t, 0, d, l, A) or B.hybrid(M, t, d, l, A):
                    continue
                if 2 <= t <= 4 and (
                    R.dense_anchor(M, t, g, c, ss, d, A) or
                    R.greedy_anchor(M, t, g, c, ss, d, l, A)
                ):
                    continue
                if R.spectrum(M, g, g, A - t, (d, l)):
                    continue
                if t >= 2 and (
                    R.ext_spectrum(M, b, t, A, (d, l), (d0, ss)) or
                    R.small_union(M, b, t, A, (d, l), (d0, ss))
                ):
                    continue
                cover = max(0, R.mincover(M, b, t, (d, l)))
                small_union_fail = None
                for u in range(cover, M + 1):
                    if R.union_mono(M, b, t, A, (d, l), (d0, ss), u):
                        continue
                    if u <= 6 and (
                        R.union_sample(M, b, t, A, (d, l), (d0, ss), u) or
                        all(R.profile_bound(M, b, t, A, (d, l), (d0, ss), p)
                            for p in R.profiles(t, b - t, u, c))
                    ):
                        continue
                    small_union_fail = u
                    break
                print("FIRST_UNCERTIFIED_ROW", json.dumps({
                    "n": n, "b": b, "A": A, "t": t, "M": M, "g": g,
                    "s": s, "ss": ss, "d0": d0, "c": c, "l": l, "d": d,
                    "L": [d, l], "Lglob": [d0, ss],
                    "small_union_first_failure_u": small_union_fail,
                    "small_union_cover": cover,
                }, sort_keys=True), flush=True)
                return
        print("NO_EXPLICIT_ROW_FOUND_FOR_FAILED_T", t, flush=True)
    raise SystemExit("No residual failure row was isolated")


if __name__ == "__main__":
    main()
