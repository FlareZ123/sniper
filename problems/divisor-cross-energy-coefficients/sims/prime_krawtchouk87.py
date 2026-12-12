#!/usr/bin/env python3
"""Exact finite base for the Krawtchouk even-argument extremum lemma.

For d>=256 the proof is an induction on d with an analytic boundary
estimate. This script checks all 4<=d<256, 0<=j<=d//2, (d-2*j)^2>=2*d.
Only integer arithmetic; symmetry i -> d-i handles the other half.
"""
from math import comb

cases = tests = 0
for d in range(4, 256):
    for j in range(d//2 + 1):
        D = d - 2*j
        if D*D < 2*d:
            continue
        # Character-sum recurrence in the argument i; no rounding.
        K = [comb(d,j)]
        q, r = divmod(D*K[0], d)
        assert r == 0
        K.append(q)
        for i in range(1, d//2):
            q, r = divmod(D*K[-1]-i*K[-2], d-i)
            assert r == 0, (d,j,i)
            K.append(q)
        assert K[2] > 0, (d,j)
        for i in range(2, d//2+1):
            assert abs(K[i]) <= K[2], (d,j,i,K[i],K[2])
            tests += 1
        cases += 1
print(f'PASS: {cases} admissible (d,j) base pairs, {tests} exact inequalities; d=4..255')
