#!/usr/bin/env python3
"""Exact diagnostics for the conditional maximum slack in Agent 72's cutoff table."""
from fractions import Fraction
import sys

def parse(path):
    rows = {}
    cuts = {}
    with open(path, encoding="utf-8") as f:
        for line in f:
            fields = line.split()
            if not fields:
                continue
            tag = fields[0].rstrip(":")
            if tag == "ROW":
                n = int(fields[1])
                rows[n] = [int(x) for x in fields[2:]]
            elif tag in ("MAX", "CUTOFF", "CUT"):
                n, M = int(fields[1]), int(fields[2])
                cuts[(n, M)] = [int(x) for x in fields[3:]]
    if not rows or not cuts:
        raise SystemExit("expected ROW and MAX/CUTOFF lines in solver output")
    return rows, cuts

def pad(v, size):
    return v + [0] * max(0, size - len(v))

def main(path):
    rows, cuts = parse(path)
    nmax = max(rows)
    print("m  max_rho  max_abs_d2rho  affine  recurrence")
    for m in range(1, nmax):
        if m not in rows or m + 1 not in rows:
            continue
        a = rows[m]
        width = max(len(a), len(rows[m + 1]))
        a = pad(a, width)
        C = [0] * width
        missing = []
        for M in range(1, m):
            v = cuts.get((m, M))
            if v is None:
                missing.append(M)
                continue
            v = pad(v, width)
            C = [x + y for x, y in zip(C, v)]
        if missing:
            raise SystemExit(f"missing cutoff rows for m={m}: {missing}")
        max_moment = [m*x-y for x, y in zip(a, C)]
        if any(x < 0 for x in max_moment):
            raise SystemExit(f"negative maximum moment coefficient at m={m}")
        expected = [0] * width
        for k in range(width):
            ak = a[k]
            akm1 = a[k-1] if k else 0
            mk = max_moment[k]
            mkm1 = max_moment[k-1] if k else 0
            expected[k] = (m-1)*ak + (m+2)*akm1 + mk - mkm1
        actual = pad(rows[m+1], width)
        if expected != actual:
            raise SystemExit(f"full-row maximum-moment recurrence mismatch at m={m}")
        rho = {}
        for k, ak in enumerate(a):
            if ak:
                rho[k] = Fraction(C[k], ak)
                if rho[k] < 0 or rho[k] > m-1:
                    raise SystemExit(f"conditional slack out of range at m={m}, k={k}: {rho[k]}")
        keys = sorted(rho)
        d2 = [rho[k+1] - 2*rho[k] + rho[k-1]
              for k in keys[1:-1]
              if k-1 in rho and k+1 in rho]
        max_rho = max(rho.values(), default=Fraction(0))
        max_d2 = max((abs(x) for x in d2), default=Fraction(0))
        affine = all(x == 0 for x in d2)
        print(f"{m}  {max_rho}  {max_d2}  {affine}  PASS")
        print("  rho:", " ".join(f"{k}:{rho[k]}" for k in keys))
        if d2:
            print("  d2 :", " ".join(str(x) for x in d2))
    print("PASS: exact cutoff-to-full-row maximum-moment identity")

if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: analyze_conditional_max_slack.py solver-output.txt")
    main(sys.argv[1])
