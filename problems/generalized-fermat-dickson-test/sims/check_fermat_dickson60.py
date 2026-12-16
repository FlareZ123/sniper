#!/usr/bin/env python3
"""Exact standard-library replay. No probabilistic primality or external CAS."""
from math import gcd, isqrt, prod


def factor(n):
    out = {}
    q = 2
    while q*q <= n:
        while n % q == 0:
            out[q] = out.get(q, 0) + 1
            n //= q
        q += 1 if q == 2 else 2
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


def jacobi(a, n):
    assert n > 0 and n % 2
    a %= n
    j = 1
    while a:
        while a % 2 == 0:
            a //= 2
            if n % 8 in (3, 5):
                j = -j
        a, n = n, a
        if a % 4 == n % 4 == 3:
            j = -j
        a %= n
    return j if n == 1 else 0


def dickson(k, a, n):
    x, y = 2, a % n
    for _ in range(k):
        x, y = y, (a*y-x) % n
    return x


def dickson_fast(k, a, n):
    # D_2j = D_j^2-2, D_(2j+1) = D_j D_(j+1)-a.
    x, y = 2, a % n
    for bit in bin(k)[2:]:
        u, v, w = (x*x-2) % n, (x*y-a) % n, (y*y-2) % n
        x, y = (u, v) if bit == '0' else (v, w)
    return x


def census(b, n):
    N = b**(2**n)+1
    f = factor(N)
    h = (N-1 & -(N-1)).bit_length()-1
    u = (N-1) >> h
    pred = prod(2**(h-2)*gcd(u,q-1) for q in f) if all((q-1) % 2**h == 0 for q in f) else 0
    T = prod(q**(e-1)*(q-2) for q,e in f.items())
    K = prod(q**(e-1)*((q-2) if e%2 == 0 else -1) for q,e in f.items())
    actual = []
    admissible = 0
    for a in range(N):
        good = jacobi(a-2,N) == jacobi(a+2,N) == -1
        admissible += good
        if dickson_fast((N-1)//4,a,N) == 0:
            assert good
            actual.append(a)
    assert len(actual) == pred
    assert admissible == (T-K)//4
    print(b,n,N,f,'accepts',pred,'admissible',admissible)
    return actual


if __name__ == '__main__':
    N, a = 18**4+1, 7579
    assert N == 113*929 and factor(N) == {113:1,929:1}
    assert jacobi(a-2,N) == jacobi(a+2,N) == -1
    assert all(pow(a+d,56,113)==112 and pow(a+d,464,929)==1 for d in (-2,2))
    t = dickson(9,a,N)
    s0 = dickson(9,t,N)
    s1 = dickson(18,s0,N)
    s2 = dickson(18,s1,N)
    assert (t,s0,s1,s2)==(97398,7579,18820,0)
    assert dickson_fast((N-1)//4,a,N)==0
    for b,n in [(2,2),(4,2),(6,2),(8,2),(10,2),(12,2),(14,2),(16,2),(2,3)]:
        census(b,n)
    actual = census(18,2)
    assert actual == [7579,10388,16575,18411,34542,36378,42565,44445,60532,62412,68599,70435,86566,88402,94589,97398]
    for N in [17,257,1297,104977]:
        for a in range(24):
            for k in range(70):
                assert dickson(k,a,N)==dickson_fast(k,a,N)
    print('PASS exact witness, all 16 residues, ten exhaustive censuses, 6720 recurrence comparisons')
