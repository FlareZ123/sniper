#!/usr/bin/env python3
"""Exact integer diagnostics for the length-density theorem; no UD assumed."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb
from random import Random


def multi(v):
    z, s = 1, 0
    for a in v:
        z *= comb(s + a, a)
        s += a
    return z


def axis_bound(r, i):
    others = sum(r) - r[i]
    if others == 1:
        return Fraction(1), None
    h = max(0, (r[i] + others - 2) // (others - 1) - 1)
    v = list(r)
    v[i] += h
    return Fraction(multi(v), h + 1), h


def cap(r):
    return min(axis_bound(r, i)[0] for i in range(len(r)))


def envelope(x):
    # Water filling: add to a smallest currently unsaturated coordinate.
    v = [0] * len(x)
    row = [1]
    for _ in range(sum(x)):
        i = min((i for i in range(len(x)) if v[i] < x[i]), key=lambda i: v[i])
        v[i] += 1
        row.append(multi(v))
    return row


def literal_stock(c):
    """All coefficients of the free-prefix stock up to the last demand."""
    K = max((a + b for a, b in c), default=0)
    free = {(0, 0): 1}
    for k in range(1, K + 1):
        for a in range(k + 1):
            b = k - a
            f = free.get((a-1, b), 0) + free.get((a, b-1), 0) - c[a, b]
            assert f >= 0, (a, b, f, c)
            free[a, b] = f
    return free


def weight(c):
    w = Counter()
    for (a, b), n in c.items():
        if n:
            w[a+b] += n * (1 << a)
    return w


def long_construct(c, m, r, s):
    """Exact two-lane histogram construction. Includes cumulative bursts."""
    assert m * (1 << (s-1)) <= cap((r, s))
    L = r+s+1+(m-1).bit_length()
    w = Counter()
    high = Counter()
    nh = nl = 0
    for (a, b), n in c.items():
        assert min(a, b) >= 1 and a+b >= L
        if a >= r+s:
            t = max(0, s-b)
            high[a-1-t, b+t] += n*(1 << t)
            nh += n
        else:
            w[a+b-1] += n*(1 << a)
            nl += n
    low = Counter()
    for k, z in w.items():
        assert z % 2 == 0 and z < 1 << k
        for a in range(1, z.bit_length()):
            if (z >> a) & 1:
                low[a, k-a] += 1
    literal_stock(low)
    literal_stock(high)
    out = Counter({(a, b+1): n for (a, b), n in low.items()})
    out.update({(a+1, b): n for (a, b), n in high.items()})
    assert weight(out) == weight(c)
    assert sum(out.values()) <= nl+(1 << (s-1))*nh
    assert all(min(a,b) >= 1 for a,b in out)
    return out


def main():
    envelope_checks = 0
    brute_checks = 0
    for q, limit in [(2, 35), (3, 10), (4, 5)]:
        for x in product(range(limit+1), repeat=q):
            E = envelope(x)
            assert all(a <= b for a, b in zip(E, E[1:]))
            if sum(t>0 for t in x) >= 2:
                parents = [envelope(x[:i]+(x[i]-1,)+x[i+1:]) for i in range(q) if x[i]]
                assert sum(E) <= sum(map(sum, parents))
            if max(x) <= 5:
                brute = [0]*(sum(x)+1)
                for v in product(*(range(y+1) for y in x)):
                    brute[sum(v)] = max(brute[sum(v)], multi(v))
                assert E == brute
                brute_checks += 1
            envelope_checks += 1
    cap_checks = 0
    sharp_checks = 0
    for q, rlim, xlim in [(2, 12, 24), (3, 5, 6), (4, 3, 3)]:
        for r in product(range(1,rlim+1), repeat=q):
            C = cap(r)
            for i in range(q):
                c, h = axis_bound(r, i)
                for hh in range(60):
                    v = list(r); v[i] += hh
                    assert Fraction(multi(v),hh+1) >= c
                if h is not None:
                    v = list(r); v[i] += h
                    assert Fraction(multi(v),h+1) == c
            for x in product(range(xlim+1), repeat=q):
                assert C*sum(envelope(x)) <= multi(tuple(a+b for a,b in zip(r,x)))
                cap_checks += 1
            if q==2:
                m = C.numerator//C.denominator+1
                assert m <= multi(r)
                for i in range(q):
                    c,h = axis_bound(r,i)
                    if c != C: continue
                    if h is None: h = max(r)+1
                    v=list(r); v[i]+=h
                    assert m*(h+1)>multi(v)
                    sharp_checks+=1
                    break
    rng=Random(117)
    random_checks=0
    for _ in range(500):
        m=rng.randint(2,12)
        r,s=m,2
        if rng.randrange(2):
            s=r=rng.randint(2,8)
            m=max(1,int(cap((r,s)))//(1<<(s-1)))
        L=r+s+1+(m-1).bit_length()
        c=Counter(); count=0
        for k in range(L,L+rng.randint(2,24)):
            n=rng.randrange(min(50,m*(k-L+1)-count)+1)
            count+=n
            for _ in range(n):
                a=rng.randrange(1,k)
                c[a,k-a]+=1
        long_construct(c,m,r,s)
        random_checks+=1
    print('PASS',envelope_checks,'envelopes,',brute_checks,'brute maxima,',cap_checks,'capacity cells,',sharp_checks,'binary sharpness cases,',random_checks,'two-lane profiles')


if __name__ == '__main__':
    main()
