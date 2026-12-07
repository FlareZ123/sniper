#!/usr/bin/env python3
"""All-prime necessary recurrence exclusion for proper primitive d=7/9.

For n=r (proved by primitivity in near-boundary-agent9.md), proper p>=36*n+1.
Every recurrence denominator has prime factors <= i-1; the required b_i
vanish in F_p for n<i<2*n.  The gcd of two exact numerators is sufficient
if all its prime factors are <=36*n. No search over fields or subsets.
"""
from fractions import Fraction
from math import gcd, isqrt
import argparse


def primes_up_to(n):
    a = bytearray(b'\x01')*(n+1)
    a[:2] = b'\x00\x00'
    for i in range(2, isqrt(n)+1):
        if a[i]:
            a[i*i:n+1:i] = b'\x00'*((n-i*i)//i+1)
    return [i for i in range(2, n+1) if a[i]]


def sequence(n, limit):
    d = [Fraction(0)]+[Fraction((j+20*n)*(j+24*n), j) for j in range(1, limit)]
    b = [Fraction(0), Fraction(1)]
    db = [Fraction(0), d[1]]
    for i in range(2, limit+1):
        x = -sum(db[j]*b[i-j] for j in range(1,i))/(i-1)
        b.append(x)
        if i < limit:
            db.append(d[i]*x)
    return b


def check(n, primes):
    lim = min(2*n-1,n+2)
    b = sequence(n, lim)
    g = 0
    for i in range(n+1,lim+1):
        g = gcd(g, b[i].numerator)
    if g == 0:
        return 0
    for p in primes:
        if p > 36*n:
            break
        while g % p == 0:
            g //= p
        if g == 1:
            break
    return g


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--lo', type=int, default=8)
    ap.add_argument('--hi', type=int, default=200)
    args = ap.parse_args()
    assert 2 <= args.lo <= args.hi
    primes = primes_up_to(36*args.hi)
    fail = []
    for n in range(args.lo,args.hi+1):
        g = check(n,primes)
        if g != 1:
            fail.append((n,g))
            print('UNRESOLVED', n, g, flush=True)
    print(f'n={args.lo}..{args.hi}; checked={args.hi-args.lo+1}; unresolved={len(fail)}', flush=True)
    if fail:
        raise SystemExit(1)
    print('PASS: each gcd has no prime divisor >36*n')


if __name__ == '__main__':
    main()
