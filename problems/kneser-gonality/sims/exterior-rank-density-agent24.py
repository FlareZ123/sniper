#!/usr/bin/env python3
"""Exact finite n=3k bridge for exterior-rank-density-agent24.md."""
from math import comb

for k in range(4, 12):
    n = 3*k
    N = comb(n, k)
    alpha = comb(n-1, k-1)
    M = N-alpha
    d = comb(n-k, k)
    B = comb(2*k-1, k-1)
    g = d-comb(n-k-2, k-2)
    q = alpha//B+1
    s0 = (2*M+g-1)//g
    assert alpha >= 2*B and q >= 4 and alpha >= q
    assert q+1 <= s0 <= N//2
    star_slack = q*d-2*(q-1)-M
    cut = lambda s: d*s-s*(s-1)
    shore_slack = min(cut(q+1), cut(s0-1))-M
    assert star_slack >= 0 and shore_slack >= 0
    assert g*s0*(N-s0) >= N*M
    print(k, n, q, s0, star_slack, shore_slack)
print("8 exact bridge checks passed")
