#!/usr/bin/env python3
"""Exact rational certificate; Python standard library only.

No numerical optimizer or floating-point arithmetic is used.
The analytic input is the usual Weil bound for additive polynomial sums.
"""
from fractions import Fraction as Q
from math import factorial

GRID = 1024
HARMONICS = ((1, Q(966, 1000)), (3, -Q(30, 1000)), (5, Q(4, 1000)))
LAMBDA = Q(3832, 1000)
BETA = Q(93932, 100000)
PI0 = Q(314159265, 100000000)
PI_ERROR = Q(1, 100000000)


def arctan_interval(d, terms):
    """Even alternating partial sum is a lower bound; next term upper."""
    assert terms % 2 == 0
    low = sum((Q((-1)**j, (2*j+1)*d**(2*j+1)) for j in range(terms)), Q())
    return low, low + Q(1, (2*terms+1)*d**(2*terms+1))


def cos_approx(h, j):
    # cos(pi*h*j/GRID) equals cos(pi*u), 0 <= u <= 1.
    v = (h*j) % (2*GRID)
    u = Q(min(v, 2*GRID-v), GRID)
    t = PI0*u
    return sum(((-1)**i*t**(2*i)/factorial(2*i) for i in range(11)), Q())


def check_continuous_certificate():
    # Machin's identity pi = 16 atan(1/5) - 4 atan(1/239).
    l5, u5 = arctan_interval(5, 16)
    l239, u239 = arctan_interval(239, 4)
    pi_low, pi_high = 16*l5-4*u239, 16*u5-4*l239
    assert PI0-PI_ERROR < pi_low < pi_high < PI0+PI_ERROR < Q(22, 7)
    assert sum(abs(a) for _, a in HARMONICS) == 1
    # Taylor polynomial through degree 21 (odd coefficient zero) and Lipschitz.
    cos_error = PI_ERROR + Q(22, 7)**22/factorial(22)
    # |F''| <= pi^2 sum |a_h| h^2 + 2 lambda < 22.
    assert Q(22,7)**2 * sum(abs(a)*h*h for h,a in HARMONICS) + 2*LAMBDA < 22
    interp_error = Q(22, 8*GRID*GRID)
    for j in range(GRID+1):
        x = Q(j, GRID)
        g = LAMBDA*x*x + sum(a*cos_approx(h,j) for h,a in HARMONICS)
        assert g - cos_error - interp_error >= BETA, (j, g-BETA)
    return GRID+1


def threshold(degree):
    return (Q(degree-1)/(BETA-LAMBDA/9))**2


def primes_upto(n):
    return [p for p in range(2,n+1) if all(p%d for d in range(2,1+int_sqrt(p)))]


def int_sqrt(n):
    from math import isqrt
    return isqrt(n)


def impossible_variance(p, d, v):
    # beta - 4 lambda v/p^2 > (d-1)/sqrt(p), exact squared comparison.
    t = BETA - 4*LAMBDA*Q(v,p*p)
    return t > 0 and p*t*t > (d-1)**2


def minimum_variance(p,d):
    # v >= 0 integer, monotone excluded initial segment.
    lo, hi = -1, p*p
    assert not impossible_variance(p,d,hi)
    while hi-lo>1:
        m=(lo+hi)//2
        if impossible_variance(p,d,m): lo=m
        else: hi=m
    return hi


if __name__ == '__main__':
    print('PASS exact continuous grid nodes:', check_continuous_certificate())
    c=BETA-LAMBDA/9
    assert c > 0 and 137*c*c > 36
    print('All degree-7 profiles: p <=', threshold(7).numerator//threshold(7).denominator)
    assert 97*c*c > 25
    print('All degrees <=6: p <=', threshold(6).numerator//threshold(6).denominator)
    print('p  min_v  smallest_n  largest_n  max_total_slack')
    for p in primes_upto(136):
        if p<97: continue
        v=minimum_variance(p,7)
        ns=[n for n in range(1,(p-1)//2+1) if n*(p-n)>=9*v]
        print(p, v, min(ns) if ns else '-', max(ns) if ns else '-', (p*p-1)//4-9*v)
    # Exact endpoint exclusion; applies to every p>=137 by the continuous bound.
    for p in [137,139]:
        assert 9*minimum_variance(p,7) > (p*p-1)//4
    print('PASS cutoff and integer variance gates')
