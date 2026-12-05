#!/usr/bin/env python3
"""Exact prime-field tests for the rank-three projected Segre lemma.
No external dependencies. The analytic proof works for every prime power.
"""
from itertools import product, combinations
from math import prod


def normal(v, q):
    a = next((x for x in v if x), 0)
    if not a:
        return None
    inv = pow(a, -1, q)
    return tuple(x * inv % q for x in v)


def points(r, q):
    return [v for v in product(range(q), repeat=r) if next((x for x in v if x), 0) == 1]


def quotient(v, r, q):
    w = list(v)
    a = w[0]
    for i in range(3):
        w[i * (r + 1)] = (w[i * (r + 1)] - a) % q
    return normal(w[1:], q)


def add(a, b, t, q):
    return normal(tuple((x + t * y) % q for x, y in zip(a, b)), q)


def check(r, q):
    ps = points(r, q)
    factors = {}
    for a, b in product(ps, repeat=2):
        p = quotient(tuple(x*y % q for x in a for y in b), r, q)
        assert p is not None and p not in factors
        factors[p] = (a, b)
    mixed = set()
    pairs = 0
    for a, b in combinations(factors, 2):
        aa, ab = factors[a]
        ba, bb = factors[b]
        extra = [c for t in range(1, q) if (c := add(a, b, t, q)) in factors]
        if aa == ba or ab == bb:
            assert len(extra) == q-1
        else:
            assert len(extra) <= 1
            if extra:
                mixed.add(frozenset((a, b, extra[0])))
        pairs += 1
    expected = prod(q**3 - q**i for i in range(3)) // (6 * (q-1)**3)
    assert len(mixed) == expected, (len(mixed), expected)
    extension_tests = 0
    if q == 2:
        for line in mixed:
            for d in factors.keys() - line:
                assert not all(add(d, x, 1, q) in factors for x in line)
                extension_tests += 1
    print(f'q={q} r={r}: {len(factors)} points; {pairs} pairs; {len(mixed)} trisecants; {extension_tests} binary extensions PASS', flush=True)


def rank(mat, q):
    a = [list(row) for row in mat]
    k = 0
    for j in range(len(a[0])):
        p = next((i for i in range(k, len(a)) if a[i][j]), None)
        if p is None:
            continue
        a[k], a[p] = a[p], a[k]
        inv = pow(a[k][j], -1, q)
        a[k] = [x*inv % q for x in a[k]]
        for i in range(k+1,len(a)):
            c = a[i][j]
            a[i] = [(x-c*y)%q for x,y in zip(a[i],a[k])]
        k += 1
        if k == len(a):
            break
    return k


def gaussian(n, k, q):
    if not 0 <= k <= n:
        return 0
    return prod(q**(n-i)-1 for i in range(k)) // prod(q**(k-i)-1 for i in range(k))


def histograms(q):
    r = 3
    for a in range(2):
        hist = [0]*4
        for m in product(range(q), repeat=8):
            v = m + ((a-m[0]-m[4]) % q,)
            t = r-rank([v[i:i+r] for i in range(0,9,r)], q)
            hist[t] += 1
        for j in range(4):
            lhs = sum(gaussian(t,j,q)*hist[t] for t in range(j,4))
            c = gaussian(0,j-3,q)
            rhs = c*q**(r*(r-j))*(a==0)
            if gaussian(r,j,q) != c:
                rhs += (gaussian(r,j,q)-c)*q**(r*(r-j)-1)
            assert lhs == rhs
        print(f'q={q} r=3 tag={a}: nullities {hist} PASS', flush=True)


if __name__ == '__main__':
    for q,r in [(2,3),(2,4),(2,5),(3,3),(5,3)]:
        check(r,q)
    for q in (2,3):
        histograms(q)
