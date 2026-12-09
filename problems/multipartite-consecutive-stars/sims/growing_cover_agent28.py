#!/usr/bin/env python3
"""Integer arithmetic diagnostic for the Agent28 growing-cover criterion."""
from fractions import Fraction
from math import isqrt


def recursive_bound(p, Q, L):
    n = Q - 1
    f = (n // L) * n + n % L
    for j in range(2, p + 1):
        f = n + (j*n // L) * (f - L)
    return f


def parameters(k, p, L):
    r = k + p + 1
    # R(R+3)/2 > 2r+p(R-1), exact quadratic root, adjust strictly.
    b = 3 - 2*p
    rhs = 4*r - 2*p
    R = max(1, (isqrt(b*b + 4*rhs)-b)//2)
    while R*(R+b) <= rhs:
        R += 1
    assert R == 1 or (R-1)*(R-1+b) <= rhs
    return R + L, L


def check(k, p, Q, L):
    r, C = k+p+1, k*(k-1)
    R = Q-L
    M = k*k-2*k-2*p
    assert k >= 4*p+1 and 2*r < k*k+1
    assert (k-3*p+5)//2-(p-2) >= (3*p-1)*(p-1)
    assert C-2*p+1 > p*p
    assert R*(R+3)//2 > 2*r+p*(R-1)
    assert 3*p+(r//2)+Q <= k
    assert (p+1)*Q-L <= k+1
    assert M > recursive_bound(p,Q,L)


def main():
    assert Fraction(19*17,500)>Fraction(18,17)**3/2
    assert Fraction(49,50)*Fraction(49,363)**2>Fraction(6,343)
    for p,L,k0 in [(2,2,48),(3,7,116)]:
        for k in range(k0,100001):
            Q,L0=parameters(k,p,L)
            check(k,p,Q,L0)
        print(f'p={p}, k={k0}..100000: PASS')
    for p,L,R,k in [(2,2,15,48),(2,2,16,51),(3,7,24,116),(3,7,25,124),(3,7,26,135)]:
        print('base', p,R,recursive_bound(p,R+L,L),k*k-2*k-2*p)

if __name__ == '__main__':
    main()
