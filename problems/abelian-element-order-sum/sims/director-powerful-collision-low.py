#!/usr/bin/env python3
"""Exhaustive minimum counterexample search; Python standard library only."""
from bisect import bisect_right
from functools import lru_cache
from math import isqrt
import sys

BOUND = int(sys.argv[1]) if len(sys.argv) > 1 else 21_069_103_104
assert BOUND >= 4
sieve = bytearray(b'\1') * (isqrt(BOUND) + 1)
sieve[:2] = b'\0\0'
for p in range(2, isqrt(len(sieve) - 1) + 1):
    if sieve[p]:
        sieve[p*p::p] = b'\0' * ((len(sieve)-1-p*p)//p+1)
primes = [p for p in range(len(sieve)) if sieve[p]]

@lru_cache(None)
def partitions(n, cap):
    if n == 0:
        return ((),)
    return tuple((j,) + s for j in range(min(n, cap), 0, -1)
                 for s in partitions(n-j, j))

@lru_cache(None)
def local(p, a):
    result = []
    for lam in partitions(a, a):
        s, previous, total = 0, 1, 1
        for j in range(1, lam[0] + 1):
            s += sum(k >= j for k in lam)
            count = p**s
            total += p**j * (count - previous)
            previous = count
        result.append((total, lam))
    return tuple(result)

counts = [0, 0, 0, 0]  # prime powers, their groups, multi-prime orders, their groups
collisions = []

def visit(start, order, factors, states):
    for i in range(start, bisect_right(primes, isqrt(BOUND//order))):
        p = primes[i]
        a, pa = 2, p*p
        while order*pa <= BOUND:
            n = order*pa
            fac = factors + ((p,a),)
            # Keep all states even if equal psi, never prune based on collision.
            children = [(v*u, shape+(lam,)) for v,shape in states for u,lam in local(p,a)]
            offset = 2 if factors else 0
            counts[offset] += 1
            counts[offset+1] += len(children)
            seen = {}
            for value, shape in children:
                if value in seen:
                    collisions.append((n,value,fac,seen[value],shape))
                else:
                    seen[value] = shape
            if i+1 < len(primes) and n*primes[i+1]**2 <= BOUND:
                visit(i+1,n,fac,children)
            a += 1
            pa *= p

visit(0,1,(),[(1,())])
print('bound',BOUND,'counts',counts,'collisions',len(collisions))
for item in sorted(collisions):
    print(item)
if BOUND == 21_069_103_104:
    assert len(collisions) == 1 and collisions[0][0] == BOUND
