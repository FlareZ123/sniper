#!/usr/bin/env python3
"""Exact sufficient-criterion scan for exponent-one minimizing-prime ties.
No reliance on a probabilistic primality assertion: a true prime always
passes the strong probable-prime filter. Testing extra composites is safe.
"""
from math import isqrt
import argparse
import time


def primes(bound):
    s = bytearray(b'\x01') * (bound + 1)
    s[:2] = b'\x00\x00'
    for p in range(2, isqrt(bound) + 1):
        if s[p]:
            s[p*p::p] = b'\x00' * ((bound-p*p)//p + 1)
    return [p for p in range(2, bound + 1) if s[p]]


def prime_candidate(n):
    if n < 2:
        return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n == p:
            return True
        if n % p == 0:
            return False
    d, s = n-1, 0
    while d % 2 == 0:
        d //= 2
        s += 1
    for a in (2, 7, 61):
        if a % n == 0:
            continue
        y = pow(a, d, n)
        if y == 1 or y == n-1:
            continue
        for _ in range(s-1):
            y = y*y % n
            if y == n-1:
                break
        else:
            return False
    return True


def valuation(n, p):
    assert n > 0
    a = 0
    while n % p == 0:
        n //= p
        a += 1
    return a


def factorial_valuation(n, p):
    a = 0
    while n:
        n //= p
        a += n
    return a


def B_valuation(q, p):
    f = factorial_valuation
    return f(4*q-2, p)-f(q-1, p)-f(3*q-1, p)-valuation(2*q-1, p)


def T(q, p):
    assert p > 2 and pow(q, p-1, p) == 1
    r, m = 1, p*p
    while pow(q, p-1, m) == 1:
        r += 1
        m *= p
    return r


def scan(bound):
    count, failures, largest = 0, [], (0, 0, 0)
    for p in primes(bound):
        if p == 2:
            continue  # closed analytically for every k
        for k in range(4, 2*p+4, 3):
            q = k*p-(k-1)//3
            if not prime_candidate(q):
                continue
            c = (1+2*k if p == 3 else k)-B_valuation(q, p)
            t = T(q, p)
            R = k-1+c-t
            # p**R > k+2 automatically if R>=3, since k<=2p+3.
            if R <= 0 or (R < 3 and p**R <= k+2):
                failures.append((p, q, k, c, t, R))
            if t > largest[0]:
                largest = (t, p, q)
            count += 1
    return count, failures, largest


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--bound', type=int, default=10000)
    args = parser.parse_args()
    assert args.bound >= 3
    start = time.monotonic()
    count, failures, largest = scan(args.bound)
    print(f'candidate pairs={count}; failures={failures}; max (T,p,q)={largest}')
    print(f'elapsed={time.monotonic()-start:.3f}s')
    assert not failures
    if args.bound == 10000:
        assert (count, largest) == (511323, (3, 2053, 8019769))
