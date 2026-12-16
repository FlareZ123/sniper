#!/usr/bin/env python3
"""Independent, field-size-independent binary five-plane witness checker."""
from itertools import product
import sys

# Finite GF(2^m) or F2[X] (modulus 0). Polynomial coefficient bit masks.
def rem(x, f):
    if f:
        while x.bit_length() >= f.bit_length():
            x ^= f << (x.bit_length() - f.bit_length())
    return x

def mul(x, y, f):
    z = 0
    while y:
        if y & 1:
            z ^= x
        x <<= 1
        y >>= 1
    return rem(z, f)

def gcd(x, y):
    while y:
        x, y = y, rem(x, y)
    return x

def irreducible(f):
    m = f.bit_length() - 1
    x = 2
    for i in range(1, m + 1):
        x = mul(x, x, f)
        if i <= m // 2 and gcd(x ^ 2, f) != 1:
            return False
    return x == 2

def span(*vectors):
    basis = []
    for x in vectors:
        for b in basis:
            x = min(x, x ^ b)
        if x:
            basis.append(x)
            basis.sort(reverse=True)
    return tuple(basis)

def elements(basis):
    out = [0]
    for b in basis:
        out += [x ^ b for x in out]
    return out

def orientations(P):
    a, b = P
    return [(b, a), (a, b), (a, a ^ b)]  # numerator, denominator

def verify(P, f):
    assert f == 0 or irreducible(f)
    A, C, D, E, H = P
    def m(x, y): return mul(x, y, f)
    def scale(B, z): return span(*(m(z, b) for b in B))
    def pair(y, x): return span(*(m(y, b) for b in A), *(m(x, b) for b in C))
    def contains(B, Q):
        a, b = Q
        S = set(elements(scale(B, a)))
        return any(m(b, v) in S for v in elements(B)[1:])
    for i in range(5):
        assert len(span(*P[i])) == 2
        for j in range(i):
            assert not contains(P[j], P[i])
    counts = dict(total=0, both=0, inside=0, pair_meet=0, disjoint=0)
    def emit(B):
        assert len(B) == 5
        counts['total'] += 1
        assert not contains(B, H), ('FAIL', B)
    def meet(B, Q):
        for p, q in orientations(Q):
            T = scale(B, q)
            for v in elements(B)[1:]:
                yield span(*T, m(p, v))
    def finish(B, Q):
        assert len(B) == 4 and not contains(B, Q)
        for W in meet(B, Q):
            emit(W)
    ae, ce = elements(A), elements(C)
    # First two planes meet: normalize a shared nonzero point.
    for x, y in product(ae[1:], ce[1:]):
        B = pair(y, x)
        assert len(B) == 3
        for R in meet(B, D):
            counts['pair_meet'] += 1
            assert len(R) == 4
            finish(R, E)
        r, s = E[1], E[0]
        for c0, c1 in product(elements(D), repeat=2):
            if not (c0 or c1): continue
            z = m(r, c0) ^ m(s, c1)
            assert z
            for b0, b1 in product(elements(B), repeat=2):
                x = m(s, b1) ^ m(r, b0)
                if not x or not (m(z, b0) ^ m(x, c0)): continue
                W = span(*scale(B, z), *(m(x, d) for d in D))
                if len(W) == 5:
                    counts['disjoint'] += 1
                    emit(W)
    # First pair disjoint; a third or fourth plane is contained in its span.
    for Q, R in [(D, E), (E, D)]:
        p, q = Q[1], Q[0]
        xs = [m(q, b) ^ m(p, v) for b, v in product(ae, repeat=2) if b or v]
        ys = [m(q, b) ^ m(p, v) for b, v in product(ce, repeat=2) if b or v]
        assert all(xs) and all(ys)
        for x, y in product(xs, ys):
            B = pair(y, x)
            if len(B) == 4:
                assert contains(B, Q)
                counts['inside'] += 1
                finish(B, R)
    # First pair disjoint; both other planes meet in a line and extend by one.
    for (p, q), (r, s) in product(orientations(D), orientations(E)):
        qs, ps, rq = m(q, s), m(p, s), m(r, q)
        def triples(L):
            return [(m(qs, b) ^ m(ps, v) ^ m(rq, w), v, w)
                    for b, v, w in product(L, repeat=3) if b or v or w]
        xs, ys = triples(ae), triples(ce)
        assert all(x for x, _, _ in xs) and all(y for y, _, _ in ys)
        for (x, va, wa), (y, vc, wc) in product(xs, ys):
            B = pair(y, x)
            if len(B) != 4: continue
            v, w = m(y, va) ^ m(x, vc), m(y, wa) ^ m(x, wc)
            if not v or not w: continue
            W = span(*scale(B, q), m(p, v))
            if len(W) == 5:
                counts['both'] += 1
                emit(W)
    print('PASS', f, P, counts, flush=True)

if __name__ == '__main__':
    if len(sys.argv) > 1:
        f, *a = map(lambda x: int(x, 0), sys.argv[1:])
        assert len(a) == 10
        verify(list(zip(a[::2], a[1::2])), f)
    else:
        verify([(1,2),(1,4),(6,11),(23,107),(109,288)], 974683)
        verify([(1,2),(1,4),(6,11),(1,107),(47,275)], 0)
