#!/usr/bin/env python3
"""Exact witnesses for the unrestricted opposite-sign k-factor residual.
No external dependencies. This is not a logarithmic-window or literal-block counterexample.
"""
from math import gcd, isqrt, lcm

def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))

def prime_factors(n):
    out = []
    d = 2
    while d*d <= n:
        if n % d == 0:
            out.append(d)
            while n % d == 0:
                n //= d
        d += 1
    if n > 1:
        out.append(n)
    return out

def phi(n):
    result = n
    for d in prime_factors(n):
        result = result // d * (d-1)
    return result

def exact_order(p, d):
    assert prime(p) and (p-1) % d == 0
    assert pow(2,d,p) == 1
    assert all(pow(2,d//ell,p) != 1 for ell in prime_factors(d))
    return d

def block(p):
    assert prime(p)
    i = sum(prime(x) for x in range(2,p))
    n = 2
    while n*(n+1)//2-1 <= i:
        n += 1
    assert n*(n-1)//2-1 <= i < n*(n+1)//2-1
    return i,n

def check(e,K,t,expected_p,expected_q):
    assert e > 1 and e % 2 == 1 and e % 3 != 0 and t in (-1,1) and K > 0
    assert 4*phi(e) > 3*e
    a,h = 2**e,2*e
    p,q = 1+h*K,1+h*(K+1)
    assert (p,q) == (expected_p,expected_q)
    d_p = exact_order(p, h if t == 1 else e)
    d_q = exact_order(q, e if t == 1 else h)
    assert lcm(d_p,2) == lcm(d_q,2) == h
    assert (a+t)%p == (a-t)%q == 0
    m,n = (a+t)//p,(a-t)//q
    D = m-n
    assert D > 0 and D % 4 == 0 and (D-2*t)%h == 0
    r,s = (D-2*t)//h,D//4
    assert r > 0 and r%2 == 1 and 2*s == e*r+t
    assert n == r*p+2*t*K and m == r*q+2*t*(K+1)
    z = 4*e*s
    x,y = n*p,m*q
    assert 0 < x < y and x*y == a*a-1 and x+y == 2*a+2*z
    assert (y-x)%2 == 0
    v = (y-x)//2
    assert v*v == z*z+1+2*a*z and (v-t)%h == (v+t)%D == 0
    V,Y = (v-t)//h,(v+t)//D
    assert V > 0 and Y > 0
    assert (p,q,m,n) == (Y-e,Y+e,V+D//2,V-D//2)
    assert (p,q,m,n) == (gcd(x,a+t),gcd(y,a-t),gcd(y,a+t),gcd(x,a-t))
    k = 2*K
    assert x == (1+e*k)*(r+(e*r+t)*k)
    assert gcd(p,n) == 1 and (a*a-1)%p == (a*a-1)%n == 0
    assert p*n == x
    if t == 1:
        assert 2*s*p-e*n == 1
    else:
        assert e*n-2*s*p == 1
    bp,bq = block(p),block(q)
    assert bp[1] != bq[1]
    print(f'e={e} t={t:+d} K={K} k={k} p={p} q={q} ords=({d_p},{d_q}) '
          f'phi={phi(e)} r_bits={r.bit_length()} prime_indices=({bp[0]},{bq[0]}) '
          f'literal_blocks=({bp[1]},{bq[1]})')

if __name__ == '__main__':
    check(155,36,1,11161,11471)
    assert prime(557)
    check(557,3,-1,3343,4457)
    print('PASS: exact nonzero-k witnesses for both signs; no literal counterexample claimed')
