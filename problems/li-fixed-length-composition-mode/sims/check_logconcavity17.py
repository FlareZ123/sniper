#!/usr/bin/env python3
"""Exact finite evidence for max-coordinate log-concavity; no asymptotic proof claim."""
from math import comb
from functools import lru_cache


def capped_ie(n, s, k):
    if k < 0:
        return 0
    return sum((-1)**j * comb(n, j) * comb(s-j*(k+1)+n-1, n-1)
               for j in range(min(n, s//(k+1))+1))


def row(n, s):
    prev = 0
    out = []
    for k in range(s+1):
        now = capped_ie(n, s, k)
        out.append(now-prev)
        prev = now
    return out


@lru_cache(None)
def capped_dp(n, s, k):
    if n == 0:
        return int(s == 0)
    if k < 0:
        return 0
    return sum(capped_dp(n-1, s-a, k) for a in range(min(k,s)+1))


def check_row(n, s, check_dp=False):
    a = row(n,s)
    assert sum(a) == comb(s+n-1,n-1), (n,s,'mass')
    assert all(x == 0 for x in a[:(s+n-1)//n])
    assert all(x > 0 for x in a[(s+n-1)//n:])
    checks = 0
    for k in range(1,s):
        assert a[k]**2 >= a[k-1]*a[k+1], (n,s,k,a[k-1:k+2])
        if n >= 3 and a[k] > 0:
            assert a[k]**2 > a[k-1]*a[k+1], (n,s,k,'strict')
        checks += 1
    if check_dp:
        assert a == [capped_dp(n,s,k)-capped_dp(n,s,k-1) for k in range(s+1)]
    return checks


def main():
    cases = {(n,s) for n in range(2,41) for s in range(121)}
    cases |= {(n,n*c) for n in range(2,61) for c in range(1,26)}
    checks = sum(check_row(n,s,n<=10 and s<=30) for n,s in sorted(cases))
    # The exact one-coordinate marginal ratio gap, in cross-multiplied form.
    for n in range(3,60):
        for t in range(1,100):
            assert (t+1)*(t+n-2)-t*(t+n-1) == n-2
    # Geometric cap identity, evaluated in integers with a common denominator.
    from fractions import Fraction
    for num in range(1,10):
        for den in range(1,10):
            z = Fraction(num,den)
            for k in range(1,21):
                b = sum(z**i for i in range(k+1))
                assert b*b-(b-z**k)*(b+z**(k+1)) == z**k
    print(f'PASS {len(cases)} exact rows, {checks} interior log-concavity checks; DP cross-check and curvature identities')

if __name__ == '__main__':
    main()
