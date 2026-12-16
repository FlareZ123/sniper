#!/usr/bin/env python3
"""Exact literal-block order-filter comparisons (MO 518397); Python standard library."""
from array import array
from math import isqrt, lcm
import argparse

def primes_at_least(length):
    bound=max(100,length*(length.bit_length()+4))
    while True:
        sieve=bytearray(b'\x01')*(bound+1)
        sieve[:2]=b'\x00\x00'
        for p in range(2,isqrt(bound)+1):
            if sieve[p]:
                sieve[p*p::p]=b'\x00'*((bound-p*p)//p+1)
        result=[p for p in range(2,bound+1) if sieve[p]]
        if len(result)>=length: return result
        bound*=2

def spf_table(M):
    spf=array('I',range(M+1))
    for p in range(2,isqrt(M)+1):
        if spf[p]==p:
            for k in range(p*p,M+1,p):
                if spf[k]==k: spf[k]=p
    return spf

def order2(p,spf):
    assert p>2
    d=x=p-1
    while x>1:
        q=spf[x]
        while x%q==0: x//=q
        while d%q==0 and pow(2,d//q,p)==1: d//=q
    assert pow(2,d,p)==1
    return d

def run(nmax):
    assert 3<=nmax<=3000
    count=nmax*(nmax+1)//2-1
    primes=primes_at_least(count)
    spf=spf_table(primes[count-1]-1)
    totals=[0,0,0];changed=0
    for n in range(3,nmax+1):
        first=n*(n-1)//2-1
        block=primes[first:first+n]
        lo,hi=block[0],block[-1]
        width=hi-lo
        dims=[0,0,0]
        for p in block:
            d=order2(p,spf)
            endpoint=max(p-lo,hi-p)
            dims[0]+=(d<=width)
            dims[1]+=(d<=endpoint)
            dims[2]+=(lcm(d,2)<=endpoint)
        assert dims[0]>=dims[1]>=dims[2]
        changed+=(dims[0]>dims[2])
        totals=[x+y for x,y in zip(totals,dims)]
    print(f"n=3..{nmax}, baseline={totals[0]}, endpoint={totals[1]}, parity_endpoint={totals[2]}, improved_blocks={changed}")

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--nmax",type=int,default=1000)
    args=parser.parse_args()
    run(args.nmax)
