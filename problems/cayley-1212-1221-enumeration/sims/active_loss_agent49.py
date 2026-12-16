#!/usr/bin/env python3
"""Exact recurrence checks for the all-active top-stratum loss theorem.

The growth constants and concentration results are proved analytically in
active-loss-growth-agent49.md. No finite computation is used as an
asymptotic certificate.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from math import factorial


def forward(m, D=None, u=1, initial=(1, 1)):
    """Weights include u**(sum of discarded opposite-side gaps)."""
    a = {initial: 1}
    for _ in range(m):
        b = defaultdict(int)
        for (i, j), w in a.items():
            for d in range(min(j-1, D) + 1 if D is not None else j):
                b[i+2, j-d] += w*i*u**d
            for d in range(min(i-1, D) + 1 if D is not None else i):
                b[i-d, j+2] += w*j*u**d
        a = b
    return a


def total(a):
    return sum(i*j*w for (i, j), w in a.items())


@lru_cache(None)
def backward(m, i, j, D):
    if m == 0:
        return i*j
    h = max(1, j-D) if D is not None else 1
    k = max(1, i-D) if D is not None else 1
    return (i*sum(backward(m-1, i+2, a, D) for a in range(h, j+1))
            + j*sum(backward(m-1, b, j+2, D) for b in range(k, i+1)))


def integral_bounds(D, R=1000):
    """Rational bracket for integral_0^1 y/(1+...+y**D) dy."""
    h = D + 1
    lo = sum((F(1, (r*h+2)*(r*h+3)) for r in range(R+1)), F(0))
    hi = lo + F(1, h*h*R)
    return lo, hi


def main():
    # The published A37 uncut top coefficients at n=2,...,6.
    assert [2*total(forward(m)) for m in range(5)] == [2,12,132,2184,48844]
    checks = 0
    for i, j in [(1,1),(1,3),(2,5),(4,4)]:
        for m in range(9):
            a = forward(m, initial=(i,j))
            assert total(a) == backward(m, i, j, None)
            for D in [0,1,2,4,8]:
                b = forward(m, D, initial=(i,j))
                assert total(b) == backward(m,i,j,D)
                assert total(b) <= total(a)
                checks += 1
            for u in [F(1,2), F(2), F(3,2)]:
                b = forward(m, u=u, initial=(i,j))
                assert b == {(x,y): w*u**(i+j+2*m-x-y)
                             for (x,y),w in a.items()}
                checks += 1
    # No-loss walks: total transition weight is i+j+2q, at step q.
    for m in range(12):
        a = forward(m, 0)
        assert sum(a.values()) == 2**m*factorial(m)
        assert {i+j for i,j in a} == {2+2*m}
    for D in [0,1,2,4,8,16,32,64]:
        lo, hi = integral_bounds(D)
        assert F(1,6) < lo <= hi
        assert hi < F(1,6) + F(2,(D+1)**2)
        print(f'D={D:2d}: c_D in [{float(1/hi):.9f}, {float(1/lo):.9f}]')
    # Limiting single-loss frequencies and tail normalization.
    p = lambda d: F(12,(d+2)*(d+3)*(d+4))
    tail = lambda d: F(6,(d+2)*(d+3))
    for d in range(1000):
        assert p(d) == tail(d)-tail(d+1)
    for D in [0,1,3,10,100,999]:
        assert sum(p(d) for d in range(D+1))+tail(D+1)==1
        assert sum(d*p(d) for d in range(D+1)) == 2-F(6,D+3)-D*tail(D+1)
    print(f'PASS {checks} exact weighted/capped recurrence comparisons; '
          'five published top coefficients, no-loss identities, integral brackets and frequency telescoping')
    for m in [5,10,15,20,30,40]:
        print(f'm={m:2d}, (P_m/m!)^(1/m)={float(F(total(forward(m)),factorial(m)))**(1/m):.8f}')


if __name__ == '__main__':
    main()
