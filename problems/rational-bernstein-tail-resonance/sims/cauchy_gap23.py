#!/usr/bin/env python3
"""Exact algebra diagnostics for the half-line exponential dual functions.

No numerical exponentials or floating point approximations are used. This is
not a check of the analytic norm estimates or the open problem itself.
"""
from fractions import Fraction as Q
from math import prod
from random import Random


def check(lam):
    n = len(lam)
    G = [[1 / (x + y) for y in lam] for x in lam]
    for i, x in enumerate(lam):
        others = [y for j,y in enumerate(lam) if j != i]
        b = prod(((x-y)/(x+y) for y in others), start=Q(1))
        c = []
        for j,y in enumerate(lam):
            if i == j:
                c.append(2*x / b**2)
            else:
                num = 2*x * prod((-y-z for z in others), start=Q(1))
                den = b * prod((-y+z for k,z in enumerate(lam) if k != j), start=Q(1))
                c.append(num/den)
        assert all(sum(G[j][k]*c[k] for k in range(n)) == (j==i) for j in range(n))
        norm2 = sum(c[j]*G[j][k]*c[k] for j in range(n) for k in range(n))
        assert norm2 == c[i] == 2*x*prod(((x+y)/(x-y))**2 for y in others)
    d = [-prod((-y-z for z in lam),start=Q(1)) /
          prod((-y+z for k,z in enumerate(lam) if k != j),start=Q(1))
         for j,y in enumerate(lam)]
    assert all(sum(G[j][k]*d[k] for k in range(n)) == 1 for j in range(n))
    assert sum(d) == 2*sum(lam)
    assert sum(d[j]*G[j][k]*d[k] for j in range(n) for k in range(n)) == 2*sum(lam)


def main():
    rng = Random(231226)
    cases = 0
    duals = 0
    for n in range(1,13):
        for k in range(30):
            rates = sorted(rng.sample(range(1,201), n))
            den = rng.choice([1,2,7,31])
            lam = [Q(x,den) for x in rates]
            check(lam)
            cases += 1
            duals += n
        for slow in [Q(1,1000), Q(1,7), Q(9,10)]:
            lam = [slow] + [slow+i for i in range(1,n)]
            check(lam)
            cases += 1
            duals += n
    print(f'PASS: {cases} exact Cauchy systems, {duals} dual functions; evaluation identities exact')

if __name__ == '__main__':
    main()
