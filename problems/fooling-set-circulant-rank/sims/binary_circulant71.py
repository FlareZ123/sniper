#!/usr/bin/env python3
"""Exact integer witness generator/checker for the binary two-prime rank formulas.
No external libraries. Polynomial remainder checks every rational conductor.
These are regression checks; the proof in binary-circulant-ranks-agent71.md is all-parameter.
"""
from functools import lru_cache
from math import gcd, isqrt


def divisors(n):
    return sorted({d for k in range(1, isqrt(n) + 1) if n % k == 0 for d in (k, n // k)})


def phi(n):
    return sum(gcd(i, n) == 1 for i in range(1, n + 1))


def trim(a):
    while a and a[-1] == 0:
        a.pop()
    return a


def divrem(a, b):
    a = trim(list(a))
    assert b and b[-1] == 1
    c = [0] * max(0, len(a) - len(b) + 1)
    while len(a) >= len(b):
        i = len(a) - len(b)
        t = a[-1]
        c[i] = t
        for j, v in enumerate(b):
            a[i+j] -= t*v
        trim(a)
    return trim(c), a


@lru_cache(None)
def cyclotomic(n):
    a = [-1] + [0]*(n-1) + [1]
    for d in divisors(n)[:-1]:
        a, rem = divrem(a, cyclotomic(d))
        assert not rem
    assert len(a) == phi(n)+1
    return tuple(a)


def exact_support(n, support):
    a = [int(i in support) for i in range(n)]
    return tuple(d for d in divisors(n) if divrem(a, cyclotomic(d))[1])


def verify(n, support, expected, expected_strata=None):
    assert 0 in support
    assert all((-i) % n not in support for i in support if i)
    s = exact_support(n, support)
    assert sum(phi(d) for d in s) == expected, (n, expected, s)
    if expected_strata is not None:
        assert s == tuple(sorted(expected_strata)), (n, expected_strata, s)


def odd_axis(p, a, q, b):
    """P=p**a, Q=q**b, q odd; support precisely conductors {1,Q,PQ}."""
    assert a >= 1 and b >= 1 and p != q and q % 2 == 1
    P, Q = p**a, q**b
    U, V = P//p, Q//q
    cols = {0: (0, V)}
    rows = {(0, 0): 0}
    for v in range(1, V):
        w = (-v) % V
        if v < w:
            y0, y1 = v, v+V
            cols[v] = (y0, y1)
            cols[w] = ((-y1) % Q, (-y0) % Q)
            for u in range(U):
                rows[u, v] = u
                rows[(-u) % U, w] = (-u) % P
    for u in range(1, U):
        w = (-u) % U
        if u < w:
            rows[u, 0] = u
            rows[w, 0] = next(w+k*U for k in range(p) if w+k*U != (-u) % P)
        elif u == w:
            assert (-u) % P != u
            rows[u, 0] = u
    n = P*Q
    support = set()
    for d in range(n):
        x, y = d % P, d % Q
        u, v = x % U, y % V
        if y == cols[v][0 if x == rows[u, v] else 1]:
            support.add(d)
    return support


def formula(p, a, q, b):
    P, Q = p**a, q**b
    if q == 2:
        return formula(q, b, p, a)
    wP, wQ = P-P//p, Q-Q//q
    if p == 2:
        return wP*wQ+1+min(wQ, wP*(Q//q))
    return wP*wQ+1+min(wP,wQ)


def main():
    cases = 0
    for p in (2,3,5,7,11,13):
        for a in range(1,5):
            n = p**a
            if n > 800:
                continue
            verify(n, set(range(n//p)), phi(n)+1, (1,n))
            cases += 1
    for p in (2,3,5,7,11,13):
        for q in (3,5,7,11,13):
            if p==q:
                continue
            for a in range(1,5):
                for b in range(1,4):
                    P,Q = p**a,q**b
                    n=P*Q
                    if n > 1000:
                        continue
                    s = odd_axis(p,a,q,b)
                    verify(n,s,phi(n)+phi(Q)+1,(1,Q,n))
                    cases += 1
                    if p==2 and P//2 <= q-1:
                        minimizer=set(range(n//2))
                    elif p!=2 and phi(P)<phi(Q):
                        minimizer=odd_axis(q,b,p,a)
                    else:
                        minimizer=s
                    verify(n,minimizer,formula(p,a,q,b))
                    cases += 1
    print(f"BINARY CIRCULANT EXACT WITNESS PASS: {cases} cases")

if __name__ == '__main__':
    main()
