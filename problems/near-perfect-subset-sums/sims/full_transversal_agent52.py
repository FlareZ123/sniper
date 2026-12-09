#!/usr/bin/env python3
"""Finite arithmetic complements to the uniform-quotient obstructions.
Standard library; no floating-point or probabilistic tests.
"""
from fractions import Fraction
from math import comb, gcd, isqrt

LIMIT=401000

def prime_sieve(n):
    p=bytearray(b'\x01')*(n+1);p[0:2]=b'\0\0'
    for i in range(2,isqrt(n)+1):
        if p[i]:p[i*i::i]=b'\0'*(((n-i*i)//i)+1)
    return p

def divisors(n):
    return [d for d in range(2,n+1) if n%d==0]

def mixed(m,r,h,p,k):
    return sum((-1)**l*comb(m//h,l)*pow(r-l*h,k-1,p) for l in range(r//h+1))%p

def finite_gap_cases():
    ps=prime_sieve(LIMIT);primes=[i for i in range(2,LIMIT+1) if ps[i]]
    last=3;gap_sizes=[];full=[];double=[];double_res=[];total=0
    for m in range(4,LIMIT+1):
        if ps[m]:last=m;continue # m prime impossible by Critic uniformization (r<m).
        lo=max(2,m//110+1)
        if m-last<lo:continue # p=last lies in (m-r,m), all r>=lo.
        gap_sizes.append(m);ds=divisors(m)
        hs=divisors(m//2) if m%2==0 else []
        for r in range(lo,min(m//2,m-last)+1):
            total+=1;N=comb(m,r)
            if gcd(m,r)==1:
                ev=[comb(m//h-1,(r-1)//h) for h in ds]
                p=next((p for p in primes if p<=m and m%p and N%p==0 and all(v%p for v in ev)),None)
                assert p is not None,(m,r)
                full.append((m,r,p))
            if m%2==0 and gcd(m//2,r)==1:
                p=next((p for p in primes if r<p<=m and (m//2)%p and N%p==0 and all(mixed(m,r,h,p,k) for h in hs for k in (1,2))),None)
                if p:double.append((m,r,p))
                else:double_res.append((m,r))
    assert len(gap_sizes)==422 and max(gap_sizes)==2502 and total==1628
    assert len(full)==1013
    assert len(double)==608
    assert double_res==[(10,3),(16,3),(28,3),(28,5),(76,3),(96,5),(136,3),(244,3),(540,7),(672,11)]
    print('finite prime-gap cases:',len(gap_sizes),'sizes,',total,'pairs; maximum size',max(gap_sizes))
    print('full transversal:',len(full),'witnesses, no residual')
    print('double-fibre:',len(double),'mixed witnesses, residual',double_res)
    # r=3,5 excluded by existing exact-r classifications. Check r=7,11 directly
    # by finite Newton ratio and near-full packing inequality.
    for m,r,U in [(540,7,19),(672,11,37)]:
        a=[1,U]
        for n in range(1,r):a.append((U+n)*a[-1]-2*U*n*a[-2])
        assert min(a)>0
        k=r-1;C=comb(m,k)
        beta=Fraction(4*k,m)+sum(Fraction(4**d*comb(m,2*d-r)*comb(m-2*d,k-d),comb(2*d,2*d-r)*C) for d in range(r//2+1,k+1))
        assert (1-beta)*C>comb(U+k-1,k)**2
    print('r7,m540 and r11,m672 exact Newton/packing exclusions PASS')


def odd_common_prime_small_check():
    # Independently test the mod-q identity via exact group-ring DP for every
    # small indexed multiplicity vector (all q=3, m<=18, q=5,m<=25).
    from prime_quotient_digit_lift_agent52 import poly
    def comp(n,k):
        if k==1:
            yield (n,);return
        for x in range(n+1):
            for y in comp(n-x,k-1):yield (x,)+y
    tested=0
    for q,lim in [(3,18),(5,25)]:
        for m in range(2*q,lim+1,q):
            for r in range(q,m//2+1,q):
                N=comb(m,r)
                if N%q or N%(q*q)==0:continue
                for c in comp(m,q):
                    row=poly(c,q,r,q)[r]
                    assert not all(v==N//q%q for v in row),(m,r,q,c)
                    tested+=1
    print('odd common prime v_q(N)=1: direct mod-q cases',tested,'PASS')

if __name__=='__main__':
    finite_gap_cases();odd_common_prime_small_check()
    print('ALL EXACT FINITE CHECKS PASS')
