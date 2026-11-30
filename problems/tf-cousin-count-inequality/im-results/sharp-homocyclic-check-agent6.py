#!/usr/bin/env python3
"""Finite independent checks for homocyclic extremizer classification.

No third-party dependencies. Analytic proof in the companion manuscript.
"""
from itertools import product, combinations
from collections import Counter


def parity(x):
    return x.bit_count() & 1


def evalmat(cols, x):
    a = 0
    for i, c in enumerate(cols):
        if x >> i & 1:
            a ^= c
    return a


def check_boolean_algebras():
    """Exhaust all commutative bilinear idempotent products through rank 3."""
    for d in range(1, 4):
        h = 1 << d
        pairs = list(combinations(range(d), 2))
        passed = Counter()
        for vals in product(range(h), repeat=len(pairs)):
            mult = [[0] * d for _ in range(d)]
            for i in range(d):
                mult[i][i] = 1 << i
            for (i, j), v in zip(pairs, vals):
                mult[i][j] = mult[j][i] = v
            L = [tuple(evalmat(tuple(mult[j]), q) for j in range(d))
                 for q in range(h)]
            assoc = all(evalmat(L[a], evalmat(L[b], c)) ==
                        evalmat(L[evalmat(L[a], b)], c)
                        for a in range(h) for b in range(h) for c in range(h))
            for ell in range(1, h):
                ok = True
                for q in range(h):
                    if not parity(ell & q):
                        continue
                    E = L[q]
                    image = {evalmat(E, v) for v in range(h)}
                    if any(evalmat(E, v) != v for v in image):
                        ok = False
                        break
                    if any(evalmat(L[r], v) not in image
                           for r in range(h) for v in image):
                        ok = False
                        break
                assert ok == assoc, (d, vals, ell, ok, assoc)
                if ok:
                    passed[ell] += 1
        expected = 1
        for i in range(d):
            expected *= h - (1 << i)
        for i in range(2, d + 1):
            expected //= i
        assert all(passed[ell] == expected for ell in range(1, h))
        print('boolean algebra rank', d, 'products', h**len(pairs),
              'accepted per ell', expected, flush=True)


def quadratic_tables(d):
    h = 1 << d
    masks = [1 << i for i in range(d)]
    masks += [(1 << i) | (1 << j) for i, j in combinations(range(d), 2)]
    mon = [sum(1 << t for t, m in enumerate(masks) if q & m == m)
           for q in range(h)]
    return [tuple(parity(c & v) for v in mon) for c in range(1 << len(masks))]


def good_delta(delta, ell, u):
    h = len(delta)
    W = [r for r in range(h) if not parity(ell & r)]
    for q in range(h):
        if not parity(ell & q):
            continue
        if parity(u & q):
            if delta[q]:
                return False
        elif any(delta[q ^ r] ^ delta[q] ^ delta[r] !=
                 (parity(u & r) & delta[q]) for r in W):
            return False
    return True


