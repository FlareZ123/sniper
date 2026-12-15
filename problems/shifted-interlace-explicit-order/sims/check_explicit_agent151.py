#!/usr/bin/env python3
"""Exact certificate for the 2459-vertex shifted interlace valley.
No external dependencies. See ../README.md for the graph/proof bridge.
"""
from collections import Counter
from functools import lru_cache
from math import comb
from fractions import Fraction


@lru_cache(None)
def transitions(b, r, t):
    """t=0 alternating, t=1 nonalternating. Each list totals 2**b.
    Tuples: (number of covectors, new dimension, rank, type, extra nullity).
    """
    up, cut = [], []
    def add(a, n, B, R, T, Z=0):
        if n:
            assert n > 0 and 0 <= R <= B
            assert (T == 1 and R > 0) or (T == 0 and R % 2 == 0)
            a.append((n, B, R, T, Z))
    outside = 2**b - 2**r
    add(up, outside, b, r+1, 1)
    add(cut, outside, b-1, r, t)
    if t == 0:
        add(up, 1, b, r, 0)
        add(up, 2**r-1, b, r, 1)
        add(cut, 1, b, r, 0, 1)
        add(cut, 2**r-1, b-1, r-2, 0)
    else:
        half, odd = 2**(r-1), r % 2
        add(up, 1, b, r-odd, 0)
        add(up, half-odd, b, r-1, 1)
        add(up, half-(1-odd), b, r, 1)
        add(cut, 1, b, r, 1, 1)
        add(cut, 1, b-1, r-1 if odd else r-2, 0)
        add(cut, half-odd, b-1, r-1, 1)
        add(cut, half-1-(1-odd), b-1, r-2, 1)
    assert sum(x[0] for x in up) == sum(x[0] for x in cut) == 2**b
    return tuple(up), tuple(cut)


def masked_coefficients(m, n, K=6):
    """First K integer coefficients, with common denominator 2**N.
    N=mn+2m+2n+1 is the order of the auxiliary masked graph.
    """
    states = [(b,r,t) for b in range(n+1) for r in range(b+1)
              for t in (0,1) if (t == 0 and r % 2 == 0) or (t == 1 and r > 0)]
    p = {s:[int(k == s[0]-s[1]) for k in range(K)] for s in states}
    for a in range(1, m+1):
        q = {}
        for b,r,t in states:
            state = (b,r,t)
            v = [x << (b+1) for x in p[state]]
            up, cut = transitions(*state)
            for c,B,R,T,Z in up+cut:
                scale = c << ((a-1)*(b-B))
                for k in range(Z,K):
                    v[k] += scale*p[B,R,T][k-Z]
            q[state] = v
        p = q
    z = [0]*K
    for b in range(n+1):
        for r in range(b+1):
            scale = (comb(n,b)*comb(b,r)) << ((m+1)*(n-b))
            for k in range(K):
                z[k] += scale*p[b,r,int(r>0)][k]
    return [z[k]+(z[k-1] if k else 0) for k in range(K)]


def rank(rows):
    basis = {}
    for row in rows:
        while row:
            p = row.bit_length()-1
            if p not in basis:
                basis[p] = row
                break
            row ^= basis[p]
    return len(basis)


def form_type(rows):
    return rank(rows), int(any((row >> i) & 1 for i,row in enumerate(rows)))


def restrict(rows, u):
    b = len(rows)
    p = u.bit_length()-1
    basis = [(1 << j) ^ (((u >> j) & 1) << p) for j in range(b) if j != p]
    out = []
    for v in basis:
        w = 0
        for i in range(b):
            if v >> i & 1:
                w ^= rows[i]
        out.append(sum(((w & z).bit_count() & 1) << j for j,z in enumerate(basis)))
    return out


def test_transitions():
    cases = 0
    for b in range(5):
        pairs = [(i,j) for i in range(b) for j in range(i,b)]
        for mask in range(1 << len(pairs)):
            W = [0]*b
            for k,(i,j) in enumerate(pairs):
                if mask >> k & 1:
                    W[i] ^= 1 << j
                    if i != j: W[j] ^= 1 << i
            r,t = form_type(W)
            actual_up,actual_cut = Counter(),Counter()
            for u in range(1 << b):
                M = [row ^ (u if u >> i & 1 else 0) for i,row in enumerate(W)]
                R,T = form_type(M)
                actual_up[b,R,T,0] += 1
                if u:
                    R,T = form_type(restrict(W,u))
                    actual_cut[b-1,R,T,0] += 1
                else: actual_cut[b,r,t,1] += 1
            for actual, expected in zip((actual_up,actual_cut),transitions(b,r,t)):
                want = Counter()
                for c,B,R,T,Z in expected: want[B,R,T,Z] += c
                assert actual == want, (W,actual,want)
            cases += 1
    print('symmetric-form transitions exhaustive cases:', cases)


def graph_rows(m,n,masked):
    v = m+n
    supports = [(1 << i) | (1 << (m+j)) for i in range(m) for j in range(n)]
    if masked:
        supports += [1 << i for i in range(v)] + [0]
    rows = [0]*(v+len(supports))
    all_clique = ((1 << len(supports))-1) << v
    for j,s in enumerate(supports):
        k = v+j
        rows[k] = s | (all_clique ^ (1 << k))
        for i in range(v):
            if s >> i & 1: rows[i] |= 1 << k
    return rows


def brute_coefficients(rows):
    out = [0]*(len(rows)+1)
    for S in range(1 << len(rows)):
        r = rank(row & S for i,row in enumerate(rows) if S >> i & 1)
        out[S.bit_count()-r] += 1
    return out


def test_small_graphs():
    for m,n in ((0,0),(1,1),(1,2),(2,1),(2,2),(2,3)):
        rows = graph_rows(m,n,True)
        brute = brute_coefficients(rows)
        got = masked_coefficients(m,n,len(brute))
        assert got == brute, (m,n,got,brute)
        unmasked = brute_coefficients(graph_rows(m,n,False))
        for T in range(1 << (m+n)):
            if T & ((1 << m)-1) == (1 << m)-1: continue
            if T >> m == (1 << n)-1: continue
            def conditional(rows):
                h = len(rows)-m-n
                out = [0]*(len(rows)+1)
                for U in range(1 << h):
                    S = T | (U << (m+n))
                    r = rank(row & S for i,row in enumerate(rows) if S >> i & 1)
                    out[S.bit_count()-r] += 1
                return out
            c0=conditional(graph_rows(m,n,False)); c1=conditional(rows)
            assert [z << (m+n+1) for z in c0]+[0]*(len(c1)-len(c0)) == c1
        assert sum(unmasked)==1 << (m*n+m+n)
    print('small literal graph checks: PASS')


def certificate(m=81,n=29):
    N = m*n+2*m+2*n+1
    c = masked_coefficients(m,n,6)
    err = (1 << (N+1-m)) + (1 << (N+1-n))
    d1,d2 = c[3]-c[4],c[5]-c[4]
    assert min(d1,d2)>err
    for k in (3,4,5):
        print('floor(10^12 masked p_%d) =' % k, (10**12*c[k]) >> N)
    for k,g in ((3,d1),(5,d2)):
        print('floor(10^12 certified unmasked (p_%d-p_4)) =' % k,
              (10**12*(g-err)) >> N)
    assert Fraction(d1-err,1<<N)>Fraction(103,10**6)
    assert Fraction(d2-err,1<<N)>Fraction(388,10**6)
    print('masked order:',N,'unmasked order:',m*n+m+n,'EXACT VALLEY PASS')


if __name__ == '__main__':
    test_transitions()
    test_small_graphs()
    certificate()
