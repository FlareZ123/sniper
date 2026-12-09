#!/usr/bin/env python3
"""Exact diagnostics for the shifted half-binomial sign and prime budgets."""
from math import comb, prod, isqrt


def moments(c, h, gap):
    b = (c-1)//2
    return [sum((-1)**l * comb(c,l) * ((c-2*l)*h-gap)**n
                for l in range(b+1)) for n in range(c)]


def predicted_sign(c, n):
    k = c-n
    return (-1)**((k-1)//2 if k % 2 else k//2+1)


def primes(n):
    a = bytearray(b'\x01')*(n+1)
    a[:2] = b'\x00\x00'
    for p in range(2,isqrt(n)+1):
        if a[p]:
            a[p*p:n+1:p] = b'\x00'*((n-p*p)//p+1)
    return [i for i in range(2,n+1) if a[i]]


def run():
    count = 0
    for c in range(1,51):
        for h in range(2,18):
            for gap in range(1,h):
                for n, val in enumerate(moments(c,h,gap)):
                    assert predicted_sign(c,n)*val > 0, (c,h,gap,n,val)
                    count += 1
    print('strict signs:', count)
    # Check integral normalization, bound, and the number of large prime
    # factors for integer radii, not just the scaled polynomial signs.
    count = 0
    for m in range(5,251):
        ps = [p for p in primes(m-1) if 2*p > m]
        for h in range(2,m+1):
            if m % h:
                continue
            c = m//h
            b = (c-1)//2
            for gap in range(1,h):
                if (m-gap)%2 or m-gap<4:
                    continue
                r = (m-gap)//2
                for n in range(min(c,8)):
                    mu = sum((-1)**l*comb(c,l)*(r-h*l)**n
                             for l in range(b+1))
                    den = (-1)**b*comb(c-1,b)
                    P = prod(c-i for i in range(1,min(n,b)+1))
                    assert (P*mu)%den == 0
                    M = (P*mu)//den
                    assert M != 0 and abs(M) <= c**(n+1)*r**n
                    assert sum(mu%p==0 for p in ps) <= 2*n
                    count += 1
    print('normalization and prime budgets:', count)
    # Closed first three moments for the adjacent odd case.
    count=0
    for c in range(3,52,2):
        for h in range(3,80,2):
            m=c*h
            a,b,d=moments(c,h,1)[:3]
            # a=mu1, b=2*mu2, d=4*mu3.
            assert b == -a
            assert (c-2)*d == ((c-2)-c*h*h)*a
            count += 1
    print('three-fibre identities:', count)


if __name__ == '__main__':
    run()
