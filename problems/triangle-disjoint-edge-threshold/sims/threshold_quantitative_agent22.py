#!/usr/bin/env python3
"""Rational certificates for sharpened asymptotic threshold bounds.

Uses the original certificate's exact series and square-root enclosures.
The adaptive dyadic interval cover is exhaustive, not a sampling grid.
"""
from fractions import Fraction as Q
from itertools import product
from threshold_certificate_agent22 import (
    sum_upper, sqrt_upper, tri_lower, pow_plus_lower,
    pow_plus_upper, pow_minus_upper,
)


def gap(x, r):
    return 2 + 6*x*x - sum_upper(x, r, 20)


def tri_gap(x, r):
    return tri_lower(x)*pow_plus_lower(x, r, 19)-1


def check():
    # x > .12 for r <= 1.97 in the Goodman/Hölder necessary condition.
    assert gap(Q('.12'), Q('1.97')) > 0

    # Refine the previous lower 1.964, by alternating bounds on x and r.
    for r, x, r_next in [
        ('1.964', '.134906', '1.964095'),
        ('1.964095', '.1349039', '1.9640972'),
    ]:
        assert tri_gap(Q(x), Q(r)) > 0
        assert gap(Q(x), Q(r_next)) > 0
    low = Q('1.9640972')
    right = Q('.13490385')
    assert tri_gap(right, low) > 0

    # On a feasible profile r <= R, both Goodman and the degree-capping
    # inequality must hold; use monotonicity on each x,r rectangle.
    R = Q('1.964643')
    left = Q('.133')
    assert gap(left, R) > 0
    pending = [(left, right, low, R)]
    count = 0
    minmargin = Q(1)
    while pending:
        lo, hi, rlo, rhi = pending.pop()
        count += 1
        if tri_gap(lo, rlo) > 0:
            continue
        F = sum_upper(hi, rhi, 20) - 2 - 6*hi*hi
        if F < 0:
            continue
        # All potentially feasible x,r have V <= F/24.
        vmax = F/24
        qmax = (1-lo)/2; qmin = (1-hi)/2
        U = 1/(8*pow_plus_lower(lo, rlo, 19))
        target = (1+3*lo*lo)/4 - U
        best = Q(1)
        for s in [Q(0), Q('.00032')]:
            D = qmax+s
            f = 2*D**3+(1-2*D)**3
            rhs = f - 3*qmin*s + 3*sqrt_upper(
                (qmax*qmax+vmax)*(vmax+s*s), 10**18)
            best = min(best, rhs)
        if target > best:
            minmargin = min(minmargin, target-best)
            continue
        # Cover both halves, never accept merely sampled points.
        assert max(hi-lo,rhi-rlo) > Q(1,10**13), ('not excluded',lo,hi,rlo,rhi)
        if hi-lo >= rhi-rlo:
            mid = (lo+hi)/2
            pending.extend([(lo,mid,rlo,rhi),(mid,hi,rlo,rhi)])
        else:
            mid = (rlo+rhi)/2
            pending.extend([(lo,hi,rlo,mid),(lo,hi,mid,rhi)])
    print('degree-capping exclusion: nodes', count,
          'minimum certified positive margin', float(minmargin))

    # Improved irregular three-block strict witness.
    a = Q('.43376723'); b = 1-a
    p = Q('.566406220240366'); x = 2*p-1
    r = Q('1.96519351'); z = p-2*a*b
    sizes = [a,b/2,b/2]; w = 2*z/b**2
    M = [[Q(0), Q(1), Q(1)], [Q(1), Q(0), w], [Q(1), w, Q(0)]]
    assert 0 < w < 1
    def density(M):
        return sum(sizes[i]*sizes[j]*M[i][j] for i,j in product(range(3),repeat=2))
    def tri(M):
        return sum(sizes[i]*sizes[j]*sizes[k]*M[i][j]*M[j][k]*M[k][i]
                   for i,j,k in product(range(3),repeat=3))
    assert density(M) == p
    A = tri(M); B = tri([[1-v for v in row] for row in M])
    D = a*b*b+b*(a+z/b)**2
    assert A == 3*a*z and B == 1-3*p+3*D-A
    da = 1-8*A*pow_plus_upper(x,r,20)
    db = 1-8*B*pow_minus_upper(x,r,20)
    assert da > 0 and db > 0
    print('strict upper witness: r',r, 'margins',float(da),float(db))
    print('PASS: 1.964643 < L < 1.96519351')

if __name__ == '__main__':
    check()
