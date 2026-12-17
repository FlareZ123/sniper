#!/usr/bin/env python3
"""Exact weak-order table for six permutation weights with equal parity sums.
No bound on the real weights is assumed: ranks 0..5 describe every weak order.
"""
from itertools import combinations_with_replacement
from collections import Counter

LOW = {0: 9, 4: 4, 6: 3, 7: 2, 8: 1, 9: 0}
triples = list(combinations_with_replacement(range(6), 3))
counts = Counter()
mins = {}
for E in triples:
    for O in triples:
        cuts = [sum(x > j for x in E) - sum(x > j for x in O)
                for j in range(5)]
        if any(cuts) and not (min(cuts) < 0 < max(cuts)):
            continue
        r = sum(x != y for x in E for y in O)
        low = sum(all(E[i] <= O[k] for k in range(3) if k != j)
                  and all(O[j] <= E[k] for k in range(3) if k != i)
                  for i in range(3) for j in range(3))
        assert r in LOW and low >= LOW[r], (E, O, cuts, r, low)
        counts[r] += 1
        mins[r] = min(mins.get(r, 9), low)
assert mins == LOW
print('feasible rank patterns:', sum(counts.values()))
for r in sorted(LOW):
    print(f'r={r}: patterns={counts[r]}, min low={mins[r]}')
