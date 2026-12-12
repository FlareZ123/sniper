#!/usr/bin/env python3
"""Exact scalar certificate for near-half primary reduction (Agent 100).
Analytic estimates in manuscript cover unbounded p,D; only four D=3
cases and p=11,D=4 are finite.  No floating point or set search.
"""
from fractions import Fraction as R
from math import isqrt


def F(m):
    return 1 + (m+1)**2//4


def T(s):
    return s*(s+1)//2


def Q(c, L):
    assert c >= 0 and L >= 1
    q, r = divmod(c, L)
    return 1 + (L-r)*(F(q)-1) + r*(F(q+1)-1)


def origin(M, N, m):
    B = min(N-1, (F(m)-1)//(M//N))
    assert B >= 1
    return isqrt(4*B-1)-1


def dense_m(M):
    return (m for m in range(1, isqrt(4*M-1)+1) if 2*F(m)>M+1)


def projects(p, D, m, j, s):
    M, N = p**D, p**j
    a = origin(M, N, m)
    c = max(0, s-a)
    e = min(c, p-2)
    return max(c+1, Q(c, N//p+p-2), Q(c-e, N//p)+e) >= M//N


def check_constants():
    # Near-half lower ratios for large lifted subgroups N > sqrt(M).
    assert R(51, 50)/3 + R(5, 77) < R(1, 2)
    assert R(51, 50)/6 + R(5, 21) < R(1, 2)
    assert (R(51, 50)+R(5, 7))/4 < R(1, 2)
    assert 11**3 > 6**4 and 11**5 > 400**2
    assert R(7, 5)*11**2 > 100
    # Small lifted subgroup: D >= 5, p >= 11.
    z = R(7, 10)-R(1, 40)-R(281, 4000)
    assert z == R(2419, 4000) and R(11, 4)*z*z > 1
    # D=4, p>=13, N = p**2 or N = p.
    z = R(7, 10)-R(12, 169)-(R(7, 5)+R(2, 169))/13
    assert z > 0 and R(13, 4)*z*z+z/2 > 1
    z = R(7, 10)-R(12, 169)-(R(7, 5)+R(2, 169))/39
    assert z > 0 and R(13, 4)*z*z > 1
    # D=3,p>=23,N=p.
    assert 23 > R(19, 4)**2
    z = R(7, 10)-R(88, 437)-(R(7, 5)+R(8, 437))/23
    assert z > 0 and R(23, 4)*z*z > 1
    # Signed-envelope subgroup obstruction at p>=11,N=p,ell>=3.
    assert 11**2 > 12*11-15


def check_small():
    counts = []
    for p,D in [(11,3),(13,3),(17,3),(19,3),(11,4)]:
        M = p**D
        k = isqrt(M)
        n_m = n_proj = n_failed = n_tri = n_possible = n_endpoint = 0
        for m in dense_m(M):
            n_m += 1
            for s in range(m//2-1,k):
                assert s > origin(M,M//p,m)
                for j in range(1,D):
                    n_proj += 1
                    if projects(p,D,m,j,s):
                        continue
                    n_failed += 1
                    assert D == 3 and j == 1, (p,D,m,j,s)
                    # If the lift is a line, it equals the generated
                    # subgroup of the offending nonempty V. The line's
                    # origin terms have support B>=max(F(a),(p+1)//2).
                    for a in range(origin(M,p,m)+1):
                        n_tri += 1
                        B = max(F(a),(p+1)//2)
                        if B >= p or 2**a < B:
                            continue
                        e = min(s-a,p-2-a*a//4)
                        if e < 0:
                            continue
                        n_possible += 1
                        assert B*(F(s-a-e)+e) >= T(s)+1, (p,D,m,s,a)
            if m in (2*k-1,2*k):
                for j in range(1,D):
                    n_endpoint += 1
                    assert projects(p,D,m,j,k-1), (p,D,m,j)
        counts.append((p,D,n_m,n_proj,n_failed,n_tri,n_possible,n_endpoint))
    return counts


if __name__ == '__main__':
    check_constants()
    print('rational constants: PASS')
    print('p D m_rows projection_rows failed_projections triangle_rows feasible_triangle_rows endpoint_rows')
    for row in check_small():
        print(*row)
    print('PASS: all finite exceptional rows; no residual near-half cases')
