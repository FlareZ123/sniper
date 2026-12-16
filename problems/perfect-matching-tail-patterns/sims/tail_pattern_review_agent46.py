#!/usr/bin/env python3
"""Independent exact diagnostics for Agent1's arbitrary strict tail patterns.

No author program is imported. Enumerate all three-state core assignments,
aggregate their (empty count, free leaf weight) histogram, then sum exact
binomial coefficients directly. This is not the author's tree-knapsack DP.
The universal proof is analytic; these are finite implementation checks.
"""

from collections import Counter
from itertools import product
from math import comb
import json


def build(signs):
    K = len(signs)
    R = K + 1
    C = 4 * R * R
    g = [0, 0]
    for e in signs:
        g.append(2 * g[-1] - g[-2] + e)
    # A labels first, their leaf B labels next, connecting B labels last.
    weights = [3 * C] * R + [C] + [C // 2] * (R - 1)
    edges = [(j, R + j) for j in range(R)]
    for j in range(1, R):
        b = len(weights)
        weights.append(C // 2 + g[j + 1] - g[j])
        edges.extend([(j - 1, b), (j, b)])
    preferred = [1] * R + [2] * (2 * R - 1)
    assert len(weights) == 3 * R - 1
    assert len(edges) == len(weights) - 1
    return R, C, g, weights, edges, preferred


def census(signs):
    R, C, g, weights, edges, preferred = build(signs)
    d = len(weights)
    histogram = Counter()
    exact_max = [-1] * (R + 1)
    examined = 0
    legal = 0
    for state in product(range(3), repeat=d):
        examined += 1
        z = state.count(0)
        if z > R:
            continue
        if any(state[a] == 1 and state[b] == 2 for a, b in edges):
            continue
        legal += 1
        reward = sum(w for w, s, pref in zip(weights, state, preferred)
                     if s == 0 or s == pref)
        histogram[z, reward] += 1
        exact_max[z] = max(exact_max[z], reward)
    actual = [max(exact_max[:r + 1]) for r in range(R + 1)]
    expected = [3 * C * R + C * r + g[r] for r in range(R + 1)]
    assert actual == expected, (signs, actual, expected)
    assert exact_max == expected, (signs, exact_max, expected)
    return (R, C, g, weights, edges, preferred), histogram, expected, examined, legal


def coefficients(histogram, weights, p, R):
    W = sum(weights)
    ans = [0] * (R + 1)
    for (z, reward), count in histogram.items():
        free = p * reward
        forced = p * (W - reward)
        for r in range(z, R + 1):
            e = r - z
            subtotal = 0
            for k in range(e + 1):
                if k <= free and e - k <= forced:
                    subtotal += comb(free, k) * (1 << (free - k)) * comb(forced, e - k)
            ans[r] += count * subtotal
    return ans


def literal_lift_check():
    """All independent subsets of small actual lifted paths, not a DP."""
    checked = 0
    for size in range(1, 6):
        for orientations in product((False, True), repeat=size - 1):
            arrows = [(i + 1, i) if rev else (i, i + 1)
                      for i, rev in enumerate(orientations)]
            edges = [(2 * i, 2 * i + 1) for i in range(size)]
            edges += [(2 * a, 2 * b + 1) for a, b in arrows]
            literal = [0] * (size + 1)
            for mask in range(1 << (2 * size)):
                if all(not ((mask >> a) & 1 and (mask >> b) & 1) for a, b in edges):
                    literal[mask.bit_count()] += 1
            encoded = [0] * (size + 1)
            for state in product(range(3), repeat=size):
                if all(not (state[a] == 1 and state[b] == 2) for a, b in arrows):
                    encoded[size - state.count(0)] += 1
            assert encoded == literal, (size, orientations, encoded, literal)
            checked += 1
    return checked


def main():
    totals = Counter()
    cases = []
    for K in range(1, 4):
        for signs in product((-1, 1), repeat=K):
            data, hist, maxima, examined, legal = census(signs)
            R, C, g, weights, _, _ = data
            d, W = len(weights), sum(weights)
            L = (2 * R - 1).bit_length()
            p0 = 32 * R * L
            assert W <= 20 * R**3
            assert 2 * (d + p0 * W) <= 1286 * R**4 * L
            # Exact integers check the domination inequality, without floating logs.
            N = d + p0 * W
            assert (1 << p0) > (N ** (2 * K)) * (1 << (2 * d))
            for p in (1, p0, p0 + 1):
                coeff = coefficients(hist, weights, p, R)
                Np = d + p * W
                for r, value in enumerate(coeff):
                    assert (1 << (p * maxima[r])) <= value
                    assert value <= Np**r * (1 << (d + p * maxima[r]))
                    totals['coefficient_bounds'] += 2
                if p >= p0:
                    for r, sign in enumerate(signs, 1):
                        delta = coeff[r - 1] * coeff[r + 1] - coeff[r] ** 2
                        assert (1 if delta > 0 else -1 if delta < 0 else 0) == sign
                        totals['strict_sign_comparisons'] += 1
                totals['exact_coefficient_vectors'] += 1
            totals['patterns'] += 1
            totals['core_assignments_examined'] += examined
            totals['legal_budget_assignments'] += legal
            totals['profile_entries'] += R + 1
            cases.append({'signs': signs, 'R': R, 'd': d, 'W': W, 'p0': p0,
                          'N0': N, 'profile': maxima, 'histogram_bins': len(hist)})
    totals['literal_lift_graphs'] = literal_lift_check()
    print(json.dumps({'status': 'PASS', 'counts': dict(totals), 'cases': cases}, indent=2))


if __name__ == '__main__':
    main()
