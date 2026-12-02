#!/usr/bin/env python3
"""Exact diagnostics for improved sparse-star theorem; no floating point."""
from itertools import combinations, product
from fractions import Fraction as Q
from math import comb
import random


def sign(x, i):
    return -1 if (x & ((1 << i) - 1)).bit_count() % 2 else 1


def star_deficit(n, weights, centers, coeffs):
    # Scale coefficients of odd centers by lambda. Divide the resulting
    # even rows by lambda; both row parities then have integer entries.
    L = sum(a*a for a in weights)
    f = {}
    for z, c in zip(centers, coeffs):
        odd = z.bit_count() % 2
        f[z] = f.get(z, 0) + c * (L if odd else 1)
        for i, a in enumerate(weights):
            v = z ^ (1 << i)
            f[v] = f.get(v, 0) + c * sign(z, i) * a
    size = sum(x != 0 for x in f.values())
    m = sum((x ^ y).bit_count() <= 2 for x, y in combinations(centers, 2))
    assert size >= len(centers)*(n+1)-3*m, (n, centers, coeffs, size, m)


def f(n,K,t):
    c = Q(n+1, 3) - Q(K*n, 3*t)
    return c + Q(9,2) - Q(3*(t-1), 2)/c


def endpoint_check(n,K):
    lo = min(f(n,K,4*K), f(n,K,Q(K*n,2)))
    p = max(1, -(-lo.numerator // lo.denominator))
    # p(n+3-p) increases for p<=3K, since n>=12K.
    assert p >= 3*K or p*(n+3-p)>2*K*n, (n,K,p,lo)
    a = Q((K+1)*(3*K-2),2)
    b = Q((5*K-1)*(15*K-8),2*(4*K-1))
    assert n>max(a,b)


def main():
    ex = ran = end = inner = 0
    for n in (2,3):
        for weights in (tuple([1]*n), tuple(range(1,n+1))):
            for k in range(1, min(5,1<<n)+1):
                for centers in combinations(range(1<<n), k):
                    for coeffs in product((-2,-1,1,2), repeat=k):
                        star_deficit(n,weights,centers,coeffs); ex+=1
    rng = random.Random(20261202)
    for _ in range(5000):
        n=rng.randrange(3,18); weights=[rng.randrange(1,10) for _ in range(n)]
        k=rng.randrange(1,min(30,1<<n)+1)
        # Half the trials deliberately cluster centers in overlapping stars.
        if rng.randrange(2):
            base=rng.randrange(1<<n)
            pool={base}
            pool.update(base^(1<<i) for i in range(n))
            pool.update(base^(1<<i)^(1<<j) for i,j in combinations(range(n),2))
            k=min(k,len(pool)); centers=rng.sample(sorted(pool),k)
        else:
            centers=rng.sample(range(1<<n),k)
        coeffs=[rng.choice((-3,-2,-1,1,2,3)) for _ in centers]
        star_deficit(n,weights,centers,coeffs); ran+=1
    for K in range(2,201):
        n0=max(12*K,(3*K*K+K)//2)
        for n in (n0,n0+1,n0+10,2*n0,10*n0):
            endpoint_check(n,K);end+=1
            for _ in range(100):
                t=rng.randrange(4*K,K*n//2+1)
                assert f(n,K,t)>=min(f(n,K,4*K),f(n,K,Q(K*n,2)))
                inner+=1
    print(f'PASS: {ex} exhaustive star combinations, {ran} seeded random combinations, {end} endpoint checks, {inner} interior concavity diagnostics')

if __name__=='__main__':
    main()
