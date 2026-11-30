#!/usr/bin/env python3
"""Exact certificate for the sharp 7/32 higher-exponent lift.

No third-party packages. Coordinate i is bit i in A and base-4 digit i in K.
Check all factor identities for d=3,4 (not a probabilistic test); then census
exterior conjugacy classes using generators of P. The manuscript proves all d.
"""
import collections
import itertools


def verify(d):
    assert d >= 3
    h = 1 << d
    V = range(2*h)
    Q = range(h)
    U = [q for q in Q if q & 1]
    W = [q for q in Q if not (q & 1)]
    basis = [1 << i for i in range(d)]
    cross = {(0, 1): 7, (0, 2): 4, (1, 2): 7}

    def product(q, r):
        ans = q & r  # a*a=a; append ordinary coordinatewise factors
        for (i, j), val in cross.items():
            if ((q >> i & 1) & (r >> j & 1)) ^ ((q >> j & 1) & (r >> i & 1)):
                ans ^= val
        return ans

    def b(q):
        ans = 0
        for (i, j), val in cross.items():
            if (q >> i & 1) and (q >> j & 1):
                ans ^= val
        return ans

    def lam(t):
        return (t & 1) ^ (t >> d)

    def embed(a):
        return sum((a >> i & 1) << (2*i) for i in range(d))

    def reduce(k):
        return sum((k >> (2*i) & 1) << i for i in range(d))

    def add(*ks):
        return sum((sum(k >> (2*i) & 3 for k in ks) % 4) << (2*i) for i in range(d))

    def neg(k):
        return sum((-(k >> (2*i) & 3) % 4) << (2*i) for i in range(d))

    def rho(t, k):
        a = reduce(k)
        return add(k, 2*embed(product(t & (h-1), a) ^ (a if lam(t) else 0)))

    def factor(t, u):
        if not lam(t):
            return 0
        q, r = t & (h-1), u & (h-1)
        return add(embed(r), 2*embed(product(q, r) ^ b(r)))

    factors = [[factor(t, u) for u in V] for t in V]
    for t, u in itertools.product(V, repeat=2):
        for k in [embed(a) for a in basis]:
            assert rho(t, rho(u, k)) == rho(t ^ u, k)
    for t, u, v in itertools.product(V, repeat=3):
        assert add(factors[t][u], factors[t ^ u][v]) == add(rho(t, factors[u][v]), factors[t][u ^ v])
    assert all(factors[0][t] == factors[t][0] == 0 for t in V)

    def mul(a, b):
        k, t = a
        l, u = b
        return add(k, rho(t, l), factors[t][u]), t ^ u

    def inv(a):
        k, t = a
        return rho(t, neg(add(k, factors[t][t]))), t

    def conjugate(a, p):
        return mul(mul(inv(p), a), p)

    K = range(h*h)
    P = [(k, q) for k in K for q in Q]
    x = (0, h)
    assert mul(x, x) == (0, 0)
    F = sum(mul(p, x) == mul(x, p) for p in P)
    assert F == h
    Y = {(k, q | h) for k in K for q in Q if mul((k, q | h), (k, q | h)) == (0, 0)}
    Ysize = len(Y)
    gens = [(embed(a), 0) for a in basis] + [(0, a) for a in basis]
    counts = collections.Counter()
    sizes = collections.defaultdict(list)
    while Y:
        y = Y.pop()
        orbit = [y]
        for z in orbit:
            for p in gens:
                z2 = conjugate(z, p)
                if z2 in Y:
                    Y.remove(z2)
                    orbit.append(z2)
        q = y[1] & (h-1)
        counts[q] += 1
        sizes[q].append(len(orbit))
    N = sum(counts.values())
    assert counts[0] == 1
    assert all(counts[q] == (h//4 if (q & 7) == 1 else h//2) for q in U)
    assert all(counts[q] == 0 for q in W if q)
    assert N == 1 + 7*h*h//32
    print(f'd={d}, |P|={len(P)}, F={F}, exterior involutions={Ysize}, N={N}, cocycle triples={(2*h)**3}')
    print('  class counts:', sorted(counts.items()))
    print('  orbit size census:', sorted(collections.Counter(s for ss in sizes.values() for s in ss).items()))

if __name__ == '__main__':
    verify(3)
    verify(4)
