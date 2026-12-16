#!/usr/bin/env python3
"""Finite exact checks for the dyadic Gaussian parity determinant formula.

This is not a proof of the general determinant theorem (the proof is in prose).
"""
from fractions import Fraction as Q
from itertools import combinations
from math import comb
import random


def v2_int(x):
    assert x != 0
    x = abs(x)
    return (x & -x).bit_length() - 1


def v2(x):
    x = Q(x)
    return v2_int(x.numerator) - v2_int(x.denominator)


def odd_df(h):
    p = 1
    for j in range(1, h + 1):
        p *= 2*j - 1
    return p


def entry(q, m, u, parity):
    return Q(2)**(2*m*q) * sum(
        Q(comb(q, h)*2**h, odd_df(h+parity)) * u**h
        for h in range(q+1)
    )


def det(mat):
    a = [list(map(Q, row)) for row in mat]
    result = Q(1)
    n = len(a)
    for i in range(n):
        j = next((j for j in range(i,n) if a[j][i]), None)
        if j is None:
            return Q(0)
        if j != i:
            a[i],a[j] = a[j],a[i]
            result = -result
        d = a[i][i]
        result *= d
        for j in range(i+1,n):
            c = a[j][i]/d
            for k in range(i+1,n):
                a[j][k] -= c*a[i][k]
            a[j][i] = 0
    return result


def predicted(cols, q0):
    n = len(cols)
    widths = sorted((m for m,u in cols), reverse=True)
    val = sum(2*m*(q0+j) for j,m in enumerate(widths))
    for m in set(widths):
        us = [u for mm,u in cols if mm==m]
        val += len(us)*(len(us)-1)//2
        val += sum(v2(a-b) for a,b in combinations(us,2))
    return val


def grouped_rows(cols):
    groups = sorted(set(m for m,z in cols), reverse=True)
    rows = []
    nxt = 0
    for m in groups:
        size = sum(mm==m for mm,z in cols)
        if size % 2 and nxt % 2:
            nxt += 1
        rows.extend(range(nxt,nxt+size))
        nxt += size
    odd = sum(sum(mm==m for mm,z in cols)%2 for m in groups)
    assert rows[-1] == len(cols)-1+max(odd-1,0)
    return rows


def full_entry(ell,m,z):
    q,parity = divmod(ell,2)
    return Q(2)**(m*ell) * z**parity * sum(
        Q(comb(q,h)*2**h, odd_df(h+parity))*z**(2*h)
        for h in range(q+1)
    )


def full_predicted(cols,rows):
    widths = sorted((m for m,z in cols), reverse=True)
    val = sum(m*ell for m,ell in zip(widths,rows))
    for m in set(widths):
        zs = [z for mm,z in cols if mm==m]
        val += sum(l//2 for l in range(len(zs)))
        val += sum(v2(a-b) for a,b in combinations(zs,2))
    return val


def run():
    rng = random.Random(301212)
    count = 0
    for n in range(1,9):
        for trial in range(30):
            kappa = rng.choice([1,3,5,7,9,15])
            q0 = rng.randrange(5)
            cols = set()
            while len(cols) < n:
                m = rng.randrange(-4,5)
                j = rng.randrange(0,51)
                cols.add((m,Q(j,kappa)**2))
            cols = sorted(cols)
            for parity in [0,1]:
                d = det([[entry(q,m,u,parity) for m,u in cols]
                         for q in range(q0,q0+n)])
                assert d, (cols,q0,parity)
                assert v2(d)==predicted(cols,q0), (cols,q0,parity,v2(d),predicted(cols,q0))
                count += 1
    print(f'{count} exact rational parity determinants and predicted 2-adic valuations: PASS')
    count = 0
    for n in range(1,11):
        for trial in range(30):
            kappa = rng.choice([1,3,5,7,9,15])
            cols = set()
            while len(cols) < n:
                m = rng.randrange(-4,5)
                j = rng.randrange(-50,51)
                cols.add((m,Q(j,kappa)))
            cols = sorted(cols)
            rows = grouped_rows(cols)
            d = det([[full_entry(ell,m,z) for m,z in cols] for ell in rows])
            assert d,(cols,rows)
            assert v2(d)==full_predicted(cols,rows),(cols,rows,v2(d),full_predicted(cols,rows))
            count += 1
    print(f'{count} exact grouped ordinary-moment determinants and predicted valuations: PASS')

if __name__ == '__main__':
    run()
