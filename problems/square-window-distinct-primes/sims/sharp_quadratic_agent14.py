#!/usr/bin/env python3
"""Exact integer certificate for the sharp quadratic mean threshold.
The manuscript proves the monotone comparisons above 2048 and 32768.
Print the lengths requiring direct sliding-window enumeration, one per line.
No floating point calculations are used.
"""
from math import isqrt
import sys

BASE = 32768
MONOTONE = 2048

def first_primes(count):
    bound = 2 * count
    while True:
        prime = bytearray(b'\x01') * (bound + 1)
        prime[:2] = b'\x00\x00'
        for p in range(2, isqrt(bound) + 1):
            if prime[p]:
                prime[p*p::p] = b'\x00' * ((bound-p*p)//p+1)
        ps = [p for p in range(2, bound+1) if prime[p]]
        if len(ps) >= count:
            return ps[:count]
        bound *= 2


def certificate():
    ps = first_primes(BASE+1)
    Q = [1] * (BASE+1)
    pset = set(ps)
    for n in range(1, BASE+1):
        Q[n] = Q[n-1] * (n if n in pset else 1)
    # Use P_{n+1} n! and test the n+1-prime obstruction.
    P, f, prev = 2, 1, 0
    def numerator(n):
        nonlocal P, f, prev
        assert n >= prev
        for k in range(prev+1, n+1):
            P *= ps[k]
            f *= k
        prev = n
        return P * f * 121**n
    residual = []
    for n in range(1, MONOTONE):
        if numerator(n) <= Q[n] * (42*n*n)**n:
            residual.append(n)
        if n >= 121 and n % 2:
            # Original strict inequality, at mean (n+1)^2/4.
            assert (P // ps[n]) * f * 4**n > Q[n] * (n+1)**(2*n), n
    a = MONOTONE
    blocks = 0
    while a < BASE:
        b = min(BASE-1, a + a//16)
        assert numerator(a) > Q[b] * (42*a*a)**a, (a,b)
        if a == MONOTONE:
            # Original tail A_n increases from this exact base.
            assert (P // ps[a]) * f > (a+1)**(2*a)
        blocks += 1
        a = b+1
    assert numerator(BASE) > (168*BASE*BASE)**BASE
    # Rational comparisons for the monotonicity arguments (e < 30/11).
    assert 11*69*121 > 100*900  # log(2048)>11*.69>e^2
    assert 207*121*121 > 20*168*900
    assert residual and max(residual) < MONOTONE
    print(f'PASS: {blocks} blocks, {len(residual)} residual lengths, maximum {max(residual)}', file=sys.stderr)
    print(*residual, sep='\n')

if __name__ == '__main__':
    certificate()
