#!/usr/bin/env python3
"""Exact mod-2 equal-missing-block Schubert certificates; standard library only.

The general residue theorem is proved in the companion manuscript. This checker
uses two specializations: m a power of 2 (one square Schur target), and m=p+1
with p a power of 2 (one skew-Schur adjoint Adams reduction). It verifies literal
positive witnesses, and exhaustive negative cases only when explicitly listed.
"""
from functools import lru_cache
from itertools import permutations
from math import isqrt


@lru_cache(None)
def partitions(n, height, width):
    if n == 0:
        return ((),)
    if height <= 0 or width <= 0 or n > height * width:
        return ()
    return tuple((a,) + p
                 for a in range(min(n, width), (n + height - 1) // height - 1, -1)
                 for p in partitions(n - a, height - 1, a))


@lru_cache(None)
def horizontal(lam, d, k):
    """All nu in k-by-k with nu/lam a horizontal d-strip (Pieri)."""
    a = lam + (0,) * (k - len(lam))
    out = []
    def go(i, rem, b):
        if i == k:
            if rem == 0:
                out.append(tuple(x for x in b if x))
            return
        cap = k if i == 0 else a[i - 1]
        for j in range(min(cap - a[i], rem) + 1):
            go(i + 1, rem - j, b + (a[i] + j,))
    if d >= 0:
        go(0, d, ())
    return tuple(out)


@lru_cache(None)
def skew_jt(lam, mu, k):
    """Jacobi-Trudi determinant as a parity set of complete-function products."""
    n = len(lam)
    mu = mu + (0,) * (n - len(mu))
    if len(mu) != n or any(a < b for a, b in zip(lam, mu)):
        return frozenset()
    while n and lam[n-1] == mu[n-1] == 0:
        n -= 1
    out = set()
    for p in permutations(range(n)):
        a = tuple(sorted(lam[i] - mu[p[i]] - i + p[i] for i in range(n)))
        # h_d for d>k contributes no term inside the target rectangle.
        if any(x < 0 or x > k for x in a):
            continue
        a = tuple(x for x in a if x)
        out.symmetric_difference_update((a,))
    return frozenset(out)


@lru_cache(None)
def mult(lam, mu, k):
    out = set()
    for term in skew_jt(mu, (), k):
        cur = {lam}
        for d in term:
            nxt = set()
            for p in cur:
                nxt.symmetric_difference_update(horizontal(p, d, k))
            cur = nxt
        out.symmetric_difference_update(cur)
    return frozenset(out)


def square_lr(alphas, k):
    assert sum(map(sum, alphas)) == k*k
    cur = {()}
    for a in sorted(alphas, key=lambda x: (len(x), sum(x)), reverse=True):
        nxt = set()
        for p in cur:
            nxt.symmetric_difference_update(mult(p, a, k))
        cur = nxt
        if not cur:
            return 0
    return int((k,) * k in cur)


def counts(m, r):
    return tuple((r + m - 1 - a) // m for a in range(m))


def valid_power2(m, k, r, alphas):
    assert m >= 2 and m & (m-1) == 0 and k <= r <= m*k
    c = sorted((x for x in counts(m, r) if x), reverse=True)
    assert sorted(map(len, alphas), reverse=True) == c
    for a in alphas:
        assert a == tuple(sorted(a, reverse=True))
        assert len(a) <= min(a) <= max(a) <= k
    return square_lr(alphas, k)


def all_power2(m, k, r):
    c = tuple(sorted((x for x in counts(m, r) if x), reverse=True))
    delta = k*k - sum(x*x for x in c)
    if delta < 0 or max(c, default=0) > k:
        return
    def go(i, rem, last, cur):
        if i == len(c):
            if rem == 0:
                yield cur
            return
        d = c[i]
        for e in range(min(rem, d*(k-d)) + 1):
            for p in partitions(e, d, k-d):
                a = tuple(d+x for x in p + (0,)*(d-len(p)))
                # Coefficient symmetric in factors of equal residue group size.
                if i and d == c[i-1] and a < last:
                    continue
                yield from go(i+1, rem-e, a, cur+(a,))
    yield from go(0, delta, (), ())


def beta_quot(lam, L, p):
    a = lam + (0,) * (L - len(lam))
    groups = [[] for _ in range(p)]
    for i, x in enumerate(a):
        b = x + L - 1 - i
        groups[b % p].append(b // p)
    return tuple(tuple(b - len(g) + i + 1 for i, b in enumerate(g))
                 for g in groups)


@lru_cache(None)
def hcoef(t, k):
    if sum(t) != k*k:
        return 0
    cur = {()}
    for d in t:
        nxt = set()
        for a in cur:
            nxt.symmetric_difference_update(horizontal(a, d, k))
        cur = nxt
        if not cur:
            return 0
    return int((k,) * k in cur)


def pplus1_coeff(m, k, r, alpha):
    p = m - 1
    assert p >= 2 and p & (p-1) == 0 and k <= r <= m*k
    assert len(alpha) == r and alpha == tuple(sorted(alpha, reverse=True))
    assert r <= min(alpha) <= max(alpha) <= m*k and sum(alpha) == m*k*k
    a = beta_quot(alpha, r, p)
    b = beta_quot((k,)*k, r, p)
    if any(len(x) != len(y) for x, y in zip(a, b)):
        return 0
    terms = {()}
    for x, y in zip(a, b):
        nxt = set()
        for t in terms:
            for u in skew_jt(x, y, k):
                nxt.symmetric_difference_update((tuple(sorted(t+u, reverse=True)),))
        terms = nxt
        if not terms:
            return 0
    return sum(hcoef(t, k) for t in terms) % 2


POWER2 = [
    (8, 3, 8, ((1,),)*7 + ((2,),)),
    (8, 5, 13, ((2,2),)*4 + ((3,2),(1,),(1,),(2,))),
    (8, 7, 18, ((3,3,3),)*2 + ((2,2),)*3 + ((3,2),(4,2),(6,2))),
    (8, 9, 25, ((5,4,4,4),) + ((3,3,3),)*6 + ((4,3,3),)),
]
PPLUS1 = [
    (5, 3, 6, (15,)+(6,)*5),
    (5, 5, 11, (12,)*4+(11,)*7),
    (5, 7, 15, (31,19)+(15,)*13),
    (9, 3, 8, (13,)+(12,)*3+(8,)*4),
    (9, 5, 14, (32,20)+(15,)*5+(14,)*7),
    (9, 7, 20, (48,)+(24,)*3+(21,)+(20,)*15),
    (17, 3, 11, (29,)+(13,)*7+(11,)*3),
    (17, 5, 20, (32,)+(22,)*5+(21,)*3+(20,)*11),
]


def main():
    for m, k, r, alphas in POWER2:
        assert valid_power2(m, k, r, alphas) == 1
        print('PASS odd', m, k, r, 'complex corank', isqrt(m*k*k), flush=True)
    for m, k, r, alpha in PPLUS1:
        assert pplus1_coeff(m, k, r, alpha) == 1
        print('PASS odd', m, k, r, 'complex corank', isqrt(m*k*k), flush=True)
    for m, k, r, expected in [(8,5,14,0),(8,7,19,7)]:
        n = 0
        for alphas in all_power2(m, k, r):
            assert valid_power2(m, k, r, alphas) == 0
            n += 1
        assert n == expected
        print('PASS zero', m, k, r, 'tuple count', n, flush=True)
    m, k, r = 17,3,12
    n = 0
    for rho in partitions(m*k*k-r*r, r, m*k-r):
        alpha = tuple(r+x for x in rho+(0,)*(r-len(rho)))
        assert pplus1_coeff(m,k,r,alpha) == 0
        n += 1
    assert n == 30
    print('PASS zero', m,k,r,'partition count',n,flush=True)
    print('PASS 12 positive witnesses and 3 exhaustive zero tests')


if __name__ == '__main__':
    main()
