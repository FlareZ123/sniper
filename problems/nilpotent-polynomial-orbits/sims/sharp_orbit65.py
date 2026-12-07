#!/usr/bin/env python3
"""Exhaustive relaxed integer-polynomial orbit test for the five induction bases.
No bound on polynomial degree is assumed. The checker deliberately uses only
necessary conditions, so a unique relaxed candidate proves a lower bound.
"""
from math import factorial, isqrt
from functools import lru_cache

@lru_cache(maxsize=None)
def signed_divisors(x):
    ds = {d for i in range(1, isqrt(x)+1) if x % i == 0
          for d in (i, -i, x//i, -(x//i))}
    return sorted(ds)

def jacobsthal(m):
    return (2**m - (-1)**m)//3

def census(m):
    A = jacobsthal(m)
    found = []
    nodes = 0
    def visit(a):
        nonlocal nodes
        nodes += 1
        i, x = len(a)-1, a[-1]
        if i == m:
            ds = [v-u for u, v in zip(a, a[1:])]
            if x == 0 and len(set(ds)) > 1:
                found.append(tuple(a))
            return
        if x <= 0:
            return
        for d in (-1, 1) if i == 0 else signed_divisors(x):
            y = x+d
            if y < 0 or (y == 0) != (i == m-1) or y in a:
                continue
            if any((y-a[j+1]) % (x-a[j]) for j in range(i)):
                continue
            if i:
                e = a[1]-a[0]
                if all(a[j+1]-a[j] == e for j in range(i)):
                    assert e in (-1, 1)
                    if (d*e-1) % factorial(i):
                        continue
            visit(a+[y])
    for r in range(1, A+2):
        visit([r])
    expected = tuple((2**m - (-1)**m * (-2)**i)//3 for i in range(m+1))
    assert found == [expected], (m, found)
    return A, nodes, expected

if __name__ == '__main__':
    for m in range(5, 10):
        A, nodes, expected = census(m)
        print(f'm={m} A={A} nodes={nodes} unique={expected}')
