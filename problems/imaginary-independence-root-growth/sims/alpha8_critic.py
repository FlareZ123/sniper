#!/usr/bin/env python3
"""Exact compact certificate for the degree-eight imaginary-root construction."""
from fractions import Fraction
from math import comb
from decimal import Decimal, localcontext
import argparse


def kth_root_floor(x, k):
    assert x >= 0 and k >= 1
    if x < 2:
        return x
    lo, hi = 0, 1 << ((x.bit_length() + k - 1) // k)
    while lo + 1 < hi:
        m = (lo + hi) // 2
        if m**k <= x:
            lo = m
        else:
            hi = m
    return lo


def floor_fraction(x):
    return x.numerator // x.denominator


def certificate(n):
    alpha = Fraction(527864, 10**6)
    h = Fraction(1, 10**5)
    eta = h**3
    delta = h**4
    gamma = 1 / alpha
    beta = (5 + delta) / alpha
    L = (10 - gamma + 4*h**3 + eta) / alpha
    # The edge residual is positive, and the vertex cost has generous slack.
    D = alpha + beta - 10 - 6*h**2 - 3*h**2
    assert D > 0 and D < 1 and L > 11
    s = floor_fraction(n / L)
    a = floor_fraction(alpha*s**2)
    u = floor_fraction(beta*s**2)
    v = floor_fraction(gamma*s**3)
    w = s
    target = [0]*9
    for i, p in enumerate([1, 0, a, 0, 1]):
        for j, q in enumerate([1, n, u, v, w]):
            target[i+j] += p*q
    assert target[1] == n and target[8] > 0
    count = [1] + [0]*8
    rows = []
    for k in range(8, 1, -1):
        residual = target[k] - count[k]
        assert residual >= 0, (k, residual)
        blocks = 0
        while residual:
            size = kth_root_floor(residual, k)
            assert size > 0 and size**k <= residual < (size+1)**k
            residual -= size**k
            for j in range(1, k+1):
                count[j] += comb(k, j)*size**j
            blocks += 1
        assert target[k:] == count[k:]
        rows.append((k, blocks))
    assert count[1] <= n, (count[1], n)
    vertex_cost = count[1]
    count[1] = n  # isolates in H
    assert target == count
    assert a >= 3 and (a-1)*10000**2 > 473**2*n*n
    with localcontext() as ctx:
        ctx.prec = 30
        da = Decimal(a)
        root_over_n = ((da+(da*da-4).sqrt())/2).sqrt()/Decimal(n)
        print(f'n={n}; rank/block counts={rows}; vertex fraction={Decimal(vertex_cost)/Decimal(n)}')
        print(f't/n={root_over_n}; exact t/n>0.0473; PASS')


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--n', type=int, default=10**60)
    certificate(p.parse_args().n)
