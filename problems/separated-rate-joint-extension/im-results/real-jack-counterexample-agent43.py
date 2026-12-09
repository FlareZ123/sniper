#!/usr/bin/env python3
"""Exact certificate of a negative real-zonal coefficient in dimension 4.
No external packages, numerical quadrature, or floating point comparisons.
"""
from fractions import Fraction as Q
from collections import Counter, defaultdict
from math import factorial
from functools import lru_cache

D = 4
K = 16
N = D * K

def parts(n, k, maxp):
    """All nonincreasing length-k nonnegative tuples of sum n, first <= maxp."""
    if k == 1:
        if n <= maxp:
            yield (n,)
        return
    for p in range((n + k - 1) // k, min(n, maxp) + 1):
        for r in parts(n - p, k - 1, p):
            yield (p,) + r

@lru_cache(None)
def orb(p):
    o = factorial(len(p))
    for c in Counter(p).values():
        o //= factorial(c)
    return o

def off(p):
    """All off-diagonal monomial coefficients of the Jack alpha=2 eigenoperator."""
    cnt = Counter(p)
    out = defaultdict(int)
    o = orb(p)
    for r, nr in cnt.items():
        for s, ns in cnt.items():
            if r <= s + 1:
                continue
            q = list(p)
            q.remove(r)
            q.remove(s)
            assert o * nr * ns % 2 == 0
            ngroup = o * nr * ns // 2
            for j in range(1, r - s):
                v = tuple(sorted(q + [r - j, s + j], reverse=True))
                assert v < p
                assert all(sum(v[:i]) <= sum(p[:i]) for i in range(1, D + 1))
                out[v] += ngroup * (r - s)
    for v, val in out.items():
        assert val % orb(v) == 0
    return {v: val // orb(v) for v, val in out.items()}

def eig(p):
    return sum(x * (x - 1 + D - i) for i, x in enumerate(p, 1))

def functional():
    ps = sorted(parts(N, D, N))
    assert len(ps) == 2280 and len(set(ps)) == 2280
    pmin = (K,) * D
    assert ps[0] == pmin
    e0 = eig(pmin)
    l = {pmin: Q(1)}
    for p in ps[1:]:
        assert eig(p) > e0
        l[p] = -sum(c * l[v] for v, c in off(p).items()) / Q(eig(p) - e0)
    return l

def coeffs():
    a, t = Q(999, 1000), Q(11, 5)
    assert a < 1
    h = t + a
    p, q = h / (t + 1), h / (t + 2)
    s1 = s2 = Q(0)
    p1 = p2 = Q(1)
    v = []
    for _ in range(N + 1):
        s1 += p1
        s2 += p2
        p1 *= p
        p2 *= q
        v.append(Q(4, 7) * s1 + Q(6, 7) * (t + 1) / (t + 2) * s2)
    return v

def main():
    l, v = functional(), coeffs()
    val = sum(c * v[p[0]] * v[p[1]] * v[p[2]] * v[p[3]]
              for p, c in l.items())
    assert -Q(2, 10**6) < val < -Q(1, 10**6), val
    print("PASS: 2280 partitions; coefficient of (16,16,16,16) lies in (-2e-6,-1e-6).")
    print("Exact rational:", val)

if __name__ == "__main__":
    main()
