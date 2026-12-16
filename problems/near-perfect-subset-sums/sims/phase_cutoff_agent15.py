#!/usr/bin/env python3
"""Exact arithmetic certificate for the 71r cutoff and asymptotic 281r/4.
No external packages, numerical logs, floating point or unbounded enumeration.
The manuscript proves all necessary inequalities and the infinite tail.
"""
from fractions import Fraction as Q
from math import comb


def log_unit(x, n=20):
    assert 1 <= x <= 2
    z = (x - 1) / (x + 1)
    s = 2 * sum((z ** (2*j+1) / (2*j+1) for j in range(n)), Q(0))
    tail = 2*z**(2*n+1) / ((2*n+1)*(1-z*z))
    return s, s+tail


def log_interval(x):
    x = Q(x)
    assert x > 0
    if x < 1:
        l, h = log_interval(1/x)
        return -h, -l
    j = 0
    while x > 2:
        x /= 2
        j += 1
    l, h = log_unit(x)
    l2, h2 = log_unit(Q(2))
    return l+j*l2, h+j*h2


def entropy_lower(c):
    return c*log_interval(c)[0] - (c-1)*log_interval(c-1)[1]


def positive(R, r, atmost):
    # q_n = n! [z^n] exp((2R+2*atmost)z)(1-z)^(R+2*atmost)
    if R <= 0:
        return False
    a, b = 1, R
    for n in range(2, r+1):
        a, b = b, (R+n-1)*b - (2*R+2*atmost)*(n-1)*a
        if b <= 0:
            return False
    return True


def upper(r, atmost):
    lo, hi = 0, 6*r
    assert positive(hi, r, atmost)
    while lo+1 < hi:
        mid = (lo+hi)//2
        if positive(mid, r, atmost):
            hi = mid
        else:
            lo = mid
    assert positive(hi, r, atmost)
    return hi


def finite(atmost):
    methods = [0, 0, 0]
    for r in range(2, 601):
        R = upper(r, atmost)
        k, m = r-1, 71*r
        if m >= R*R+3:
            methods[0] += 1
            continue
        C, B = comb(m,k), comb(R+k-1,k)
        if 2*C > 5*B*B:
            methods[1] += 1
            continue
        S = R+2*atmost
        # |e_k| < (37/4)^k (1071/1000)^S (11/10)^atmost
        assert 2*C*4**(2*k)*1000**(2*S)*10**(2*atmost) > (
            5*37**(2*k)*1071**(2*S)*11**(2*atmost)), (atmost,r,R)
        methods[2] += 1
    print('finite', 'at-most' if atmost else 'exact', methods)


def main():
    assert Q(4,70)+Q(69,136) < Q(3,5)
    assert Q(583,100) > 3 and ((Q(583,100)-3)/2)**2 > 2
    # Rational upper bound on e: first 11 terms plus geometric remainder.
    term = Q(1)
    ep = term
    for j in range(1,11):
        term /= j
        ep += term
    # terms from 1/11! onwards have consecutive ratio <= 1/12.
    ep += (term/11)*Q(12,11)
    eupper = Q(271829,100000)
    assert ep < eupper
    assert Q(17,5)*eupper < Q(37,4)
    assert eupper**5 * Q(12,17)**12 < Q(1071,1000)**12
    assert 1+Q(5,17)**2 < Q(11,10)
    assert 1+Q(5,17)**2 < Q(9,8)
    Dlo = Q(5,12)+log_interval(Q(12,17))[0]
    Dhi = Q(5,12)+log_interval(Q(12,17))[1]
    assert 0 < Dlo <= Dhi < Q(7,100)
    Fhi = log_interval(Q(17,5))[1]+1+Q(583,100)*Dhi
    assert entropy_lower(Q(71))-2*Fhi > Q(1,100)
    assert entropy_lower(Q(281,4))-2*Fhi > 0
    # At u=600, (16/(45e))*exp(u/100)/sqrt(u) > 1:
    assert Q(16,135)*Q(5,2)**6 > 25
    assert 25**2 > 600
    finite(0)
    finite(1)
    print('PASS: 1198 finite radii, all rational tail and constant checks')


if __name__ == '__main__':
    main()
