#!/usr/bin/env python3
"""Exact small-instance regression for the product-height gap and Mobius formula.
No numerical analytic-error estimate is used in the theorem.
"""
from fractions import Fraction as F
from math import gcd, isqrt


def mu_sieve(n):
    mu = [1] * (n + 1)
    prime = [True] * (n + 1)
    mu[0] = 0
    for p in range(2, n + 1):
        if prime[p]:
            for k in range(p, n + 1, p):
                prime[k] = False
                mu[k] *= -1
            for k in range(p * p, n + 1, p * p):
                mu[k] = 0
    return mu


def all_points(n, a, b):
    """Count a < p/q <= b, pq <= n; allow p=q when b=1."""
    U = isqrt(n * b.denominator // b.numerator)
    V = isqrt(n * a.denominator // a.numerator)
    return sum((b.numerator*q//b.denominator if q <= U else n//q)
               - a.numerator*q//a.denominator for q in range(1, V+1))


def coprime_points(n, a, b):
    V = isqrt(n * a.denominator // a.numerator)
    return sum(gcd(p,q) == 1 for q in range(1, V+1)
               for p in range(a.numerator*q//a.denominator+1,
                              min(b.numerator*q//b.denominator,n//q)+1))


def mobius_points(n,a,b,mu):
    return sum(mu[d]*all_points(n//(d*d),a,b)
               for d in range(1,isqrt(n)+1))


def main():
    slopes = sorted({F(p,q) for q in range(2, 10) for p in range(1,q+1)})
    mu=mu_sieve(100)
    tests=0
    gaps=0
    for n in list(range(1,36))+[49,64,100,250,1000]:
        for i,a in enumerate(slopes[:-1]):
            for b in slopes[i+1:]:
                count=coprime_points(n,a,b)
                assert count==mobius_points(n,a,b,mu),(n,a,b,count)
                tests+=1
                if b<1 and b.numerator*b.denominator<=n:
                    Q=isqrt(n*a.denominator//a.numerator)+1
                    delta=min(F(1,4*b.denominator*Q), (b-a)/4, (1-b)/4)
                    assert coprime_points(n,a,b+delta)==count
                    assert coprime_points(n,a,b-delta)==count-1
                    gaps+=1
    print(f'PASS {tests} exact Mobius/floor counts; {gaps} two-sided rational gaps')

if __name__ == '__main__':
    main()
