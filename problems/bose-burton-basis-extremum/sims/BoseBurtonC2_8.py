#!/usr/bin/env python3
"""Exact scalar certificate for binary codimension two, ranks 10 through 120.
All inequalities use Fraction; only final diagnostic display rounds.
See im-results/binary-codimension-two-agent8.md for the analytic reductions.
"""
from fractions import Fraction as F
from math import comb, factorial
from functools import lru_cache


@lru_cache(None)
def C(k):
    z = F(1)
    for i in range(1, k+1):
        z *= 1-F(1, 2**i)
    return z


@lru_cache(None)
def K(d):
    return C(d)/(1-F(1, 2**d))**d


def p(r, j, d):
    """Flat completion factor relative to C_{r-2}. Invalid ranks have factor 0."""
    k = r-2
    if k-j+d < 0 or not 0 <= d <= min(j, 2):
        return F(0)
    n = r-j
    if d == 2:
        R = F(1)
    elif d == 1:
        R = 1-F(1, 3**n)
    else:
        R = 1-F(3, 3**n) if n >= 1 else F(0)
    return C(k-j+d)*R/C(k)


def dep_upper(t, j):
    """Upper count of dependent j-subsets with negative perturbation sign."""
    if j == 3:
        return F(t*(t-1), 6)
    if j > 2*t:
        return F(0)
    z, fall = F(0), 1
    for h in range(2, j+1):
        fall *= 2*t-h+2
        if h >= 3:
            z += F(fall, factorial(h))*comb(2*t-h, j-h)
    return z


def near_flat(r, t):
    """Upper bound on normalized signed basis difference; nondecreasing in t>=1."""
    M = 3*2**(r-2)
    assert p(r, 2, 0) >= p(r, 2, 1) >= p(r, 2, 2)
    b = F(M, r-1)*(p(r, 1, 0)-p(r, 1, 1))
    b += -p(r, 2, 1)+F(t-1, 2)*(p(r, 2, 0)-p(r, 2, 1))
    fac = F(1)
    for j in range(3, min(r, 2*t)+1):
        fac *= F(r-j+1, M)
        ps = [p(r, j, d) for d in range(3)]
        p0, p1, p2 = ps
        g = p2*(comb(t, j//2) if j%4 == 0 else 0)
        if p1 >= p2:
            H = sum(comb(t, h)*comb(t, j-2*h) for h in range(2, j//2+1, 2))
            g += (p1-p2)*H
        else:
            H = 3*comb(t, j)+3*sum(comb(t, h)*comb(t, j-2*h) for h in range(j//2+1))
            g += (p2-p1)*H
        g += max(F(0), p0-p2)*comb(t, j)
        g += max(ps)*dep_upper(t, j)
        b += fac*g/t
    return b


def far_gap(r, beta):
    """Lower bound on normalized uniform deficit minus flat benchmark.

    At j=0,1 use exact local gaps. For j>=2 use the Fourier/Jensen
    variance bound and the exact lower bound on local curvature.
    Returns a strict positive rational certificate and its final prefix depth.
    """
    m = 2**(r-2)
    M, N = 3*m, 4*m
    flat = C(r-2)*(1-F(3, 3**r))
    goal = K(r)-flat
    assert goal > 0
    L, n, d = M, N-1, r
    b = K(d-1)*(L*(L-F(L, n))**(d-1)-M*(M-1)**(d-1))/M**d
    L, n, d = M-1, 2*m-1, r-1
    ev = beta*m/3
    b += K(d-1)*(L*(L-F(L, n))**(d-1)-(m-1-ev)*(L-1)**(d-1)-(2*m+ev)*(L-2)**(d-1))/M**d
    a = F(2, 3)+F(4, 9)*beta
    H = F(1)
    for j in range(2, r-1):
        H *= 1-F(2**(j-1)-1, m)
        cap, d = 2**j, r-j
        L = M-cap+1
        assert H >= 0
        var = F(3*m, 4)*H*a**j-F(2**d, 2**d-1)*max((F(3*cap, 4)-j)**2, (F(cap, 4)-1)**2)
        if var <= 0 or 2*L < d*cap:
            break
        cur = F(d-1, 2)*(L-cap)**(d-3)*(2*L-d*cap)
        assert cur >= 0 and L >= cap
        b += K(d-1)*cur*var/M**d
        if b > goal:
            return b-goal, j, b/goal
    return b-goal, j, b/goal


def main():
    max_nf, min_ratio = F(-100), F(100)
    worst_nf = worst_ratio = None
    max_depth = 0
    for r in range(10, 121):
        m = 2**(r-2)
        t = 3*m//(2*r)
        a = F(t, m)
        beta = 3*a*(1-2*a)
        assert 0 < a < F(1, 4) and 0 < beta < F(1, 3)
        nf = near_flat(r, t)
        assert nf < 0, (r, 'near', nf)
        gap, J, ratio = far_gap(r, beta)
        assert gap > 0, (r, 'far', gap)
        if nf > max_nf:
            max_nf, worst_nf = nf, r
        if ratio < min_ratio:
            min_ratio, worst_ratio = ratio, r
        max_depth = max(max_depth, J)
        print(r, t, f'near={float(nf):.9f}', f'far_ratio={float(ratio):.9f}', f'J={J}')
    print('PASS 111 ranks; worst near-flat bound', worst_nf, float(max_nf),
          '; smallest far ratio', worst_ratio, float(min_ratio), '; max depth', max_depth)


if __name__ == '__main__':
    main()
