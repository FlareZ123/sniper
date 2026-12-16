"""Exact independent kernel test of the spectral-flux three-pole theorem.
Python 3 + NumPy; integer object arithmetic, no approximate eigenvalues.
"""
from itertools import product, combinations_with_replacement
from collections import defaultdict
import numpy as np


def flux(h):
    n = 2*h+2
    labels = range(-h, h+1)
    m = lambda x: (2*h-x) % (2*h+1)-h
    Q = np.zeros((n, n), dtype=object)
    Q[0, 1] = Q[n-1, n-2] = 3
    for i in range(1, n-1):
        Q[i, i-1] = 1 if i % 2 else 2
        Q[i, i+1] = 3-Q[i, i-1]
    weights = np.array([1]+[3]*(n-2)+[1], dtype=object)
    F = np.zeros((2*h+1, 2*h+1, h+1), dtype=object)
    P = np.eye(n, dtype=object)
    for ell in range(1, 2*h+2):
        P = P @ Q
        if ell % 2 == 0:
            continue
        K = 3*P // weights[None, :]
        assert np.array_equal(K, K.T)
        for x, y in product(labels, repeat=2):
            F[x+h, y+h, ell//2] = (K[2*abs(x), 2*h+1-2*abs(m(y))]
                                       - K[2*abs(y), 2*h+1-2*abs(m(x))])
    return F


def local_rows(h):
    return [(0, 0, 0)]+[tuple(r if i == j else -r for i in range(3))
                         for r in range(1, h+1) for j in range(3)]


def charge(row, h):
    if min(row) >= 0:
        return sum(row)
    j = next(i for i, x in enumerate(row) if x >= 0)
    return (row[j]+min(row)) % (3*h+1)


def expected(a, b, h):
    if min(a) >= 0 and min(b) >= 0:
        return any(x == y for x, y in zip(a, b))
    if min(a) >= 0:
        a, b = b, a
    j = next(i for i, x in enumerate(a) if x >= 0)
    r = -min(a)
    d = a[j]-r
    if min(b) >= 0:
        v = tuple((d if i == j else 0) if d >= 0
                  else (h+d+1 if i == j else h) for i in range(3))
        return b == v
    k = next(i for i, x in enumerate(b) if x >= 0)
    s = -min(b)
    assert d == b[k]-s
    return j == k or r == s or d in (0, -1)


def check(h):
    F = flux(h)
    m = lambda x: (2*h-x) % (2*h+1)-h
    labels = range(-h, h+1)
    f = {(x,y):tuple(F[x+h,y+h]) for x,y in product(labels,repeat=2)}
    for x,y in product(labels,repeat=2):
        assert f[x,y] == tuple(-v for v in f[y,x])
        assert f[x,y] == tuple(-v for v in f[m(x),m(y)])
        assert any(f[x,y]) == (x != y)
    # The first nonzero kernel entry for (0,k) is at odd length 2k-1.
    for k in range(1,h+1):
        assert not any(f[0,k][:k-1]) and f[0,k][k-1] != 0
    def compatible(a,b):
        x,y,z = [f[p,q] for p,q in zip(a,b)]
        return not any(i+j+k for i,j,k in zip(x,y,z))
    rows = local_rows(h)
    for a,b in product(rows,repeat=2):
        assert compatible(a,b)
    groups = defaultdict(list)
    for row in product(range(h+1),repeat=3):
        groups[charge(row,h)].append(row)
    for p,r,j in product(range(h+1),range(1,h+1),range(3)):
        row=tuple(p if i==j else -r for i in range(3))
        groups[charge(row,h)].append(row)
    checked = 0
    for rs in groups.values():
        for a,b in combinations_with_replacement(rs,2):
            got = compatible(a,b)
            want = expected(a,b,h)
            assert got == want,(h,a,b,got,want)
            checked += 1
    return checked


if __name__ == '__main__':
    total=0
    for h in range(1,13):
        n=check(h)
        total+=n
        print(f'h={h}: {n} charge-compatible unordered pairs passed',flush=True)
    print(f'PASS: {total} three-port pair tests',flush=True)
