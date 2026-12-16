#!/usr/bin/env python3
"""Exact A32 two-stage bridge reduction; does not certify polynomial positivity."""
from collections import Counter
from fractions import Fraction as Q
from math import comb
import json

WORDS = '''1 1000 1001 00001 00101 10100 10101 10110
001001 010001 010101 0000101 0010101 0101001
00101001 01000101 10100001 10101000 10110000 11000001 11001000'''.split()


def stock_rows():
    demands = Counter((len(w), w.count('1')) for w in WORDS)
    rows = [[1]]
    for m in range(1, 10):
        prev = rows[-1]
        row = [(prev[j] if j < m else 0)
               + (prev[j-1] if j else 0) - demands[m, j]
               for j in range(m+1)]
        rows.append(row)
    negative = []
    for m in range(1, 10):
        for j, z in enumerate(rows[m]):
            g = Q(z, comb(m, j))
            if g < 0:
                negative.append((m, j, str(g)))
                continue
            assert g >= Q(1, 14) * Q(m-j, m), (m, j, g)
    assert negative == [(8, 3, '-1/56')]
    assert rows[9][4] / Q(comb(9, 4)) == Q(1, 14) * Q(5, 9)
    assert Q(1, 14) * Q(5, 8) + Q(1, 56) == Q(1, 16)
    return rows


def polynomial(N):
    assert 8 <= N <= 16
    terms = [(8, [N, 0, 0, 0, 0]), (8, [0, 0, N, 0, 0])]
    for e in (0, 1):
        for i in range(6):
            j = N-8-e-i
            if not 0 <= j <= 3:
                continue
            exponents = [(5-i)*(N-1), (3-j)*(N-1),
                         i*(N-2), j*(N-2), e*(N-1)]
            assert sum(exponents) == (7+e)*N
            assert (5-i)+(3-j)+2*i+2*j+e == N
            terms.append((-392*comb(5, i)*comb(3, j), exponents))
    assert max(map(lambda t: sum(t[1]), terms)) <= 128
    return {'N': N, 'variables': ['z1', 'z2', 'z3', 'z4', 'c'],
            'constraints': ['sum(z_i**N, i=1..4)=1', 'c**N=z3**N+z4**N',
                            'all variables nonnegative'],
            'terms': terms,
            'positivity_status': 'NOT CERTIFIED'}


if __name__ == '__main__':
    rows = stock_rows()
    print(json.dumps({'stock_background': 'exact 1/14 comparison PASS',
                      'negative_event_deficit': '1/16',
                      'polynomials': [polynomial(N) for N in range(8, 17)]},
                     indent=2))
