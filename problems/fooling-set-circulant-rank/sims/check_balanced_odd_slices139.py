#!/usr/bin/env python3
"""Finite diagnostics for the all-coprime-odd balanced-slice lemma.
The manuscript supplies the unbounded proof. All comparisons are integer exact.
"""
from math import gcd, isqrt


def main():
    pairs = constant = delta = 0
    for N in range(3, 152, 2):
        for r in range(3, 152, 2):
            if gcd(N, r) != 1:
                continue
            pairs += 1
            for k in range(r + 1):
                e = k % 2  # inverse-closed subset includes the origin iff odd
                skew_l = k*(4*r-2*r*N+3*N)-e*r*N
                skew_r = 2*r*r-r*N*(r-1)
                delta_l = 2*k*(3*N-r*N+r)-2*e*r*N
                delta_r = 2*r*N-r*r*N+r*r
                assert (skew_l-skew_r) % N == (-2*r*(r-2*k)) % N
                assert (skew_l-skew_r) % r == 3*N*k % r
                assert (delta_l-delta_r) % N == (-r*(r-2*k)) % N
                assert (delta_l-delta_r) % r == 6*N*k % r
                assert skew_l != skew_r and delta_l != delta_r, (N,r,k)
                constant += 2
            for k in range(N + 1):
                l = (2*N-r*N+r)*(2-r)*N
                h = 2*(N-r*k)*((r-1)*N-r*k)
                assert (l-h) % r == 6*N*N % r
                assert l != h, (N,r,k)
                delta += 1
    pell = 0
    for N in range(5, 1000001, 2):
        if N % 3 == 0:
            continue
        x = N*(N-2)
        if x % 3 == 0:
            j = isqrt(x//3)
            assert 3*j*j != x, N
        pell += 1
    # Coprimality is genuinely needed: N=r=3, distinguished skew mean zero,
    # A1=A2=0, b1=-b0, b2=0 gives an opposite-product-zero pair.
    b0 = [1,1,-2]  # 3 times (mu-H)
    b1 = [-x for x in b0]
    b2 = [0]*3
    assert sum(b0) == sum(b1) == sum(b2) == 0
    assert all(b0[i]+b1[i]+b2[i] == 0 and b1[i]*b2[-i % 3] == 0 for i in range(3))
    print(f'PASS {pairs} coprime odd pairs, {constant} constant-slice equations, {delta} delta equations, {pell} Pell checks; noncoprime control')

if __name__ == '__main__':
    main()
