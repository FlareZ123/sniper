#!/usr/bin/env python3
"""Independent forward projection and popcount-prefix checks."""
from fractions import Fraction

def edge_table(n):
    E = [0]
    for i in range(1 << n):
        E.append(E[-1] + i.bit_count())
    return E

E = [edge_table(n) for n in range(8)]
F = [{1: 0}]
for n in range(1, 8):
    m = 1 << (n - 1)
    for a in range(m + 1):
        for b in range(m + 1):
            assert E[n][a+b] >= E[n-1][a] + E[n-1][b] + min(a,b)
    D = {}
    for p, fp in F[-1].items():
        for t in range(1, p + 1):
            s = p + t
            v = min(E[n][s], fp + E[n-1][t] + t)
            D[s] = max(v, D.get(s, -1))
    F.append(D)
for n, expected_t, expected_b in [(6,10,7),(7,21,19)]:
    N, d = 1 << n, (1 << (n-1))-1
    cheap = [s for s in range(1, N//2+1) if n*s-2*E[n][s] <= d]
    t = max(cheap)
    full = [s for s in cheap if s in F[n] and n*s-2*F[n][s] <= d]
    b = max(full)
    assert t == expected_t and b == expected_b and 3*t < N
    print(f'Q{n}: t={t}; full-span witness sizes={full}')
    print('full-span edge bounds:', [(s,F[n][s]) for s in full])
    if n == 6:
        assert full == [7] and F[n][7] == 6
        assert 1+n+n*(n-1)//2-b == 15
        assert Fraction(N,7) < 16
    else:
        assert all(Fraction(F[n][s]//n,s) <= Fraction(5,19) for s in full)
        print('max dimension density:', max(Fraction(F[n][s]//n,s) for s in full))
        assert 1+n+n*(n-1)//2-b == 10
        assert 1+n+n*(n-1)//2+4*(n-2)-6-b == 24
        assert all(p+1 > Fraction(5,19)*(65+p) for p in range(24,d+1))
        assert all(p+1 > Fraction(65+p,8) for p in range(10,d+1))
print('All exact arithmetic checks passed.')
