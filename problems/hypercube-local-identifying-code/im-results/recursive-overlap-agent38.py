#!/usr/bin/env python3
"""Shared-incidence recursive overlap bound, exact Q10 profile census."""
import contextlib
import io
import json
import runpy
from collections import Counter
from functools import lru_cache
from math import comb
from pathlib import Path

with contextlib.redirect_stdout(io.StringIO()):
    prior = runpy.run_path(str(Path(__file__).with_name("repair-profile-agent38.py")))
g = prior["g"]
base = g["base"]
NEG = -10**9

def edge_min(s, alpha):
    q, r = divmod(s, alpha)
    return (alpha-r)*comb(q, 2) + r*comb(q+1, 2)

def moment_cap(n, s, alpha, b):
    d = max(b-2, (4*edge_min(s, alpha)-n*s+b-1)//b)
    k = max(0, b-3)
    return min((n*s-d)//2, (4*base.f(s)+k*n*s)//(2*(k+1)))

def branch_bound(n, s, alpha, b, residual):
    a = s-b
    y = min(2*a, b*(n-b))
    return min(1+comb(b, 2)+min(residual+y, (n*a+y)//2),
               moment_cap(n, s, alpha, b))

@lru_cache(None)
def upper(n, s, alpha, tau, jmax):
    if s == 0:
        return 0 if tau <= 0 else NEG
    if tau > s or alpha <= 0:
        return NEG
    m = min(s//2, s-tau)
    if m < 0 or s-2*m > alpha or tau > base.B(s, min(alpha, s)):
        return NEG
    best = 0 if s <= alpha else NEG
    for b in range(2, min(n, s, jmax)+1):
        a = s-b
        residual = upper(n, a, min(alpha, a), max(0, tau-1), b)
        if residual >= 0:
            best = max(best, branch_bound(n, s, alpha, b, residual))
    return min(best, 2*g["edge_max"](s, m))

@lru_cache(None)
def overlap_possible(n, s, Omax, alpha, tau):
    if s == 0:
        return tau == 0
    jmin = g["ball_size_lower"](n, s, Omax, alpha)
    for b in range(jmin, min(n, s)+1):
        if b == 1:
            if tau == s and alpha == s and Omax >= n*s:
                return True
            continue
        a = s-b
        residual = upper(n, a, min(alpha, a), max(0, tau-1), b)
        if residual >= 0 and branch_bound(n, s, alpha, b, residual) >= n*s-Omax:
            return True
    return False

g["overlap_possible"] = overlap_possible
records = []
for k, expected in [(120, (0, 0)), (121, (183, 697))]:
    rows = g["refine"](base.profiles(10, k, 62), 10, 62)
    counts = len(rows), sum(len(row[-1]) for row in rows)
    assert counts == expected, (k, counts)
    records.append(dict(size=k, profiles=counts[0], repair_tuples=counts[1],
                        parities={f"{a}+{b}": v for (a,b),v in
                                  sorted(Counter(tuple(row[5:7]) for row in rows).items())}))
print(json.dumps(records, indent=2))
