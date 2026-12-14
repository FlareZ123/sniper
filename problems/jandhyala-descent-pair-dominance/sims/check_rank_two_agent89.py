#!/usr/bin/env python3
"""Independent exact marked-composition checks and rank-two asymptotic diagnostics.
No external dependencies. The all-n proof is analytic; these are finite tests.
"""
from collections import Counter
from fractions import Fraction
from math import comb, sqrt
from decimal import Decimal, localcontext


def compositions(n):
    if n == 0:
        yield ()
    else:
        for a in range(1, n+1):
            for tail in compositions(n-a):
                yield (a,) + tail


def c3(m):
    """Three ordered, possibly empty, ordinary compositions of total m."""
    if m == 0:
        return 1
    return ((m*m+9*m+14) * (1 << m)) // 16


def witness(a, b):
    w = len(b)
    L = sum(min(2, x) for x in b)
    return sum(x <= w and y <= w and x+y > L
               for i, x in enumerate(a) for y in a[i+1:])


def expected_numerator(n):
    """Sum Y over every ordered pair of compositions of n, exactly."""
    v = [c3(m) for m in range(n+1)]
    s0, s1 = [0], [0]
    for i, x in enumerate(v):
        s0.append(s0[-1]+x)
        s1.append(s1[-1]+i*x)
    total = 0
    for q in range(n+1):
        for d in range(1, (n-q)//2+1):
            R = n-q-2*d
            if not q or not R:
                continue
            lo, hi = max(0, R-q), R
            marked = (q-R+1)*(s0[hi]-s0[lo]) + s1[hi]-s1[lo]
            ways = comb(q+d, q)*comb(R+d-1, d-1)
            total += ways*marked
    return total


def dominates(a, b):
    """Return A <= B' in dominance, with A and B sorted internally."""
    a = sorted(a, reverse=True)
    total = 0
    for r, x in enumerate(a, 1):
        total += x
        if total > sum(min(r, y) for y in b):
            return False
    return True


def exact_small():
    for n in range(1, 10):
        allc = list(compositions(n))
        obs = 0
        bad = 0
        for b in allc:
            q = b.count(1)
            w = len(b)
            R = n-2*w+q
            expect = sum((q-j+1)*c3(R-j) for j in range(1, min(q,R)+1))
            actual = sum(witness(a,b) for a in allc)
            assert actual == expect, (n,b,actual,expect)
            obs += actual
            for a in allc:
                v = not dominates(a,b)
                if v:
                    assert len(a)+len(b) <= n
                bad += v
        assert obs == expected_numerator(n)
        print('small', n, 'pairs', len(allc)**2, 'Y-sum', obs, 'ordered violation', bad)


def diagnostics():
    with localcontext() as c:
        c.prec = 70
        rho = (Decimal(3)+Decimal(5).sqrt())/8
        C = (Decimal(36)-16*Decimal(5).sqrt())/25
        for n in (16,32,64,100,200,400):
            e = Decimal(expected_numerator(n))/Decimal(4**(n-1))
            norm = 4*e/(Decimal(n)**3 * rho**n)
            print('n', n, '4E[Y]/(n^3 rho^n)', f'{norm:.12f}', 'target', f'{C:.12f}')


if __name__ == '__main__':
    exact_small()
    diagnostics()
