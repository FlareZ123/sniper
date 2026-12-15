#!/usr/bin/env python3
"""Independent exact literal oracle for age and within-side pair gauges.
No external packages. All transfer and projection comparisons use Fractions.
"""
from fractions import Fraction as F
from itertools import permutations
from collections import defaultdict
from random import Random
from math import prod


def projection(q, K, O):
    m = tuple(sorted(q))
    a = tuple(q.index(x) for x in m)
    return m, tuple((i, j) for i, j in enumerate(a) if i < K or j < O)


def gauge(q, w, p, L):
    return prod(w[x] ** (i + 1) for i, x in enumerate(q)) * prod(
        p[x][y] for i, x in enumerate(q) for y in q[i + 1:] if (x < L) == (y < L)
    )


def local_ratios(q, surv, new, w, p):
    # Denominator of global age shift (even if departure is on the other side).
    # The pair factors are only local, hence their denominator depends on
    # the departing site and unordered survivor set.
    d = prod(w[x] for x in q)
    if len(q) != len(surv):
        d *= prod(p[q[0]][z] for z in surv)
    if new is None:
        return F(1) / d
    return w[new] ** T * prod(p[z][new] for z in surv) / d


def context(q, L):
    return tuple(x < L for x in q)


def check(n, t, L, K, O, seed):
    global T
    T = t
    rng = Random(seed)
    w = [F(rng.randrange(2, 8), rng.randrange(2, 8)) for _ in range(n)]
    p = [[F(rng.randrange(2, 8), rng.randrange(2, 8)) for _ in range(n)] for _ in range(n)]
    v = [defaultdict(lambda: F(rng.randrange(1, 21), rng.randrange(1, 6))) for _ in range(2)]

    def value(q):
        s = context(q, L)
        V = tuple(x for x in q if x < L)
        H = tuple(x for x in q if x >= L)
        return gauge(q, w, p, L) * v[0][s, projection(V, K, O)] * v[1][s, projection(H, K, O)]

    cnt = 0
    # Collect local rows by projection of common survivor queues. Each
    # different completion must have exactly the same projected successor.
    inserts = {}
    for q in permutations(range(n), t):
        s = context(q, L)
        old = q[0]
        V = tuple(x for x in q if x < L)
        H = tuple(x for x in q if x >= L)
        V0 = tuple(x for x in q[1:] if x < L)
        H0 = tuple(x for x in q[1:] if x >= L)
        sl, sh = s[1:] + (True,), s[1:] + (False,)
        low_holes = [y for y in range(L) if y not in q]
        high_holes = [y for y in range(L, n) if y not in q]
        r = (high_holes[0] if high_holes else n) - L
        a = z = b = F(0)
        for i, y in enumerate(low_holes):
            c = local_ratios(V, V0, y, w, p) * v[0][sl, projection(V0 + (y,), K, O)]
            a += ((low_holes[i + 1] if i + 1 < len(low_holes) else L) - y) * c
            z = c
        for i, y in enumerate(high_holes):
            c = local_ratios(H, H0, y, w, p) * v[1][sh, projection(H0 + (y,), K, O)]
            b += ((high_holes[i + 1] if i + 1 < len(high_holes) else n) - y) * c
        u = local_ratios(H, H0, None, w, p) * v[1][sl, projection(H0, K, O)] if low_holes else F(0)
        f = local_ratios(V, V0, None, w, p) * v[0][sh, projection(V0, K, O)] if high_holes else F(0)
        literal = F(0)
        for pref in range(n):
            y = next((y for y in range(pref, -1, -1) if y not in q), None)
            if y is None:
                continue
            q1 = q[1:] + (y,)
            literal += value(q1)
            # Exact cancellation checked separately from all gap arithmetic.
            rat = local_ratios(V, V0, y if y < L else None, w, p) * local_ratios(H, H0, y if y >= L else None, w, p)
            assert gauge(q1, w, p, L) == gauge(q, w, p, L) * rat
        assert literal == gauge(q, w, p, L) * ((a + r*z)*u + f*b), (n,t,L,K,O,q)
        cnt += 1
        for side, (local, surv) in enumerate(((V, V0), (H, H0))):
            # Project all possible prepends/appends using the same projected
            # survivor state, not independent completions per preference.
            k = (side, projection(surv,K,O))
            for y in range(0 if side == 0 else L, L if side == 0 else n):
                if y in surv:
                    continue
                for at_old in [False, True]:
                    dst = projection(((y,) + surv) if at_old else (surv + (y,)),K,O)
                    key = k+(y,at_old)
                    assert inserts.setdefault(key,dst)==dst
    return cnt, len(inserts)


if __name__ == '__main__':
    cases = rows = maps = 0
    for n in range(3, 7):
        for t in range(1, n):
            for L in range(1, n):
                for K,O in [(0,0),(1,0),(0,1),(1,1),(2,1)]:
                    a,b=check(n,t,L,K,O,10000*n+100*t+10*L+K+2*O)
                    cases += 1; rows += a; maps += b
    print(f'PAIR_GAUGE_ORACLE PASS cases={cases} rows={rows} insertion_maps={maps}')
