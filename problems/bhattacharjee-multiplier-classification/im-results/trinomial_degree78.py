#!/usr/bin/env python3
"""Exact mod-2 degree obstruction for Bhattacharjee Conjecture 9.1.
Polynomials over F2 represented by nonnegative integer bitmasks.
No integer polynomial factorization is used. DDF is certified by
square-free f and the identity gcd(f,x^(2^d)-x) over F2.
"""
from collections import Counter
from math import gcd, isqrt
import argparse, json

def rem(a,b):
    n=b.bit_length()
    while a.bit_length()>=n:
        a ^= b << (a.bit_length()-n)
    return a

def pgcd(a,b):
    while b: a,b=b,rem(a,b)
    return a

def quotient(a,b):
    q=0
    n=b.bit_length()
    while a.bit_length()>=n:
        d=a.bit_length()-n
        q ^= 1<<d
        a ^= b<<d
    assert a==0
    return q

SQ=tuple(sum(((i>>j)&1)<<(2*j) for j in range(8)) for i in range(256))
def sqmod(a,b):
    v=0; shift=0
    while a:
        v |= SQ[a&255]<<shift
        shift+=16; a>>=8
    return rem(v,b)

def degrees(m):
    f=(1<<(2*m+1))|3
    d=1; h=2; out=[]
    while f.bit_length()-1>=2*d:
        h=sqmod(h,f)
        z=pgcd(f,h^2)
        if z!=1:
            e=z.bit_length()-1
            assert e%d==0
            out.extend([d]*(e//d))
            f=quotient(f,z)
            if f==1: break
            h=rem(h,f)
        d+=1
    if f!=1: out.append(f.bit_length()-1)
    assert sum(out)==2*m+1
    return out

def subset(ds):
    s=1
    for d in ds: s|=s<<d
    return s

def divisors(n):
    return sorted({d for j in range(1,isqrt(n)+1) if n%j==0 for d in (j,n//j)})

def v3(n):
    a=0
    while n%3==0: a+=1; n//=3
    return a

def guaranteed(m,g,ds):
    s=subset(ds)
    return not any((s>>(2*(m//g)*j))&1 for j in range(1,g))

def main(N):
    all_pairs=0; excluded=0; new_pairs=0; all_m=[]; hist=Counter(); samples=[]
    for m in range(1,N+1):
        ds=degrees(m)
        if m&(m-1)==0:
            r=m.bit_length(); q=3**(v3(r)+1)
            assert all(d%q==0 or (r%2==0 and d==2) for d in ds)
            assert ds.count(2)==(r%2==0)
        gs=divisors(m)[1:]; hits=[]
        for g in gs:
            all_pairs+=1
            if guaranteed(m,g,ds):
                excluded+=1; hits.append(g); hist[g]+=1
                if not(g==2 and m%4==2): new_pairs+=1
        if gs and hits==gs: all_m.append(m)
        if m<=32 or m&(m-1)==0: samples.append([m,ds,hits])
    result={'max_m':N,'noncoprime_gcd_pairs':all_pairs,'excluded_by_mod2':excluded,'outside_source_g2_m2mod4':new_pairs,'all_g_for_m':all_m,'excluded_count_by_g':dict(sorted(hist.items())),'selected_rows':samples}
    print(json.dumps(result,indent=2))
if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--max-m',type=int,default=256); main(p.parse_args().max_m)