def check_quadratics():
    for d in range(1, 5):
        h = 1 << d
        tables = quadratic_tables(d)
        cases = 0
        for ell in range(1, h):
            for u in range(1, h):
                actual = {delta for delta in tables if good_delta(delta, ell, u)}
                expected = {tuple((1 ^ parity(u & q)) & parity(lam & q)
                                  for q in range(h)) for lam in range(h)}
                assert actual == expected, (d, ell, u)
                cases += len(tables)
        print('scalar quadratics rank', d, 'conditions checked', cases,
              'acceptable per (ell,u)', h//2, flush=True)


def group_test(d, e, ell, ds=None, cs=None, expected=True):
    """Fiber product of cyclic and dihedral factors, possibly central-twisted."""
    h = 1 << d
    m = 1 << (e + 1)
    top = 1 << e
    ksize = 1 << e
    zero = (0,) * d
    ident = (0, zero)
    pairs = list(combinations(range(d), 2))
    if ds is None:
        ds = zero
    if cs is None:
        cs = (0,) * len(pairs)
    # Central 2-cocycle from basis squares and commutator coefficients.
    tau = []
    for q in range(h):
        row = []
        for r in range(h):
            z = 0
            for i in range(d):
                if q >> i & r >> i & 1:
                    z ^= ds[i]
            for (i, j), v in zip(pairs, cs):
                if q >> j & r >> i & 1:
                    z ^= v
            row.append(z)
        tau.append(row)
    signs = [tuple(-1 if parity(ell & q) ^ (q >> i & 1) else 1
                   for i in range(d)) for q in range(h)]
    def mul(g, z):
        q, a = g
        r, b = z
        c = tau[q][r]
        return (q ^ r, tuple((a[i] + signs[q][i] * b[i] +
                              (top if c >> i & 1 else 0)) % m
                             for i in range(d)))
    def sigma(g):
        q, a = g
        return q, tuple(-v % m for v in a)
    def inv(g):
        q, a = g
        c = tau[q][q]
        return q, tuple(-signs[q][i] * (a[i] + (top if c >> i & 1 else 0)) % m
                        for i in range(d))
    def section(q):
        # t maps (ell,u)=(1,0), s=t*p maps (0,1), p maps (1,1).
        return q, tuple((-1 if signs[q][i] == -1 else 1) % m
                        if q >> i & 1 else 0 for i in range(d))
    gens = [(0, tuple(2 if i == j else 0 for i in range(d))) for j in range(d)]
    gens += [section(1 << j) for j in range(d)]
    conjs = [(inv(sigma(g)), g) for g in gens]
    allg = [(q, tuple((q >> i & 1) + 2 * a[i] for i in range(d)))
            for q in range(h) for a in product(range(ksize), repeat=d)]
    F = sum(sigma(g) == g for g in allg)
    assert F == h
    Y = {g for g in allg if mul(sigma(g), g) == ident}
    seen = set()
    count = Counter()
    for g in Y:
        if g in seen:
            continue
        count[g[0]] += 1
        stack = [g]
        seen.add(g)
        while stack:
            y = stack.pop()
            for a, b in conjs:
                z = mul(mul(a, y), b)
                assert z in Y
                if z not in seen:
                    seen.add(z)
                    stack.append(z)
    eq = sum(count.values()) == 1 + h*h//4
    assert sum(count.values()) <= 1 + h*h//4
    assert eq == expected, (d, e, ell, ds, cs, count, expected)
    if eq:
        assert count[0] == 1
        assert all(count[q] == (h//2 if parity(ell & q) else 0)
                   for q in range(1, h))
    return len(allg), len(Y), sum(count.values())


def check_groups():
    cases = states = 0
    for d in range(1, 5):
        for e in range(2, 5 if d <= 3 else 4):
            for s in range(1, d + 1):
                ell = (1 << s) - 1
                n, _, _ = group_test(d, e, ell)
                cases += 1
                states += n
    print('untwisted families', cases, 'group elements', states, flush=True)
    cases = states = sharp = 0
    for d in range(1, 3):
        h = 1 << d
        pairs = list(combinations(range(d), 2))
        for e in (2, 3):
            for ell in range(1, h):
                for coeffs in product(range(h), repeat=d+len(pairs)):
                    ds, cs = coeffs[:d], coeffs[d:]
                    delta = []
                    for q in range(h):
                        v = 0
                        for i in range(d):
                            if q >> i & 1:
                                v ^= ds[i]
                        for (i, j), c in zip(pairs, cs):
                            if q >> i & q >> j & 1:
                                v ^= c
                        delta.append(v)
                    expected = all(good_delta(tuple(v >> i & 1 for v in delta),
                                              ell, 1 << i) for i in range(d))
                    n, _, _ = group_test(d, e, ell, ds, cs, expected)
                    cases += 1
                    states += n
                    sharp += expected
    print('all rank <=2 central twists', cases, 'elements', states,
          'sharp', sharp, flush=True)


if __name__ == '__main__':
    check_boolean_algebras()
    check_quadratics()
    check_groups()
