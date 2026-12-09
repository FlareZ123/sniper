#!/usr/bin/env python3
"""New p=3 diagnostic, using Agent46's independent core census.

This checks a new scale and gap theorem, not the author p0 experiment.
"""
from itertools import product
from collections import Counter
import json
from tail_pattern_review_agent46 import census, coefficients


def main():
    totals = Counter()
    cases = []
    for K in range(1, 4):
        for signs in product((-1, 1), repeat=K):
            data, hist, maxima, examined, legal = census(signs)
            R, C, g, weights, _, _ = data
            gap = R * (R + 3) // 2
            leading = [1] * (R + 1)
            leading[1] = 2
            for r in range(R + 1):
                assert hist[r, maxima[r]] == leading[r]
                for (z, score), count in hist.items():
                    if z == r and score != maxima[r]:
                        assert score <= maxima[r] - gap
                        totals['nonmaximal_histogram_bins'] += 1
            vals = coefficients(hist, weights, 3, R)
            for r, value in enumerate(vals):
                scale = 1 << (3 * maxima[r])
                assert leading[r] * scale <= value
                assert 16 * value <= (16 * leading[r] + 1) * scale
                totals['sharp_coefficient_bounds'] += 2
            for r, sign in enumerate(signs, 1):
                delta = vals[r - 1] * vals[r + 1] - vals[r] ** 2
                assert (1 if delta > 0 else -1 if delta < 0 else 0) == sign
                totals['strict_signs'] += 1
            d, W = len(weights), sum(weights)
            N = d + 3 * W
            assert 2 * N <= 98 * R**3
            cases.append({'signs': signs, 'R': R, 'gap': gap, 'core_size': d,
                          'weight': W, 'tree_order': 2 * N,
                          'leading_multiplicities': leading,
                          'coefficient_bitlengths': [v.bit_length() for v in vals]})
            totals['patterns'] += 1
            totals['core_assignments_examined'] += examined
            totals['legal_budget_states'] += legal
    print(json.dumps({'status': 'PASS', 'scale': 3, 'counts': dict(totals),
                      'cases': cases}, indent=2))


if __name__ == '__main__':
    main()
