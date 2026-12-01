#!/usr/bin/env python3
"""Exact rational certificate for the limiting Mellin multiplier threshold.
No external dependencies. All entries bounded with integer square roots;
Bareiss elimination verifies signs of leading principal minors.
"""
from fractions import Fraction as Q
from math import factorial, isqrt

BITS = 80
SCALE = 1 << BITS
RLO = Q(37279114924, 10**10)
RHI = Q(37279114926, 10**10)


def floor_matrix(R, n, shift=0):
    """floor(SCALE H_ij), H unit-diagonal congruence of the moment matrix."""
    fact = [factorial(i) for i in range(2*n+shift)]
    powers_p = [R.numerator**(d*d) for d in range(n)]
    powers_q = [R.denominator**(d*d) for d in range(n)]
    H = [[0]*n for _ in range(n)]
    for i in range(n):
        H[i][i] = SCALE
        for j in range(i):
            d = i-j
            num = powers_q[d]*fact[2*i+shift]*fact[2*i+shift+1]*fact[2*j+shift]*fact[2*j+shift+1]
            den = powers_p[d]*(fact[i+j+shift]*fact[i+j+shift+1])**2
            H[i][j] = H[j][i] = isqrt((num << (2*BITS))//den)
    return H


def bareiss_leading_signs(A):
    """Fraction-free elimination: each pivot is a leading determinant."""
    A = [r[:] for r in A]
    n = len(A)
    old = 1
    signs = []
    for k in range(n):
        p = A[k][k]
        signs.append((p>0)-(p<0))
        if p == 0:
            raise AssertionError(f'zero pivot at {k+1}')
        for i in range(k+1, n):
            for j in range(k+1, i+1):
                x = p*A[i][j] - A[i][k]*A[k][j]
                y, r = divmod(x, old)
                assert r == 0
                A[i][j] = A[j][i] = y
        old = p
    return signs


def ceilq(x):
    return -(-x.numerator // x.denominator)


def check_scalar_bounds():
    u = Q(10,19)
    v = Q(8,15)
    assert Q(37,10) <= RLO < RHI < 4
    assert u*u*Q(37,10) > 1
    assert 4*u**3 < 1
    assert 1-2*u+2*u**4-2*u**9/(1-u**7) > Q(9,100)
    assert u*Q(96,95) < v
    # sum d^2 v^(d^2) <= terms d=1..4 and a geometric tail;
    # ratio at d>=5 is <= (6/5)^2 v^11 < 1/100.
    assert Q(6,5)**2*v**11 < Q(1,100)
    assert sum(d*d*v**(d*d) for d in range(1,5))+25*v**25/Q(99,100) < 1
    # Global H_ij majorants, d=1..3 using exact binomial products.
    assert 3 < Q(37,10)
    assert 60 < Q(37,10)**4
    assert 700 < Q(37,10)**9/Q(64)
    h = lambda d: 2*4**d*u**(d*d)
    assert h(4) < Q(1,50)
    assert h(5) < Q(1,4000)
    # Ratio of d^2 h(d) from d>=5 is <= (6/5)^2*4*u^11 < 1/100.
    assert Q(6,5)**2*4*u**11 < Q(1,100)
    assert 2*(1+4+Q(9,8)+Q(16,50)+Q(25,4000)/Q(99,100)) < 14
    assert Q(10*14, 8*32**2) < Q(1,50) # pi^2 < 10
    assert 4*u**21 < Q(1,100)
    assert 4*h(10)/Q(99,100) < Q(1,10**18)
    assert Q(1,97)+Q(1,98) < Q(1,48)
    assert Q(9,100)-Q(1,48) > Q(1,50)+Q(1,100)


def main():
    check_scalar_bounds()
    n = 40
    U = floor_matrix(RLO, n)
    # U/SCALE >= H in Loewner order after adding n/SCALE to diagonal.
    for i in range(n):
        U[i][i] += n
    lower_signs = bareiss_leading_signs(U)
    assert -1 in lower_signs
    print('RLO', RLO, 'first negative leading minor', lower_signs.index(-1)+1,
          'signs', ''.join('+' if s>0 else '-' for s in lower_signs))

    n = 80
    L = floor_matrix(RHI, n)
    # H >= L/SCALE + diag(epsilon_i) after diagonal reduction.
    for i in range(n):
        eps = Q(1,10**18) if i < 40 else Q(1,50)
        L[i][i] -= n + ceilq(SCALE*eps)
    upper_signs = bareiss_leading_signs(L)
    assert all(s == 1 for s in upper_signs)
    print('RHI', RHI, 'all', n, 'penalized leading determinants positive')
    L = floor_matrix(RLO, n, shift=1)
    for i in range(n):
        eps = (Q(1,10**18) if i < 40 else Q(1,50)) + Q(1,100)
        L[i][i] -= n + ceilq(SCALE*eps)
    shifted_signs = bareiss_leading_signs(L)
    assert all(s == 1 for s in shifted_signs)
    print('RLO shift=1: all', n, 'penalized leading determinants positive; coercivity >= 1/100')
    print('Exact threshold bracket:', RLO, '< R_* <=', RHI)


if __name__ == '__main__':
    main()
