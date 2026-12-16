"""Exact skew-conference fourth-minor distribution diagnostic, Python 3."""
from itertools import combinations
from fractions import Fraction as F
from math import comb

def conference(n):
    C = [[0, -1], [1, 0]]
    while len(C) < n:
        m = len(C)
        C = [[C[i][j] if i < m and j < m
              else C[i][j-m] - (i == j-m) if i < m
              else C[i-m][j] + (i-m == j) if j < m
              else -C[i-m][j-m] for j in range(2*m)] for i in range(2*m)]
    assert len(C) == n
    return C

for n in (4, 8, 16, 32, 64):
    C = conference(n)
    assert all(C[i][j] == -C[j][i] and
               (C[i][j] == 0 if i == j else abs(C[i][j]) == 1)
               for i in range(n) for j in range(n))
    assert all(sum(C[i][k]*C[j][k] for k in range(n)) ==
               ((n-1) if i == j else 0) for i in range(n) for j in range(n))
    counts = {1: 0, 9: 0}
    for i, j, k, l in combinations(range(n), 4):
        pf = C[i][j]*C[k][l] - C[i][k]*C[j][l] + C[i][l]*C[j][k]
        counts[pf*pf] += 1
    assert F(counts[9], comb(n, 4)) == F(n, 4*(n-3))
    r = n//2
    c2 = F(1, n-1)
    D1 = 1 - 6*c2 + c2*c2
    D9 = D1 + 8*c2*c2
    assert F(counts[1]*D1+counts[9]*D9, comb(n, 4)) == F((n-4)*(n-6),(n-1)*(n-3))
    for k in (1, 2, 3):
        d = (F(1), F(1), 1-c2, 1-3*c2)[k]
        assert d*comb(n, k) == 2**k*(comb(r, k) if r >= k else 0)
    if n >= 8:
        assert 0 < D1 < D9 and 0 < counts[9] < comb(n, 4)
    print(n, counts, 'PASS')
