#!/usr/bin/env python3
"""Exact arithmetic certificate for folded-cube domination prime obstruction."""
from math import comb, factorial, isqrt

def prime(p):
    return p >= 2 and all(p % j for j in range(2, isqrt(p) + 1))

def kernel(m, r):
    num = factorial(2*r)*factorial(2*m-2*r)
    den = factorial(r)*factorial(m-r)*factorial(m)
    k, rem = divmod(num, den)
    assert rem == 0
    return (-1)**r*k

def bad(n, p):
    m = n//2-1
    return [2*r+1 for r in range(m+1)
            if kernel(m,r)%p or (n-2*(2*r+1))%p == 0]

def intersection(n, e, D):
    D = set(D)
    return sum(comb(e,a)*comb(n-e,b)
               for a in range(e+1) for b in range(n-e+1)
               if a+b in D and e-a+b in D)

for n in range(20,224,4):
    m = n//2-1
    for r in range(m+1):
        c = sum((-1)**j*comb(2*r,j)*comb(2*m-2*r,m-j)
                for j in range(max(0,2*r-m), min(2*r,m)+1))
        assert c == kernel(m,r)
    A,p = min((sum(comb(n,d) for d in bad(n,p)),p)
              for p in range(3,2*m+2) if prime(p))
    if n not in (24,32):
        assert m*A < 2**(n-1), (n,p,A)
        print(n,p,m*A,2**(n-1))
    elif n == 24:
        p=7
        D=bad(n,p)
        A=sum(comb(n,d) for d in D)
        I=[intersection(n,e,D) for e in range(2,13,2)]
        assert m*A-(m//2)*min(I)<2**(n-1)
        print('n=24 pair certificate:', D,A,I,m*A-(m//2)*min(I),2**(n-1))
    else:
        print('n=32 unresolved by this certificate:',p,A)
