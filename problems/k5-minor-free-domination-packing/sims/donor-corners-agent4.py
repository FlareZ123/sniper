#!/usr/bin/env python3
"""Exact overinclusive corner check for the degree-five/six donor boundary lemma.
The large-degree inequality and the boundary-free classification are analytic.
"""
from itertools import combinations

EXPECTED = {5: (2, 0, 0, -1), 6: (1, -1, -1, -3)}

def check(d, q):
    count = 0
    maximum = -100
    for B0 in combinations(range(d), q):
        B = set(B0)
        for mask in range(1 << d):
            T = {i for i in range(d) if mask >> i & 1}
            t = len(T)
            p = sum((i + 1) % d in T for i in T)
            J = sum((i in B) + ((i + 2) % d in B)
                    for i in T if (i + 1) % d in T)
            v = sum(i not in T and i in B and (i+1) % d in B
                    for i in range(d))
            k = sum(i not in T and i not in B and (i+1) % d not in B
                    for i in range(d))
            deficit = 10 - 3*d + 2*t + v + k - 2*p + J - q
            maximum = max(maximum, deficit)
            count += 1
    assert maximum == EXPECTED[d][q], (d, q, maximum)
    if q:
        assert maximum <= 0
    return count, maximum

if __name__ == '__main__':
    total = 0
    for d, expect in EXPECTED.items():
        for q in range(4):
            count, maximum = check(d, q)
            total += count
            print(f'd={d} q={q}: {count} patterns, maximum={maximum}')
    print(f'PASS {total} corner patterns')
