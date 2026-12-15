#!/usr/bin/env python3
"""Exhaustive exact checks for random-pattern proximity-graph moments."""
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

def candidate_edge_count(m, k):
    return sum(m - gap for gap in range(1, k + 1))

def edge_count(pi, k):
    m = len(pi)
    return sum(abs(pi[i] - pi[j]) <= k
               for i in range(m)
               for j in range(i + 1, min(m, i + k + 1)))

def typed_edge_counts(pi, k):
    m = len(pi)
    counts = {(a, b, sign): 0
              for a in range(1, k + 1)
              for b in range(1, k + 1)
              for sign in (-1, 1)}
    for a in range(1, k + 1):
        for i in range(m - a):
            delta = pi[i + a] - pi[i]
            if 1 <= abs(delta) <= k:
                counts[(a, abs(delta), 1 if delta > 0 else -1)] += 1
    return counts

def wedge_count(pi, k):
    m = len(pi)
    deg = [0] * m
    for i in range(m):
        for j in range(max(0, i-k), min(m, i+k+1)):
            if i != j and abs(pi[i] - pi[j]) <= k:
                deg[i] += 1
    return sum(comb(d, 2) for d in deg)

def exact_second_factorial_moment(m, k):
    d = degrees(m, k)
    S = sum(comb(x, 2) for x in d)
    D2 = sum(x * x for x in d)
    T = candidate_edge_count(m, k)
    Q = (2 * T) ** 2 - 4 * D2 + 4 * T
    overlap = Fraction(2 * S * S, m * comb(m - 1, 2))
    disjoint = Fraction((T * (T - 1) - 2 * S) * Q,
                        m * (m - 1) * (m - 2) * (m - 3))
    return overlap + disjoint

def verify():
    for m in range(4, 9):
        nperm = 1
        for j in range(2, m + 1):
            nperm *= j
        for k in range(1, min(3, m)):
            S = exact_S(m, k)
            if m >= 2 * k + 1:
                assert S == closed_S(m, k), (m, k, S, closed_S(m, k))
            wedge_sum = large_component_count = edge_sum = factorial2_sum = 0
            typed_sums = {(a, b, sign): 0
                          for a in range(1, k + 1)
                          for b in range(1, k + 1)
                          for sign in (-1, 1)}
            for pi in permutations(range(m)):
                w = wedge_count(pi, k)
                n = edge_count(pi, k)
                typed = typed_edge_counts(pi, k)
                for key, value in typed.items():
                    typed_sums[key] += value
                wedge_sum += w
                large_component_count += (w > 0)
                edge_sum += n
                factorial2_sum += n * (n - 1)
            mean_wedge = Fraction(wedge_sum, nperm)
            predicted_wedge = Fraction(S * S, m * comb(m - 1, 2))
            assert mean_wedge == predicted_wedge, (m, k, mean_wedge, predicted_wedge)
            bad = Fraction(large_component_count, nperm)
            assert bad <= mean_wedge, (m, k, bad, mean_wedge)
            for (a, b, sign), count_sum in typed_sums.items():
                observed = Fraction(count_sum, nperm)
                expected = Fraction((m - a) * (m - b), m * (m - 1))
                assert observed == expected, (m, k, a, b, sign, observed, expected)
            T = candidate_edge_count(m, k)
            mean_edges = Fraction(edge_sum, nperm)
            predicted_edges = Fraction(2 * T * T, m * (m - 1))
            assert mean_edges == predicted_edges, (m, k, mean_edges, predicted_edges)
            second = Fraction(factorial2_sum, nperm)
            predicted_second = exact_second_factorial_moment(m, k)
            assert second == predicted_second, (m, k, second, predicted_second)
            print(f"m={m} k={k}: E[W]={predicted_wedge}; E[N]={predicted_edges}; "
                  f"E[(N)_2]={predicted_second}; typed means PASS", flush=True)
    print("all exhaustive random-pattern proximity-graph checks PASS")

if __name__ == "__main__":
    verify()
