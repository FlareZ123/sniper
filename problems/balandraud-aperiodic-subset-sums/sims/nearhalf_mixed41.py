#!/usr/bin/env python3
"""Exact scalar bridge for least prime >=41; no assertions disabled."""
from math import isqrt
from nearhalf_mixed94 import F, primes, projection_bound, factorization
from nearhalf_mixed53 import triangle_margin
P=41;N=9_000_000;BUD=266
ps=[p for p in primes(N//P) if p>=P]
def orders(cur=1,fac=(),start=0):
    if len(fac)>=2:yield cur,fac
    for i in range(start,len(ps)):
        p=ps[i];x=cur*p
        if x>N or (not fac and x*p>N):break
        yield from orders(x,fac+(p,),i)

def check():
    n=rows=fallback=tr=refined=impossible=unaffordable=0
    minmargin=10**100;minend=10**100;mincoarse=10**100
    for M,fs in orders():
        n+=1;k=isqrt(M);lo=isqrt(2*M-2)-2
        while 2*F(lo)<=M+1:lo+=1
        assert 2*F(lo-1)<=M+1<2*F(lo)
        hi=isqrt(4*M-1);ds={1}
        for p in fs:ds|={d*p for d in ds}
        ds-={1,M}
        for h in sorted(ds):
            q=M//h;l=next(p for p in fs if h%p==0)
            c=max(0,lo//2-3-isqrt(lo*lo//q));z,cap=projection_bound(c,h,l,lo);rows+=1
            if z<q:
                assert h==l,(M,h,'composite lift')
                fallback+=1;B=(h+1)//2
                for m in range(lo,hi+1):
                    if F(m-1)>=M:continue
                    tr+=1;s0=m//2-2;a0=isqrt(4*min(h-1,(F(m)-1)//q)-1)-1
                    v=triangle_margin(B,cap,a0,s0,k)
                    if v>=0:mincoarse=min(mincoarse,v);continue
                    for a in range(1,a0+1):
                        # U is antisymmetric in a prime-order group.
                        BB=max(B,1+a*(a+1)//2)
                        if BB>=h:impossible+=1;continue # would fill H
                        take=isqrt(4*(h-BB)-1)+1
                        # Use sharpened cap only when actual extraction fits.
                        affordable=1000*(a+take)<=BUD*m
                        if not affordable:unaffordable+=1
                        bb=take-1 if affordable else cap
                        v=triangle_margin(BB,bb,a,s0,k)
                        assert v>=0,(M,h,m,a,BB,bb,v)
                        refined+=1;minmargin=min(minmargin,v)
            c=max(0,k-2-isqrt((2*k)**2//q));z,_=projection_bound(c,h,l,2*k-1)
            assert 2*z>q+1,(M,h,'endpoint half-coverage')
            minend=min(minend,2*z-q-1)
    for k in range(41,163,2):
        fs=factorization(k*k+k+1)
        assert len(fs)==1 or fs[0]<P,(k,fs)
    print('orders',n,'proper-divisor/endpoint rows each',rows,'prime lifts',fallback)
    print('triangle m rows',tr,'refined origin rows',refined,'excluded full-origin rows',impossible,'unaffordable ordinary-cap rows',unaffordable)
    print('min scaled coarse/refined margins',mincoarse,minmargin,'min endpoint excess',minend)
    print('PASS: no residual; no small odd middle composite endpoint below 163')
if __name__=='__main__':check()
