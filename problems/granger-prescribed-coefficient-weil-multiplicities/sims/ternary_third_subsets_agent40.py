#!/usr/bin/env python3
"""Exact finite diagnostic for the characteristic-three third-trace companion.
Requires NumPy; run with no arguments for extension degrees 1 through 6.
This verifies normalized spectral coefficients, not a census of extension degrees.
"""
from collections import defaultdict
import sys
import numpy as np


def digits(x, r):
    return [(x // 3**i) % 3 for i in range(r)]


def encode(a):
    return sum(int(x) * 3**i for i, x in enumerate(a))


def remainder(a, b):
    a = a[:]
    n = len(b) - 1
    for j in range(len(a) - 1, n - 1, -1):
        c = a[j] % 3
        if c:
            for i in range(n + 1):
                a[j - n + i] = (a[j - n + i] - c * b[i]) % 3
    return a[:n]


def irreducible(r):
    if r == 1:
        return [0, 1]
    for a in range(1, 3**r):
        p = digits(a, r) + [1]
        if p[0] and all(any(remainder(p, digits(b, j) + [1]))
                        for j in range(1, r // 2 + 1) for b in range(3**j)):
            return p
    raise AssertionError('no irreducible polynomial')


def field(r):
    q, p = 3**r, irreducible(r)
    ds = np.array([digits(x, r) for x in range(q)])
    pw = 3**np.arange(r)
    add = ((ds[:, None, :] + ds[None, :, :]) % 3) @ pw
    mul = np.zeros((q, q), dtype=np.int64)
    for i in range(r):
        for j in range(r):
            v = (encode(remainder([0] * (i + j) + [1], p))
                 if i + j >= r else 3**(i + j))
            term = np.array([0, v, add[v, v]])[ds[:, i, None] * ds[None, :, j] % 3]
            mul = add[mul, term]
    xs = np.arange(q)
    sq = mul[xs, xs]
    cube = mul[sq, xs]
    tr, x = xs.copy(), xs.copy()
    for _ in range(r - 1):
        x = cube[x]
        tr = add[tr, x]
    assert np.all(tr < 3) and np.all(cube[np.arange(3)] == np.arange(3))
    # Any refinement with the required cocycle differs from the canonical Witt
    # refinement by an additive character; the tested group sums are unchanged.
    f = np.zeros(q, dtype=np.int64)
    for x in range(1, q):
        e = 3**next(i for i in range(r) if ds[x, i])
        y = x - e
        f[x] = (f[y] + tr[e] + 3 * tr[add[mul[sq[y], e], mul[y, sq[e]]]]) % 9
    assert np.all(f % 3 == tr)
    assert np.all((f[add] - f[:, None] - f[None, :] -
                   3 * tr[add[mul[sq[:, None], xs], mul[xs[:, None], sq]]]) % 9 == 0)
    return q, p, add, mul, sq, cube, tr, f


def reduce9(h):
    """Z[zeta_9] coordinates using zeta^6=-1-zeta^3."""
    return h[..., :6] - np.concatenate([h[..., 6:9], h[..., 6:9]], axis=-1)


def product(a, b):
    h = np.zeros(9, dtype=np.int64)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            h[(i + j) % 9] += x * y
    return reduce9(h)


def run(r):
    q, p, add, mul, sq, cube, tr, f = field(r)
    xs, cs = np.arange(q), np.arange(1, q)
    psi = tr[mul]
    ah = np.array([np.bincount((f + 3 * psi[g]) % 9, minlength=9) for g in xs])
    ar = reduce9(ah)
    groups = defaultdict(list)
    for g, v in enumerate(ar):
        groups[tuple(v)].append(g)
    for gs in groups.values():
        g = gs[0]
        assert len(set(tr[gs])) == 1
        norm = product(product(ar[g], ar[add[g, 1]]), ar[add[g, 2]])
        assert np.all(norm[1:] == 0) and norm[0] % 3**r == 0 and norm[0] % 3**(r+1) != 0
    assert np.all(reduce9(ah[:, [0,8,7,6,5,4,3,2,1]]) == ar)
    good_frob = np.zeros(q, dtype=bool)
    x = xs.copy()
    for _ in range(1, r):
        x = cube[x]
        good_frob |= (x == add[xs, 1]) | (x == add[xs, 2])
    neg = add[xs, xs]
    pair_good = np.ones(q, dtype=bool)
    for gs in groups.values():
        vals = ar[add[np.array(gs)[:, None], neg[None, :]]].sum(axis=0)
        pair_good &= np.all(vals[:, 1:] == 0, axis=1)
    eta = np.where(np.isin(cs, sq), 1, -1)
    inv = np.array([np.where(mul[c] == 1)[0][0] for c in cs])
    counts = []
    for e2 in (0, 1):
        full_good = np.ones(q, dtype=bool)
        for gs in groups.values():
            gh = np.array([(psi[gs][:, cs] == j).sum(axis=0) for j in range(3)]).T
            base = (-f[cs] + 3 * e2 * tr[inv]) % 9
            H = np.zeros((q, 9), dtype=np.int64)
            for j in range(3):
                exp = (base[None, :] + 3 * (psi[:, cs] - j)) % 9
                for k in range(9):
                    H[:, k] += np.sum((exp == k) * (eta * gh[:, j])[None, :], axis=1)
            R = reduce9(H)
            full_good &= np.all(R[:, [1, 2, 4, 5]] == 0, axis=1)
        assert np.all(full_good[good_frob])
        if r <= 6:
            assert np.array_equal(full_good, good_frob)
        counts.append(int(full_good.sum()))
    assert np.all(pair_good[good_frob])
    if r <= 6:
        assert np.array_equal(pair_good, good_frob)
    print(f'r={r} q={q} modulus={p} A_groups={len(groups)} '
          f'Frob_good={int(good_frob.sum())} pair_good={int(pair_good.sum())} '
          f'full_good_e0={counts[0]} full_good_e_nonzero={counts[1]} PASS', flush=True)


if __name__ == '__main__':
    for r in map(int, sys.argv[1:] or range(1, 7)):
        run(r)
