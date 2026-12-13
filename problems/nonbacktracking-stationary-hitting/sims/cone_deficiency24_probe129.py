#!/usr/bin/env python3
"""D=24 exact profile probe for Breen et al. Q1.

Reuses the D<=23 rational necessary-condition gates. It does not claim
rigidity: it reports exact residual two-class and multiclass profiles.
"""
from cone_deficiency22_check117 import *
from sympy import factorint


def two24():
    counts = [0] * 7
    survivors = []
    for s, S, K, N, P in ag.all_two(24):
        if s - 1 - S[0] != 24 or s - 1 - S[1] < 2:
            continue
        if (N[0] <= P[0][0] + 1 or N[1] <= P[1][1] + 1
                or N[0] <= P[1][0] or N[1] <= P[0][1]):
            continue
        counts[0] += 1
        if not moore(N, P):
            continue
        counts[1] += 1
        R = dc.quotient(s, S, K, N, P)
        if R is None:
            continue
        counts[2] += 1
        if ag.global_gate(s, S, K, N, P, R):
            continue
        counts[3] += 1
        if not all(dc.overlap_gate(s, S, K, N, P, R, j) for j in range(2)):
            continue
        counts[4] += 1
        if not all(dc.interval_gate(s, S, K, N, P, R, j) for j in range(2)):
            continue
        counts[5] += 1
        if any(ag.column_gate(s, S, K, N, P, R, j) for j in range(2)):
            continue
        counts[6] += 1
        survivors.append((s, S, K, N, P))
    return counts, survivors


def pole_candidates(case):
    s, S, K, N, P = case
    t, K, eta, q, a, g, d, D, U, C = scalars(s, S, N, P)
    B = [g[j] + sum(P[j][r] * C[j][r] for r in range(2)) for j in range(2)]
    Lam = [B[j] + C[j][j] for j in range(2)]
    out = []
    for i in range(2):
        o = 1 - i
        for p in factorint(B[o].denominator):
            if not isprime(p):
                continue
            try:
                vals = [dc.val(B[o], p), dc.val(B[i], p)]
                other = [dc.val(x, p) for row in C for x in row]
                local = [dc.val(C[i][i], p), dc.val(U[o][o], p),
                         dc.val(D[i], p), dc.val(U[i][i], p)]
                Qii = a[i] * (q[i] + Q(N[i], s) * a[i]) / (1 - t)
                local.append(dc.val(Qii, p))
                if vals[0] != -1 or vals[1] < 0 or min(other) < 0:
                    continue
                if local[0] != 0 or local[1] != 0 or min(local[2:]) < 0:
                    continue
                beta = mod(-Lam[i] / C[i][i], p)
                m = N[i] - 1 - P[i][i]
                support_bound = pole(s, S, N, P, i, p, beta)
                out.append((i, p, beta, m, support_bound))
            except (AssertionError, ZeroDivisionError, ValueError):
                continue
    return out


def main():
    if len(sys.argv) != 2:
        raise SystemExit("usage: cone_deficiency24_probe129.py MEANS24")
    counts, survivors = two24()
    print("two-class counts", counts)
    for case in survivors:
        s, S, K, N, P = case
        print("two-class survivor", (s, S, K, N, P),
              "pole candidates", pole_candidates(case))
    mcounts, mseen = multi_cases(24, sys.argv[1])
    print("multiclass counts", mcounts)
    for key, profiles in sorted(mseen.items()):
        print("multiclass survivor", key, profiles)
    print("D24 probe complete; residual profiles are not excluded by this probe.")


if __name__ == "__main__":
    main()
