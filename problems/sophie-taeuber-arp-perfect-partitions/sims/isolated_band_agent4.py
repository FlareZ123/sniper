#!/usr/bin/env python3
"""Exact aggregate tests, not geometric tiling certificates."""
from math import gcd, isqrt

def is_prime(n):
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    return all(n % d for d in range(3, isqrt(n) + 1, 2))

def check(t):
    assert t >= 29 and t % 12 in (5, 9)
    n = t**3 + 2
    assert 3*(t+1)**2 % 4 == 0
    assert (3*t*t-10*t+15) % 8 == 0
    r = 3*(t+1)**2//4
    m = (3*t*t-10*t+15)//8
    q = 3*(t*t-2*t+3)
    w = 2*t
    z = 2*t**3-4*t*t+7*t
    T = 8*t*t*(t*t-2*t+3)
    assert 1 < m < r and n < z-w < z < 2*n
    assert gcd(n, r*w) == 1
    assert q == r+6*m-3
    assert (2*q+3)*w == 6*z
    assert T == w*(2*z-w)
    assert 3*T == 2*q*w*w
    E = 6*z*z-(r+6*m)*T
    assert 2*E == 3*w*w
    assert r*T-6*n*n == 18*t*t-24
    assert z*z-n*n-m*T == 4*(t*t-1)
    groups = [(1,T), (m-1,(z-w)**2-n*n), (r-m,7*n*n-z*z)]
    assert sum(k for k, s in groups) == r
    assert sum(s for k, s in groups) == 6*n*n
    lo, hi = T, T
    for k,s in groups:
        a,b = divmod(s,k)
        assert k*a+b == s and a>0
        lo = min(lo,a)
        hi = max(hi,a+bool(b))
    assert T-59 <= lo <= hi <= T+12 and hi-lo <= 71
    return n,r,w,m,hi-lo

if __name__ == "__main__":
    tested = 0
    max_defect = 0
    for t in range(29, 10001):
        if t % 12 in (5,9):
            *_,D = check(t)
            max_defect = max(max_defect,D)
            tested += 1
    for t in (29, 45, 65, 69, 1001):
        n,r,w,m,D = check(t)
        assert is_prime(n)
        print(f"prime side {n}: r={r}, w={w}, m={m}, assigned D={D}")
    print(f"PASS {tested} parameter values, max assigned defect {max_defect}")
