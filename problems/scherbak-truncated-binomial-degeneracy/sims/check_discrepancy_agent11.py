#!/usr/bin/env python3
"""Exact arithmetic diagnostics for the Scherbak semiprime discrepancy theorem.

The infinite prime-block asymptotic uses PNT mod 4 in the manuscript. These
checks concern the literal integer intervals, CRT assignments, and certified
finite grid; they do not prove prime equidistribution.
"""
from fractions import Fraction
from math import isqrt


def primes_up_to(n):
    sieve = bytearray(b'\x01') * (n + 1)
    sieve[:2] = b'\x00\x00'
    for p in range(2, isqrt(n) + 1):
        if sieve[p]:
            sieve[p*p:n+1:p] = bytes((n-p*p)//p+1)
    return [p for p in range(2, n+1) if sieve[p]]


def endpoints(p, q, d, e):
    h = p - q
    return q*e//h + 1, (isqrt(e*e*(p*p+4*q*h*d))-e*p)//(2*h)


def residues(p, q, e):
    n = p*q
    m = (0, 1, q*pow(q, -1, p), p*pow(p, -1, q))
    assert len(set(m)) == 4
    assert all((u*u-u) % n == 0 for u in m)
    assert m[2] + m[3] == n+1
    r = [(-e*u) % n for u in m]
    if e == 2:
        assert n % 2 == 1
        r = [u if u % 2 else u+n for u in r]
    assert len(set(r)) == 4
    assert all(u*(u+e) % n == 0 for u in r)
    assert r[2]+r[3] == e*n-e
    return r


def count(p, q, d, e, direct=False):
    n = p*q
    L,U = endpoints(p,q,d,e)
    h=p-q
    assert h*(L-1) <= q*e < h*L
    assert h*U*U+p*e*U <= q*e*e*d
    assert h*(U+1)**2+p*e*(U+1) > q*e*e*d
    r=residues(p,q,e)
    T=max(0,U-L+1)
    c=sum((U-v)//(e*n)-(L-1-v)//(e*n) for v in r) if T else 0
    assert max(0,c) == c
    if direct:
        direct_count=sum(a*(a+e)%n==0 and (e==1 or a%2==1) for a in range(L,U+1))
        assert direct_count==c
    return c,T,U


def grid():
    N=16
    high=total=0
    for i in range(N):
        for j in range(N):
            x,y=4*N+4*i,N+j
            high += 49**2*x*x*y*(x-y) < 48*N**4*10000
            x,y=x+4,y+1
            den=x*x*y*(x-y)
            numer=48*N**4*1000**2
            k=isqrt(numer//den)
            assert k*k*den<=numer<(k+1)**2*den
            total+=k
    assert (high,total)==(119,120668)
    margin=Fraction(3,2)+Fraction(5*high,2*N*N)-Fraction(6*total,1000*N*N)
    assert margin < -Fraction(4,25)
    print('grid:',high,total,'upper discrepancy per pair',margin)


def block(M):
    d=48*M**4
    ps=primes_up_to(8*M)
    P=[p for p in ps if 4*M<p<=8*M]
    Q=[q for q in ps if M<q<=2*M]
    pairs=lanes=flags=0
    total_error=Fraction(0)
    # On a cell use rational lower bound on alpha to bound discrepancy;
    # prime counts are diagnostic, not used as a proof of PNT.
    rational_upper=Fraction(0)
    for p in P:
        for q in Q:
            pairs+=1
            n=p*q
            h=p-q
            low = 10000*d <= 49**2*p*p*q*h
            i=(4*(p-4*M)-1)//M
            j=(16*(q-M)-1)//M
            assert 0<=i<16 and 0<=j<16
            x,y=64+4*i,16+j
            high_cell = 49**2*x*x*y*(x-y) < 48*16**4*10000
            if not high_cell:
                assert low
            x,y=x+4,y+1
            k=isqrt((48*16**4*1000**2)//(x*x*y*(x-y)))
            # k/1000 <= actual alpha.
            assert k*k*p*p*q*h <= 1000**2*d
            for e in (1,2):
                if e==2 and (p%2!=1 or q%2!=1 or (p+q)%4):
                    continue
                lanes+=1
                c,T,U=count(p,q,d,e,direct=M<=8)
                flags+=c
                assert U<e*n
                if e==1:
                    assert U+1<n if M>=2 else U+1<=n
                    assert c<=2
                else:
                    assert c<=4
                if low and n>100:
                    assert U+e<n
                    assert 2*U+e<e*n
                    assert c<=1
                if n>100:
                    bound = (2 if e==1 else 4) if high_cell else 1
                    assert c<=bound
                    rational_upper += bound-Fraction(4*k,1000)
                total_error += c-Fraction(4*T,e*n)
    assert pairs==len(P)*len(Q)
    print(f'M={M} pairs={pairs} lanes={lanes} flags={flags} '
          f'interval discrepancy/pair={float(total_error/pairs):.6f} '
          f'grid upper/pair={float(rational_upper/pairs):.6f}' if pairs else f'M={M}: no pairs')
    return pairs,lanes


if __name__=='__main__':
    grid()
    pairs=lanes=0
    for M in (2,3,5,8,16,32,64,128,256):
        a,b=block(M)
        pairs+=a;lanes+=b
    print(f'PASS: exact grid, {pairs} prime pairs, {lanes} lanes')
