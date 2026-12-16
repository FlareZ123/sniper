"""Exact recurrence diagnostic; optional numerical integration (mpmath)."""
from collections import Counter
from functools import lru_cache
import math
import random


def next_states(c, h, r):
    for i, j in enumerate(c):
        a = i >= h
        d = list(c)
        if j == 1:
            del d[i]
        else:
            d[i] -= 1
        if a:
            d.append(r)
        hh = i + (j > 1)
        assert d and 0 <= hh < len(d)
        yield tuple(d), hh


@lru_cache(None)
def suffix(c, h, r, m):
    return sum(suffix(d, hh, r, m - 1) for d, hh in next_states(c, h, r)) if m else 1


def ordered_count(r, n):
    if n == 1:
        return 1
    start = ((r - 1, r), 1) if r > 1 else ((1,), 0)
    return suffix(*start, r, n - 1)


def literal_counts(r, nmax):
    out = [0] * (nmax + 1)
    def walk(a, asc, freq):
        out[len(a)] += 1
        if len(a) == nmax:
            return
        for i in range(asc + 2):
            if freq[i] < r:
                freq[i] += 1
                walk(a + (i,), asc + (i > a[-1]), freq)
                freq[i] -= 1
    walk((0,), 0, Counter({0: 1}))
    return out


def residual(c, h, p):
    r = len(p) - 1
    w = [0.0] + [math.exp(p[j-1] - p[j]) for j in range(1, r+1)]
    W = sum(w[j] for j in c)
    g = math.exp(-p[-1] * sum(w[j] for j in c[:h]) / W)
    v = 0.0
    for i, (d, hh) in enumerate(next_states(c, h, r)):
        gp = math.exp(-p[-1] * sum(w[j] for j in d[:hh]) / sum(w[j] for j in d))
        v += w[c[i]] * math.exp(p[-1] * (i >= h)) * gp / g
    q = p[-1]
    return v - W * (math.expm1(q)/q if q else 1.)


def main():
    for r in range(1, 6):
        expected = literal_counts(r, 9)
        got = [ordered_count(r, n) for n in range(1, 10)]
        assert got == expected[1:], (r, got, expected)
        print('r=', r, 'exact counts:', got)
    rng = random.Random(20261203)
    maxerr = 0.
    for r in range(2, 9):
        for n in [1,2,5,20,100,500]:
            for k in range(16):
                c = tuple(rng.randrange(1,r+1) for _ in range(n))
                h = rng.randrange(n)
                p = [0.] + sorted(rng.random()*2 for _ in range(r))
                err = abs(residual(c,h,p))
                maxerr = max(maxerr,err)
                # Conservative finite-box sanity check, not a proof.
                assert err < 40, (r,n,err)
    print('672 sampled residuals, max absolute error:', maxerr)
    try:
        import mpmath as mp
    except ImportError:
        return
    mp.mp.dps = 35
    for r in range(2, 17):
        def integrand(x):
            P = sum(x**j/mp.factorial(j) for j in range(1,r+1))
            return mp.log1p(P)/P if P else mp.mpf(1)
        tau = mp.quad(integrand,[0,1,r,mp.inf])
        if r == 2:
            assert abs(tau-3*mp.pi**2/8) < mp.mpf('1e-30')
        ratio = (tau-mp.pi**2/6) * 2**(r+2)/(r+1)
        print(r,mp.nstr(tau,16),mp.nstr(1/tau,16),mp.nstr(ratio,10))


if __name__ == '__main__':
    main()
