#!/usr/bin/env python3
"""Exact scalar-center cut-norm cover, quarter radius and above.

No third-party packages. Rational arithmetic only. The proof reduces the
universal continuous cube to the side lengths of two witness rectangles.
This does not compute the optimum among unrestricted matrix centers.
"""
from fractions import Fraction as Q
from itertools import product
import argparse


def threshold(n, delta, q):
    """Largest permissible next center, capped at 1-delta."""
    N = n * n
    best = 1 - delta
    for i, j in product(range(1, n + 1), repeat=2):
        A = (1 - q) * i * j
        if A <= delta * N:
            continue
        for k, l in product(range(1, n + 1), repeat=2):
            s = k*l
            if best*s <= delta*N:
                continue
            t = max(0, i+k-n)*max(0, j+l-n)
            b = max(delta*N/s, (2*delta*N+t-A)/s)
            best = min(best, b)
    return best


def optimal_scalar_centers(n, delta):
    """Greedy optimal ordered list of scalar centers, for delta >= 1/4."""
    delta = Q(delta)
    if n < 1 or delta < Q(1,4):
        raise ValueError('requires n>=1 and delta>=1/4')
    if delta >= Q(1,2):
        return [Q(1,2)]
    qs = [delta]
    while qs[-1] < 1-delta:
        q = threshold(n, delta, qs[-1])
        assert qs[-1] < q <= 1-delta
        qs.append(q)
    return qs


def two_radius(n):
    """Compute exact two-center minimum by maximizing all cut-pair radii."""
    N = n*n
    opt = Q(0)
    for i,j,k,l in product(range(1,n+1), repeat=4):
        r,s = i*j,k*l
        t = max(0,i+k-n)*max(0,j+l-n)
        opt = max(opt, min(Q(r,N+r), Q(s,N+s), Q(r+s-t,2*N+r+s)))
    return opt


def self_test():
    for n in range(1,19):
        expected = Q(1,3) if n%2==0 else Q(n,3*n+1)
        actual = two_radius(n)
        assert actual == expected, (n,actual,expected)
        assert len(optimal_scalar_centers(n,expected)) == 2
        if n>1:
            assert len(optimal_scalar_centers(n,expected-Q(1,100*n))) > 2
        print(n, actual, len(optimal_scalar_centers(n,Q(1,4))))

if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--n', type=int)
    p.add_argument('--delta', default='1/4')
    p.add_argument('--test', action='store_true')
    a = p.parse_args()
    if a.test: self_test()
    else:
        if a.n is None: p.error('supply --n or --test')
        qs = optimal_scalar_centers(a.n,Q(a.delta))
        print(len(qs),*[str(q) for q in qs])
