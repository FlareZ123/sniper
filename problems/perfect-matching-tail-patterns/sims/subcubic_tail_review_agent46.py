#!/usr/bin/env python3
"""Independent literal-state checks for the subcubic tail-pattern companion.

No author code or recorded output is imported. This program tests the new
comb-deletion bound and the switch-path maximum directly, not by tree DP.
"""
from collections import Counter
from itertools import product
import json


def comb_census(m):
    # Spine labels0..m-1; pendant labelsm..2m-1.
    arrows = [(i + 1, i) for i in range(m - 1)] + [(m + i, i) for i in range(m)]
    counts = Counter()
    states = 0
    for st in product(range(3), repeat=2 * m):
        states += 1
        if any(st[a] == 1 and st[b] == 2 for a, b in arrows):
            continue
        deleted = sum(1 << i for i, x in enumerate(st) if x == 0)
        counts[deleted, 0] += 1   # Unrestricted attachment, preferred/empty core.
        if st[0] != 1:
            counts[deleted, 1] += 1  # Core is nonpreferred minus.
    assert counts[0, 0] == (1 << (m + 1)) - 1
    assert counts[0, 1] == 1
    comparisons = 0
    for deleted in range(1 << (2 * m)):
        b = (deleted & ((1 << m) - 1)).bit_count()
        upper = 1 << (m + b + 1)
        assert counts[deleted, 0] <= upper
        assert counts[deleted, 1] <= counts[deleted, 0]
        comparisons += 2
    return states, comparisons


def switch_core(signs):
    R = len(signs) + 1
    C, H = 4 * R * R, 20 * R * R
    g = [0, 0]
    for s in signs:
        g.append(2 * g[-1] - g[-2] + s)
    weights = [H] * R
    preferences = [1] * R
    arrows = []
    for j in range(1, R):
        left, middle, right = len(weights), len(weights) + 1, len(weights) + 2
        v_left = C if j == 1 else C // 2
        v_right = C // 2
        wl = v_left if j == 1 else v_left // 2
        wr = v_right if j == R - 1 else v_right // 2
        weights.extend([wl, C // 2 + g[j + 1] - g[j], wr])
        preferences.extend([2, 2, 2])
        arrows.extend([(j - 1, left), (left, middle), (j, right), (right, middle)])
    d = len(weights)
    assert d == 4 * R - 3 and len(arrows) == d - 1
    indeg, outdeg = [0] * d, [0] * d
    for u, v in arrows:
        outdeg[u] += 1
        indeg[v] += 1
    for j, pref in enumerate(preferences):
        if pref == 1:
            indeg[j] += 1  # Incoming comb.
        else:
            outdeg[j] += 1  # Reversed outgoing comb.
    assert max(indeg) <= 2 and max(outdeg) <= 2
    expected = [H * R + C * r + g[r] for r in range(R + 1)]
    best = [-1] * (R + 1)
    examined, legal = 0, 0
    for st in product(range(3), repeat=d):
        examined += 1
        z = st.count(0)
        if z > R or any(st[u] == 1 and st[v] == 2 for u, v in arrows):
            continue
        legal += 1
        score = sum(w for w, x, pref in zip(weights, st, preferences) if x == 0 or x == pref)
        best[z] = max(best[z], score)
    assert best == expected, (signs, best, expected)
    assert [max(best[:r + 1]) for r in range(R + 1)] == expected
    W = sum(weights)
    assert W == 6 * C * R + g[R] and W <= 28 * R**3
    L = (2 * R - 1).bit_length()
    p = 32 * R * L
    N = d + 2 * p * W
    K = R - 1
    assert (1 << p) > N**(2 * K) * (1 << (4 * d + 2 * K))
    assert 2 * N <= 3592 * R**4 * L
    return {'signs': signs, 'R': R, 'd': d, 'W': W, 'p0': p, 'N0': N,
            'profile': best, 'assignments': examined, 'legal_budget_states': legal}


def main():
    totals = Counter()
    for m in range(1, 7):
        st, comparisons = comb_census(m)
        totals['comb_assignments'] += st
        totals['comb_deletion_comparisons'] += comparisons
        totals['comb_lengths'] += 1
    cases = []
    for K in range(1, 4):
        for signs in product((-1, 1), repeat=K):
            case = switch_core(signs)
            cases.append(case)
            totals['patterns'] += 1
            totals['core_assignments'] += case['assignments']
            totals['core_legal_budget_states'] += case['legal_budget_states']
            totals['profile_entries'] += len(case['profile'])
    print(json.dumps({'status': 'PASS', 'counts': dict(totals), 'cases': cases}, indent=2))


if __name__ == '__main__':
    main()
