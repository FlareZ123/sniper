#!/usr/bin/env python3
"""Exact arithmetic diagnostic for the augmentation-ideal obstruction."""
from math import comb
from collections import Counter


def aug_min(m,r,p):
    """r - largest u<=r whose addition to m-r is carry-free base p."""
    a,b=r,m-r
    digs=[]
    while a or b:
        digs.append((a%p,p-1-b%p));a//=p;b//=p
    u=0;free=False
    for a,c in reversed(digs):
        u=p*u+(c if free else min(a,c))
        if a>c:free=True
    return r-u


def carries(m,r,p):
    a,b=r,m-r; carry=v=0
    while a or b:
        carry=int(a%p+b%p+carry>=p);v+=carry;a//=p;b//=p
    return v


def prime_test(m,r,p):
    v=carries(m,r,p)
    return not v or aug_min(m,r,p)<p**v


def central_test(r, primes):
    for p in primes:
        if not prime_test(2*r,r,p):return p
        if p==3 and carries(2*r,r,p) and r%3!=2:return p
    return 0


def primes_up_to(n):
    a=bytearray(b'\x01')*(n+1);a[:2]=b'\x00\x00'
    for i in range(2,int(n**.5)+1):
        if a[i]:a[i*i:n+1:i]=b'\x00'*((n-i*i)//i+1)
    return [i for i in range(n+1) if a[i]]


def check_small():
    for m in range(2,101):
        for r in range(1,m):
            for p in (2,3,5,7,11,13):
                brute=next(j for j in range(r+1) if comb(m-j,r-j)%p)
                assert aug_min(m,r,p)==brute,(m,r,p,aug_min(m,r,p),brute)
    for r in range(1,100000):
        k=r.bit_count();L=r.bit_length()-1
        assert prime_test(2*r,r,2)==(r==2**L+2**(k-1)-1),(r,k,L)
    print('PASS 29700 general digit tests and 99999 central binary tests')


if __name__=='__main__':
    check_small()
    primes=primes_up_to(10000)
    survivors=[];fail=Counter();N=0
    for L in range(1,151):
        for j in range(L+1):
            r=2**L+2**j-1;N+=1
            p=central_test(r,primes)
            if p:fail[p]+=1
            else:survivors.append((L,j,r))
    assert sorted(r for _,_,r in survivors)==[2,3,4,5,8,9,11,23,32,39]
    print('tested',N,'survivors',survivors,'count',len(survivors),
          'eliminated by',fail.most_common(20))
