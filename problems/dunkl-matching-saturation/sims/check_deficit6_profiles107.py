#!/usr/bin/env python3
"""Finite exact good-component profile bounds at deficit 6.
No graph census or numerical approximation. See proof for each necessary bound.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb


def partitions(n, cap):
    if n == 0:
        yield ()
    else:
        for a in range(min(n, cap), 0, -1):
            for tail in partitions(n-a, a):
                yield (a,) + tail


@lru_cache(None)
def cost(x, y):
    """Minimum untruncated load of one vertex across a cut of sizes x,y."""
    dp = [F(0)]
    for i in range(1, x+1):
        dp.append(min((F(1, 7-a) if a <= 6 else F(y+a-6, y))
                      + dp[i-a] for a in range(1, i+1)))
    return dp[x]


def cover_cap(p, sizes):
    """Largest possible sum of covered cross-component pairs at total cost p."""
    # Greedy occupancy minimises sum binom(a_i,2) subject to caps.
    caps = [0]
    a = [0] * len(sizes)
    z = 0
    for m in range(1, 6+p+1):
        i = min((i for i in range(len(sizes)) if a[i] < sizes[i]),
                key=lambda i: a[i])
        z += m-1-a[i]
        a[i] += 1
        if m > 6:
            caps.append(z)
    dp = [0]*(p+1)
    for i in range(1, p+1):
        dp[i] = max(caps[j]+dp[i-j] for j in range(1, i+1))
    return dp[p]


def check(q):
    p = q-13
    survived = []
    examined = 0
    for ss in partitions(q, q-10):
        if len(ss) <= 2:
            continue
        examined += 1
        cuts = 1
        for a in ss:
            cuts |= cuts << a
        if any(cuts >> x & 1 and
               (x*(q-x) > 12*p or cost(x,q-x)*(q-x) > p or
                cost(q-x,x)*x > p)
               for x in range(1, q//2+1)):
            continue
        need = comb(q,2)-sum(comb(a,2) for a in ss)
        if cover_cap(p,ss) >= need:
            survived.append(ss)
    # Special three-large-plus-singleton profiles eliminated in the proof.
    exceptions = [ss for ss in survived if ss[0] < q-10]
    expected = [(8,8,8,1)] if q==25 else [(9,9,9,1)] if q==28 else []
    assert exceptions == expected, (q,exceptions)
    if q <= 27:
        assert len(survived)==len(expected), (q,survived)
    print(q, 'profiles', examined, 'survivors', len(survived),
          'exceptional', exceptions)
    return examined


if __name__ == '__main__':
    total = sum(check(q) for q in range(14,34))
    assert all((6+c)**2//3 <= 16*c for c in range(1,16))
    assert all((6+c)**2//3 < 16*c for c in range(2,13))
    assert 3*8*8 == 16*12
    assert 3*9*9 > 16*15
    print('PASS',total,'integer partitions, exact rational and integer bounds')
