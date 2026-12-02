#!/usr/bin/env python3
"""Exact diagnostics for the rank-two rigidity and constant-suffix no-pump lemmas.

No numerical search is needed for either theorem; these verify the formulas and
p-adic valuation argument, including p=2, with independent integer arithmetic.
"""
from fractions import Fraction
from math import gcd, lcm


def partitions(n, cap=None):
    if n == 0:
        yield ()
        return
    for k in range(min(n, n if cap is None else cap), 0, -1):
        for rest in partitions(n-k, k):
            yield (k,) + rest


def psi(p, lam):
    if not lam:
        return 1
    S = 0
    total = 1
    for j in range(1, lam[0]+1):
        prev = S
        S += sum(x >= j for x in lam)
        total += p**j * (p**S - p**prev)
    return total


def B(p, nu):
    T = 0
    value = 1
    for j in range(1, nu[0]+1):
        g = 2+sum(x >= j for x in nu)
        value += p**(T+g)-p**(T+2)
        T += g
    return value, T


def digits(p, n):
    d = []
    while n:
        n, r = divmod(n, p)
        d.append(r)
    return d


def vp(p, n):
    n = Fraction(n)
    assert n != 0
    a, b = n.numerator, n.denominator
    v = 0
    while a % p == 0:
        a //= p
        v += 1
    while b % p == 0:
        b //= p
        v -= 1
    return v


def check_rank_two():
    cases = 0
    for p in (2,3,5,7,11):
        seen = {}
        D3 = p*p+p+1
        for r in range(2, 15):
            br, tr = B(p, (r,))
            assert D3*br == p+1+p**(3*r+2)
            for nu in partitions(r):
                if len(nu) < 2:
                    continue
                bn, tn = B(p, nu)
                assert tn <= 3*r-2 and bn < br
                ds = digits(p,bn)
                assert sum(ds) == 1+(p-1)*r
                loc = [j for j,d in enumerate(ds) if d]
                assert all(y-x <= 3 for x,y in zip(loc,loc[1:]))
                for L in (r, r+1, 2*r+1):
                    X = p**(2*L+r+1)
                    u,v = psi(p,(L,r)),psi(p,(L,)+nu)
                    assert (p+1)*u == X+br and (p+1)*v == X+bn
                    R = Fraction(u,v)
                    a,b = R.numerator,R.denominator
                    assert vp(p,a-b)==3
                    assert (a*D3*bn-b*(p+1)) % p**(3*r+2)==0
                    w = (L,r,nu)
                    assert seen.setdefault(R,w)==w
                    cases += 1
    print('rank-two formula/prefix diagnostics:',cases)


def c(p,g):
    return Fraction(p-1,p**g-1)


def check_suffix():
    cases = 0
    for p in (2,3,5,7):
        for g in range(4,21):
            for h in range(2,g):
                for k in range(h+1,g):
                    for L in (0,lcm(h,k),2*lcm(h,k)):
                        na,nb = L//h+1,L//k+1
                        # Rectangle with gaps h repeated na times.
                        va = c(p,h)+(1-c(p,h))*p**(h*na)
                        vb = c(p,k)+(1-c(p,k))*p**(k*nb)
                        za = (c(p,g)-va)/((p-1)*p**h)
                        zb = (c(p,g)-vb)/((p-1)*p**k)
                        assert vp(p,za)==vp(p,zb)==0
                        target = g-k if L==0 else min(h,g-k)+(p==2 and h==g-k)
                        assert vp(p,za-zb)==target < g
                        cases += 1
    print('constant suffix exact valuations:',cases)


if __name__ == '__main__':
    check_rank_two()
    check_suffix()
