"""Exact clique-product ordinary lower bound and harmonic ISC comparison.
The analytic tail is proved in clique-product-lower-critic.md.
"""
from math import isqrt
from fractions import Fraction
from functools import lru_cache


@lru_cache(None)
def cost(j, a):
    """Minimum blocker count of equal-block clique products on <=j rows."""
    if a <= 0:
        return 0
    assert j >= 2
    best = a*a  # one binary group
    for s in range(2, j+1):
        for x in range(1, (a+s-2)//(s-1)+1):
            rest = max(0, a-(s-1)*x)
            if rest and j//s < 2:
                continue
            best = min(best, s*(s-1)//2*x*x + cost(j//s, rest))
    return best


def m(j, b):
    lo, hi = 0, 2
    while cost(j, hi) <= b:
        hi *= 2
    while hi-lo > 1:
        mid = (lo+hi)//2
        if cost(j, mid) > b:
            hi = mid
        else:
            lo = mid
    return hi


def F(p, b):
    s = max(6, isqrt(12*b+8)+1)
    return max(2*p, (p*s+2)//3,
               s+sum(max(2, m(j, b)) for j in range(4, p+1)))


def H(p):
    return sum((Fraction(1, i) for i in range(1, p+1)), Fraction(0))


def tail(p, h):
    # q >= 4*p*p*(sqrt(h)-1/sqrt(3))**2 + 1/2, no floating arithmetic.
    def good(q):
        x = 4*p*p*(h+Fraction(1, 3))+Fraction(1, 2)-q
        return x <= 0 or x*x <= 64*p**4*h/3
    lo, hi = p-1, 4*p*p*h.__ceil__()+2
    assert good(hi)
    while hi-lo > 1:
        mid = (lo+hi)//2
        if good(mid):
            hi = mid
        else:
            lo = mid
    return hi


def upper(p, q, h):
    r = isqrt((q*h).__floor__())
    return min(q+p*t+(p*q*h/t).__floor__() for t in (max(1, r), r+1))


def threshold(p):
    h = H(p)
    T = tail(p, h)
    v = None
    lastbad = p-1
    for q in range(T):
        value = F(p, q)-q
        v = value if v is None else min(v, value)
        if q >= p and upper(p, q, h) >= 3*q+v:
            lastbad = q
    return lastbad+1, T


if __name__ == '__main__':
    expected = (115, 170, 228, 300, 385, 477, 578, 688, 813, 949,
                1088, 1244, 1409, 1589, 1776)
    for p, want in zip(range(6, 21), expected):
        start, T = threshold(p)
        assert start == want
        print(f'p={p} strict q>={start}; analytic tail={T} PASS', flush=True)
