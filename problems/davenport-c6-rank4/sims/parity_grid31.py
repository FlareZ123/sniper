#!/usr/bin/env python3
"""Exact certificates for the nine-position parity-grid obstruction."""
from itertools import product
from math import prod

P = 5
MU = (3, 3, 2, 1)
MONS = tuple(a for a in product(range(P), repeat=3) if sum(a) in (0, 1, 2, 3, 5))
REPS = ((1, 2, 3), (1, 3, 2), (2, 2, 2), (2, 3, 1))

def grid(v, mu=MU):
    """Point -> one actual even-subset count tuple."""
    out = {}
    for t in product(*(range(n + 1) for n in mu)):
        if sum(t) % 2 == 0:
            x = tuple((t[i] + (t[3] * v[i] if v is not None else 0)) % P for i in range(3))
            out.setdefault(x, t)
    return out

def centered(x, v, mu=MU):
    return tuple((x[i] - 3 * (mu[i] + (v[i] if v is not None else 0))) % P for i in range(3))

def monomial(x, a):
    return prod(pow(z, k, P) for z, k in zip(x, a)) % P

def solve(a, b):
    """One solution of A w = b over F5, or None, using exact elimination."""
    n = len(a[0]); m = len(a)
    a = [[*r, x] for r, x in zip(a, b)]
    pivots = []
    for j in range(n):
        k = len(pivots)
        i = next((i for i in range(k, m) if a[i][j]), None)
        if i is None:
            continue
        a[i], a[k] = a[k], a[i]
        v = pow(a[k][j], -1, P)
        a[k] = [(x*v) % P for x in a[k]]
        for i in range(m):
            if i != k and a[i][j]:
                v = a[i][j]
                a[i] = [(x-v*y) % P for x,y in zip(a[i],a[k])]
        pivots.append(j)
        if len(pivots) == m:
            break
    if any(not any(row[:-1]) and row[-1] for row in a):
        return None
    w = [0]*n
    for k,j in enumerate(pivots):
        w[j] = a[k][-1]
    return w

def certificate(v, mu=MU):
    counts = grid(v, mu)
    points = sorted(counts)
    rows = [[monomial(centered(x, v, mu), a) for x in points] for a in MONS]
    delta = [int(x == (0,0,0)) for x in points]
    weights = solve(rows + [delta], [0]*len(rows) + [1])
    if weights is None:
        return None
    cert = [(counts[x], w) for x,w in zip(points, weights) if w]
    verify(v, cert, mu)
    return cert

def verify(v, cert, mu=MU):
    def point(t):
        assert len(t) == len(mu) and all(0 <= k <= n for k,n in zip(t,mu)) and sum(t)%2==0
        return tuple((t[i]+(t[3]*v[i] if v is not None else 0))%P for i in range(3))
    xs = [(point(t),w) for t,w in cert]
    assert sum(w for x,w in xs if x == (0,0,0))%P == 1
    assert all(sum(w*monomial(centered(x,v,mu),a) for x,w in xs)%P==0 for a in MONS)

def main():
    for v in REPS:
        cert = certificate(v)
        assert cert is not None
        print(v, len(grid(v)), len(cert), cert)
    all_v = {v for v in product(range(1,5), repeat=3) if sum(v)%5==1}
    old = {(3,4,4),(4,3,4),(4,4,3),(1,1,4)}
    excluded = set(REPS)|{(b,a,c) for a,b,c in REPS}
    assert all_v-old-excluded == {(1,4,1),(4,1,1)}
    for v in excluded:
        assert certificate(v) is not None
    for v in all_v-old-excluded:
        assert certificate(v) is None
    for mu in ((4,3,2),(3,3,3)):
        assert certificate(None,mu) is None
    print('PASS: 38 allowed centered monomials; seven of nine residual nonbasis vectors excluded; basis profiles and final swapped pair not excluded by this test.')

if __name__ == '__main__':
    main()
