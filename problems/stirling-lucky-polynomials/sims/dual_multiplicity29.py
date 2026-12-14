#!/usr/bin/env python3
"""Finite diagnostics for the analytic dual-multiplicity bound (not its proof)."""
from math import comb, factorial, prod
import sys

def partitions(n, lo=1):
    if n == 0:
        yield ()
    else:
        for a in range(lo, n + 1):
            if a == n:
                yield (a,)
            elif a <= n - a:
                for tail in partitions(n-a, a):
                    yield (a,) + tail

def main(M=28, Z=100):
    failures = []
    count = 0
    for m in range(2, M+1):
        fm = factorial(m)
        stats = [(p, prod(x+1 for x in p), prod(factorial(x+1) for x in p))
                 for p in partitions(m)]
        for z in range(3, Z+1):
            b = comb(m+z-3, m)
            target = factorial(m+z-1)//factorial(z)
            for p, q, w in stats:
                count += 1
                if min(fm*q, b*w) > target:
                    failures.append((m,z,p))
                    assert m in (2,3) and m+z-1 <= 7
    expected = [(2,3,(2,)), (2,4,(1,1)), (2,4,(2,)), (2,5,(1,1)),
                (2,6,(1,1)), (3,3,(3,)), (3,4,(1,1,1)), (3,4,(1,2)),
                (3,5,(1,1,1))]
    if M >= 3 and Z >= 6:
        assert failures == expected, failures
    print(f"{count} exact partition comparisons; exceptional cells: {failures}")

if __name__ == '__main__':
    main(*map(int, sys.argv[1:]))
