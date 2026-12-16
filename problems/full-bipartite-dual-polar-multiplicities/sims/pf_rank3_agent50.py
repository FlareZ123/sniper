#!/usr/bin/env python3
"""Exact rank-three E=2 maximal PF order; standard library only.

The analytic theorem reduces the answer to a 3x3 complete-symmetric
Jacobi--Trudi determinant at n=floor(pi/theta).  The integer dyadic
recurrence finds n without floating point or evaluating a transcendental.
"""
import argparse
from itertools import chain


def coeff(q):
    a = q*q+q+1
    b = 3*q**3+2*q*q+2*q-1
    c = 6*q**3+1
    return [1, a, b, c, b, a, 1]


def cubic_scaled(q, x, S):
    # S^3 f_q(x/S)
    return (x**3 - (q*q+q+1)*x*x*S
            + (3*q**3+2*q*q+2*q-4)*x*S*S
            + (-6*q**3+2*q*q+2*q+1)*S**3)


def lambda_interval(q, bits):
    S = 1 << bits
    lo, hi = 19*S//10, 2*S
    assert cubic_scaled(q, lo, S) < 0 < cubic_scaled(q, hi, S)
    while hi-lo > 1:
        m = (lo+hi)//2
        v = cubic_scaled(q, m, S)
        if v == 0:
            return S, m, m
        if v < 0:
            lo = m
        else:
            hi = m
    return S, lo, hi


def first_quadratic_negative(q):
    # H_j=sin((j+1)theta)/sin(theta). The small root has no
    # integral pi/theta, so every H_j through its first negative is nonzero.
    bits = 32
    while True:
        S, lo, hi = lambda_interval(q, bits)
        u, v = S, S  # H_0
        l, h = lo, hi  # H_1
        j = 1
        while l > 0:
            # Current H_j positive, so interval multiplication is monotone.
            nl = lo*l//S-v
            nh = -((-hi*h)//S)-u
            u, v, l, h = l, h, nl, nh
            j += 1
        if h < 0:
            return j, bits
        bits *= 2


def complete(q, n):
    m = coeff(q)
    H = [1]
    for i in range(1, n+1):
        H.append(sum((-1)**(k-1)*m[k]*H[i-k]
                     for k in range(1, min(6, i)+1)))
    return H


def det3(a,b,c,d,e,f,g,h,i):
    return a*e*i+b*f*g+c*d*h-c*e*g-b*d*i-a*f*h


def central_from_h(H, n):
    return det3(*(H[n+j-i] for i in range(3) for j in range(3)))


def maximal(q):
    assert isinstance(q, int) and q >= 11
    n, bits = first_quadratic_negative(q)
    H = complete(q, n+2)
    C = central_from_h(H, n)
    return n-int(C<0), n, bits


def independent_solid_scan(q, n):
    # Independent integer Desnanot--Jacobi check; stops at the predicted
    # first negative. No floating-point operation enters the check.
    m = coeff(q)
    d0, d1 = [1]*7, m
    checked = 0
    for r in range(2, n+2):
        d2 = [1]
        for i in range(1,6):
            v, rem = divmod(d1[i]**2-d1[i-1]*d1[i+1], d0[i])
            assert rem == 0
            d2.append(v)
        d2.append(1)
        checked += 5
        if r < n:
            assert min(d2)>0
        elif r == n:
            assert all(d2[i]>0 for i in (0,1,2,4,5,6))
            H = complete(q, n+3)
            assert d2[3] == central_from_h(H, n)
            if d2[3]<0:
                return n-1, checked
        else:
            assert d2[3]<0
            return n, checked
        d0, d1 = d1, d2
    raise AssertionError('missing negative center')


def scalar_checks():
    # For q=11+v, v>=0 the displayed bracket polynomials have
    # coefficients of the required signs. Recover by elementary
    # finite differences of integer-scaled polynomial values and
    # compare the displayed coefficients at enough exact points.
    polys = [
        (1000, 19, 10, [-113571,-58530,-7710,-300]),
        (1, 2, 1, [261,46,2]),
    ]
    for v in range(8):
        q = v+11
        for scale,x,S,c in polys:
            assert scale*cubic_scaled(q,x,S) == S**3*sum(a*v**j for j,a in enumerate(c))
        assert cubic_scaled(q,3*q,1) == 23728+6502*v+593*v*v+18*v**3
        assert 8*cubic_scaled(q,9*q,2)==8*(-14347-74719*v-19775*v*v-1785*v**3-54*v**4)
        assert cubic_scaled(q,q*q+q+1,1)==557928+246642*v+43595*v*v+3851*v**3+170*v**4+3*v**5
    # Uniform tail bound E(n)=19*3^9*(n+1)/(4*32^n):
    # E(9)<1/16 and E(n+1)/E(n)<1 for n>=9.
    assert 16*19*3**9*10 < 4*32**9
    assert 2*11 < 32*10
    assert 2*33**4 < 4*32**4  # (33/32)^4 < 2
    assert 4*4 < 31             # delta < theta/4


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('q', nargs='*', type=int)
    ap.add_argument('--check', action='store_true')
    args=ap.parse_args()
    if args.check:
        scalar_checks()
        qs=list(chain(range(11,201), (250,500,1000,2000,3008,3009,3010,5000,6367,6368,6369)))
        count=0; delayed=[]; maxbits=0
        for q in qs:
            R,n,bits=maximal(q)
            R2,c=independent_solid_scan(q,n)
            assert R==R2
            count+=c;maxbits=max(maxbits,bits)
            if R==n: delayed.append(q)
        assert {26,3009,6368}.issubset(delayed)
        print(f'PASS {len(qs)} exact q values, {count} solid tests, maxbits={maxbits}; delayed={delayed}')
    for q in args.q:
        R,n,bits=maximal(q)
        print(f'q={q}: R={R}, n={n}, root precision={bits} bits')


if __name__=='__main__':
    main()
