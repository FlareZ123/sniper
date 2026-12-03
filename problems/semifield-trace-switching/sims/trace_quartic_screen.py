#!/usr/bin/env python3
"""Necessary-condition sieve for full-support trace-nonvanishing in dimension 4.
Uses exact polynomial modular exponentiation over F_p.  A nonzero surviving
degree does not certify existence.  q>512 is handled analytically.
"""
from math import comb
from sympy import primerange
from sympy.polys.domains import ZZ
from sympy.polys.galoistools import gf_gcd,gf_pow_mod,gf_sub,gf_strip

def screen(p,q):
    m=(p-1)//2
    # Normalized coefficient C_{m,m-1}, up to nonzero sign.
    R=gf_strip([comb(m+1,m-j)*comb(m-1,j)%p for j in range(m-1,-1,-1)])
    P=gf_strip([comb(m,j)**2%p for j in range(m,-1,-1)])
    if len(R)<=1:return 0,0
    x=[1,0]
    g=gf_gcd(R,gf_sub(gf_pow_mod(x,q**4,R,p,ZZ),x,p,ZZ),p,ZZ)
    d1=len(g)-1
    if not d1:return 0,0
    H=(q-1)//(p-1)
    g=gf_gcd(g,gf_sub(gf_pow_mod(P,H*2*(q*q-1),g,p,ZZ),[1],p,ZZ),p,ZZ)
    return d1,len(g)-1

def main(limit=512):
    rows=[]
    for p in primerange(3,limit+1):
        q=p
        while q<=limit:
            d1,d2=screen(p,q)
            rows.append((q,p,d1,d2))
            q*=p
    rows.sort()
    print('q,p,root_count,additional_norm_condition_count')
    for r in rows:print(*r,sep=',')
    print('Total odd prime powers:',len(rows))
    print('Excluded:',sum(d2==0 for q,p,d1,d2 in rows))
    print('Survivors:',[q for q,p,d1,d2 in rows if d2])

if __name__=='__main__':main()
