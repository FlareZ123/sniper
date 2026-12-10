#!/usr/bin/env python3
"""Exact certificate for six-variable mixed squarefree Lefschetz determinant.

No third-party dependencies. Check all 110 symmetric representatives of
nonnegative integer compositions of 15 into six parts; see accompanying proof
of homogeneous symmetric interpolation. Bareiss elimination, with divisibility
assertions, computes the exact determinant over Z.
"""
from itertools import combinations
from math import prod

def partitions(total, length, upper=None):
    if length == 0:
        if total == 0: yield ()
        return
    if upper is None: upper = total
    for a in range(min(upper,total), -1, -1):
        if total-a > (length-1)*a: continue
        for tail in partitions(total-a, length-1, a):
            yield (a,) + tail

def elementary(xs):
    e = [1] + [0]*len(xs)
    for x in xs:
        for i in range(len(xs), 0, -1):
            e[i] += x*e[i-1]
    return e

PAIRS = list(combinations(range(6),2))
MASKS = [(1<<i)|(1<<j) for i,j in PAIRS]

def matrix(xs):
    return [[0 if a&b else sum(xs[i] for i in range(6) if not ((a|b)>>i)&1)
             for b in MASKS] for a in MASKS]

def determinant(a):
    a = [r[:] for r in a]
    n = len(a); sign = 1; previous = 1
    if n == 0: return 1
    for k in range(n-1):
        z = next((i for i in range(k,n) if a[i][k]), None)
        if z is None: return 0
        if z != k: a[z],a[k] = a[k],a[z]; sign = -sign
        pivot = a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x = pivot*a[i][j]-a[i][k]*a[k][j]
                q,r = divmod(x,previous)
                assert r == 0, (k,i,j,x,previous)
                a[i][j] = q
            a[i][k] = 0
        previous = pivot
    return sign*a[-1][-1]

def formula(xs):
    _,s,p,t,r,u,v = elementary(xs)
    return -9216*(12*s**3*v**2-4*s**2*p*u*v+s**2*t*u**2-4*s*r*u**2+12*u**3)

if __name__ == '__main__':
    reps = list(partitions(15,6))
    assert len(reps) == 110
    for xs in reps:
        got = determinant(matrix(xs))
        want = formula(xs)
        assert got == want, (xs,got,want)
    print('PASS: all 110 exact determinant evaluations; homogeneous symmetric interpolation applies.')
