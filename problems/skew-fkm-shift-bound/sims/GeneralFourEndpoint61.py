#!/usr/bin/env python3
"""Exploratory exact endpoint test for equal-row skew diagrams.

A negative full-polynomial endpoint coordinate disproves bounded-shift
membership even over the reals. Nonnegative coordinates are not claimed
to establish integer membership. This is separate from the proved
central-singleton family.
"""
from itertools import permutations
from math import factorial, prod

PERMS = [(p, (-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1, 4)))
         for p in permutations(range(4))]


def endpoints(m, overlaps):
    la = [0]*4
    mu = [0]*4
    la[3] = m
    for i in range(2, -1, -1):
        mu[i] = la[i+1]-overlaps[i]
        la[i] = mu[i]+m
    return la, mu


def height(m, overlaps):
    la, mu = endpoints(m, overlaps)
    dp = {}
    for i in range(4):
        for j in range(mu[i]+1, la[i]+1):
            dp[i, j] = 1+max(dp.get((i-1, j), 0), dp.get((i, j-1), 0))
    return max(dp.values())


def polynomial(m, overlaps, t, s0=-1, s1=1):
    la, mu = endpoints(m, overlaps)
    fac = [factorial(i) for i in range(4*m+1)]
    out = [0]*(4*m+1)
    for p, sign in PERMS:
        bs = [la[i]-mu[p[i]]-i+p[i] for i in range(4)]
        if min(bs)<0:
            continue
        assert sum(bs) == 4*m
        den = prod(fac[b] for b in bs)
        assert fac[4*m] % den == 0
        f = [sign*(fac[4*m]//den)]
        for i in range(4):
            for h in range(i-p[i], la[i]-mu[p[i]]):
                g = [0]*(len(f)+1)
                a, b = t+h*s0, h*s1
                for j, c in enumerate(f):
                    g[j] += a*c
                    g[j+1] += b*c
                f = g
        assert len(f) == 4*m+1
        out = [a+b for a, b in zip(out, f)]
    return out


if __name__ == '__main__':
    import argparse, time
    ap = argparse.ArgumentParser()
    ap.add_argument('--lo', type=int, default=4)
    ap.add_argument('--hi', type=int, default=12)
    a = ap.parse_args()
    start = time.time()
    good = 0
    bad = []
    for m in range(a.lo, a.hi+1):
        for x in range(1, m+1):
            for k in range(2, m+1):
                for z in range(x, m+1):
                    width = 4*m-x-k-z
                    h = height(m, (x, k, z))
                    cap = max(width, h-1)
                    f = polynomial(m, (x, k, z), cap)
                    if min(f) < 0:
                        bad.append((m, x, k, z, width, h, cap, next(i for i,c in enumerate(f) if c<0)))
                        print('COUNTEREXAMPLE', bad[-1], flush=True)
                    else:
                        good += 1
        print('m',m,'nonnegative',good,'negative',len(bad),'seconds',round(time.time()-start,2),flush=True)
    print('FINAL',good,bad,flush=True)
