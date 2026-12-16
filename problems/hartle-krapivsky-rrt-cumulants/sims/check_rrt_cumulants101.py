#!/usr/bin/env python3
"""Exact recurrence and cumulant checks, using rational arithmetic only."""
from fractions import Fraction as F
from math import comb, factorial


def step(p, n):
    q = [F(0)] * (len(p)+1)
    for l,x in enumerate(p):
        q[l] += x*F(l,n)
        q[l+1] += x*F(n-l,n)
    return q


def cumulants(p, max_p):
    raw = [sum(x*l**j for l,x in enumerate(p)) for j in range(max_p+1)]
    kappa = [F(0)] * (max_p+1)
    for j in range(1,max_p+1):
        kappa[j] = raw[j] - sum(comb(j-1,i-1)*kappa[i]*raw[j-i] for i in range(1,j))
    return kappa


def bernoullis(m):
    b = [F(1)]
    for j in range(1,m+1):
        b.append(-sum(comb(j+1,i)*b[i] for i in range(j))/F(j+1))
    if m: b[1] = -b[1]
    return b


def main():
    max_n = 35
    b = bernoullis(max_n)
    rooted = {1:[F(0),F(1)]}
    for n in range(1,max_n): rooted[n+1] = step(rooted[n],n)
    unrooted = [F(0),F(0),F(1)]
    checks = 0
    for n in range(2,max_n+1):
        r = rooted[n].copy()
        for l,x in enumerate(rooted[n-1]):
            r[l] -= x/F(n-1)
            r[l+1] += x/F(n-1)
        assert r == unrooted
        assert sum(r) == 1 and all(x>=0 for x in r)
        kap = cumulants(unrooted,n-1)
        for j in range(1,n):
            assert kap[j] == F(n,j)*b[j] + F((-1)**(j-1)*factorial(j-1),(n-1)**j)
            checks += 1
        unrooted = step(unrooted,n)
    print('Exact PGF identity N=2..35 and',checks,'cumulant identities: PASS')

if __name__ == '__main__': main()
