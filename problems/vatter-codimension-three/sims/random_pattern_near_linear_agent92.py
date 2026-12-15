#!/usr/bin/env python3
"""Exhaustive exact checks for the random-pattern H_k wedge identity."""
from fractions import Fraction
from itertools import permutations
from math import comb

def degrees(m, k):
    return [min(k, i) + min(k, m - 1 - i) for i in range(m)]

def exact_S(m, k):
    return sum(comb(d, 2) for d in degrees(m, k))

def closed_S(m, k):
    assert m >= 2 * k + 1
    return (m - 2 * k) * comb(2 * k, 2) + 2 * (comb(2 * k, 3) - comb(k, 3))

def wedge_count(pi, k):
    m = len(pi)
    deg = [0] * m
    for i in range(m):
        for j in range(max(0, i-k), min(m, i+k+1)):
            if i != j and abs(pi[i] - pi[j]) <= k:
                deg[i] += 1
    return sum(comb(d, 2) for d in deg)

def verify():
    for m in range(3, 9):
        nperm = 1
        for j in range(2, m+1):
            nperm *= j
        for k in range(1, min(3, m)):
            S = exact_S(m, k)
            if m >= 2*k+1:
                assert S == closed_S(m, k), (m, k, S, closed_S(m, k))
            wedge_sum = large_component_count = 0
            for pi in permutations(range(m)):
                w = wedge_count(pi, k)
                wedge_sum += w
                large_component_count += (w > 0)
            mean = Fraction(wedge_sum, nperm)
            expected = Fraction(S*S, m*comb(m-1, 2))
            assert mean == expected, (m, k, mean, expected)
            bad = Fraction(large_component_count, nperm)
            assert bad <= mean, (m, k, bad, mean)
            print(f"m={m} k={k}: E[W]={expected}; P(L>2)={bad} PASS", flush=True)
    print("all exhaustive random-pattern wedge checks PASS")

if __name__ == "__main__":
    verify()
