#!/usr/bin/env python3
"""Independent literal binary-word replay and exact coefficient checks."""
import collections, math, sys
rows = {}
for line in open(sys.argv[1]):
    n, a = line.split(':'); rows[int(n)] = tuple(map(int, a.split()))
assert set(rows) == set(range(29))
D = {'': [1]}
for n in range(1, 11):
    E = {}
    for w, a in D.items():
        for g in range(len(w)+1):
            v = w[:g]+'11'+w[g:]
            j = v.index('1'); b = v[:j]+'0'+v[j+1:]
            ell = int(j == g)
            c = E.setdefault(b, [0]*(n+1))
            for k, x in enumerate(a): c[k+ell] += x
    D = E
    got = tuple(sum(a[k] for a in D.values()) for k in range(n+1))
    assert got == rows[n], (n, got, rows[n])
for n, a in sorted(rows.items()):
    assert len(a) == n+1 and sum(a) == math.prod(range(1,2*n,2))
    if n:
        assert a[0] == 0 and a[1] == math.factorial(n-1)
        assert a[-1] == math.comb(2*n,n)//(n+1) and min(a[1:])>0
    for k in range(2,n):
        assert a[k]**2*math.comb(n,k-1)*math.comb(n,k+1) > a[k-1]*a[k+1]*math.comb(n,k)**2
    print(n, 'mode', a.index(max(a)), 'strict ULC PASS')
print('Literal binary recurrence n<=10; 29 exact rows; sums, extremes, strict ULC PASS')
