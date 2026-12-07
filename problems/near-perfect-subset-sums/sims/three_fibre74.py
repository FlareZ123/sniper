#!/usr/bin/env python3
"""Exact finite complement to the all-size three-fibre theorem."""
from bisect import bisect_right
from math import isqrt, comb


def prime_table(limit):
    s = bytearray(b'\x01')*(limit+1)
    s[:2] = b'\x00\x00'
    for p in range(2,isqrt(limit)+1):
        if s[p]:
            s[p*p::p] = b'\x00'*((limit-p*p)//p+1)
    return [p for p in range(2,limit+1) if s[p]]


def divisors_gt1(t):
    ds = [d for d in range(2,isqrt(t)+1) if t%d==0]
    return sorted(set(ds+[t//d for d in ds]+[t]))


def direct_formula_check():
    count=0
    for c in range(3,40,2):
        for h in range(3,40,2):
            for d in range(1,h,2):
                r=(c*h-d)//2
                b=(c-1)//2
                mu=[sum((-1)**l*comb(c,l)*(r-h*l)**n
                        for l in range(b+1)) for n in range(3)]
                assert mu[0] == (-1)**b*comb(c-1,b)
                assert 2*mu[1] == -d*mu[0]
                assert 4*(c-2)*mu[2] == ((c-2)*d*d-c*h*h)*mu[0]
                count+=1
    print('direct shifted identities:',count)


def finite_complement():
    limit=1<<14
    P=prime_table(limit)
    checks=badprimes=maxtries=0
    for m in range(9,limit,6):
        t=m//3
        hs=divisors_gt1(t)
        q=hs[0]
        for delta in range(1,q,2):
            lower=max((m+delta)//2,(m+3)//2,6)
            idx=bisect_right(P,m-1)-1
            tries=0
            while idx>=0 and P[idx]>lower:
                p=P[idx]
                tries+=1
                if all(((m//h-2)*delta**2-(m//h)*h*h)%p for h in hs):
                    break
                idx-=1
                badprimes+=1
            else:
                raise AssertionError((m,delta,hs))
            checks+=1
            maxtries=max(maxtries,tries)
    assert (checks,badprimes,maxtries)==(918012,100,2)
    print('finite complement:',checks,'pairs;',badprimes,'rejected witness primes;',maxtries,'max tries')


if __name__=='__main__':
    direct_formula_check()
    finite_complement()
