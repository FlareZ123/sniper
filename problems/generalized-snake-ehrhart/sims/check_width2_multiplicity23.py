#!/usr/bin/env python3
"""Exact positivity certificate for two-chain boards with one chain <= 5.
No external libraries. Every step is integer/rational arithmetic.
"""
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import comb, factorial, prod


def paths(a, l=0, r=0):
    if l == a and r == a:
        yield ((l, r),)
    else:
        if r < a:
            for p in paths(a, l, r+1):
                yield ((l, r),) + p
        if l < r:
            for p in paths(a, l+1, r):
                yield ((l, r),) + p


def compositions(n, k):
    if k == 1:
        yield (n,)
    else:
        for i in range(n+1):
            for t in compositions(n-i, k-1):
                yield (i,) + t


@lru_cache(None)
def match(a, cols):
    # h_k: increasing matchings in prefix rows and columns.
    K = min(a, len(cols))
    d = [[1]+[0]*K for _ in range(a+1)]
    for l, r in cols:
        old = d
        d = [[1]+[0]*K for _ in range(a+1)]
        for i in range(1, a+1):
            for k in range(1, K+1):
                d[i][k] = (d[i-1][k] + old[i][k] - old[i-1][k]
                           + (old[i-1][k-1] if l <= i-1 < r else 0))
    return tuple(d[-1])


@lru_cache(None)
def newton(a, cols):
    m = len(cols)
    if m == 0:
        return 0
    assert m <= a
    return comb(a-1, m-1)*sum((-1)**k*factorial(k)*factorial(a-k)*v
                              for k, v in enumerate(match(a, cols)))


@lru_cache(None)
def binpol(n):
    p = [1]
    for i in range(n):
        q = [0]*(len(p)+1)
        for j, c in enumerate(p):
            q[j] -= i*c
            q[j+1] += c
        p = q
    return tuple((i, Fraction(c, factorial(n))) for i, c in enumerate(p) if c)


@lru_cache(None)
def templates(a, k):
    ans = []
    for n in range(1, a+1):
        for M in compositions(n, k):
            inds = tuple(i for i, x in enumerate(M) for _ in range(x))
            terms = []
            for T in product(*(binpol(x) for x in M)):
                c = factorial(a)*prod(t[1] for t in T)
                assert c.denominator == 1
                terms.append((tuple(t[0] for t in T), int(c)))
            ans.append((inds, terms))
    return ans


def polynomial(a, types):
    """Integer coefficient map of a! * S_a(x)."""
    cs = defaultdict(int)
    for inds, terms in templates(a, len(types)):
        C = newton(a, tuple(types[i] for i in inds))
        if C:
            for e, v in terms:
                cs[e] += C*v
    return {e: v for e, v in cs.items() if v}


def certify(co):
    """Express 2*co as sum of nonnegative monomials and AM-GM triples.
    Greedy search is not assumed correct: check the resulting identity.
    """
    gr = defaultdict(dict)
    for e, c in co.items():
        gr[sum(e)][e] = 2*c
    certificate = []
    for cs in gr.values():
        neg = [e for e, c in cs.items() if c < 0]
        pos = [e for e, c in cs.items() if c > 0]
        candidates = {e: [] for e in neg}
        for a in neg:
            for b in pos:
                if any(x > 2*y for x, y in zip(b, a)):
                    continue
                g = tuple(2*y-x for x, y in zip(b, a))
                if b < g and cs.get(g, 0) > 0:
                    candidates[a].append((b, g))
        c = cs.copy()
        for a in sorted(neg, key=lambda a: len(candidates[a])):
            for b, g in sorted(candidates[a], key=lambda t: -min(c[t[0]], c[t[1]])):
                q = min(c[b], c[g], -c[a]//2)
                if q > 0:
                    c[b] -= q
                    c[g] -= q
                    c[a] += 2*q
                    certificate.append((a, b, g, q))
            if c[a] < 0:
                return None
    # Replay from scratch; this is the only mathematical acceptance test.
    residual = defaultdict(int, {e: 2*c for e, c in co.items()})
    for a, b, g, q in certificate:
        assert q > 0 and b != g
        assert all(x >= 0 for e in (a,b,g) for x in e)
        assert all(x+y == 2*z for x,y,z in zip(b,g,a))
        residual[b] -= q
        residual[g] -= q
        residual[a] += 2*q
    assert all(c >= 0 for c in residual.values())
    return certificate


def main():
    total = triples = 0
    for a in range(1,6):
        count = terms = 0
        for path in paths(a):
            # Empty columns never enter a matching; put all in one type.
            types = tuple(dict.fromkeys((0,0) if l==r else (l,r) for l,r in path))
            cert = certify(polynomial(a, types))
            assert cert is not None, (a, path)
            count += 1
            terms += len(cert)
        assert count == comb(2*a,a)//(a+1)
        print(a, count, terms, flush=True)
        total += count
        triples += terms
    assert (total, triples) == (64, 756)
    print('PASS: all 64 paths, 756 exact AM-GM triples')


if __name__ == '__main__':
    main()
