#!/usr/bin/env python3
from math import isqrt, gcd, lcm
from collections import Counter
import sys

def prime_sieve(n):
    p=bytearray(b'\x01')*(n+1);p[0:2]=b'\x00\x00'
    for i in range(2,isqrt(n)+1):
        if p[i]:p[i*i::i]=b'\0'*((n-i*i)//i+1)
    return p

def factors(n,small):
    f=[]
    for q in small:
        if q*q>n:break
        if n%q==0:
            f.append(q)
            while n%q==0:n//=q
    if n>1:f.append(n)
    return f

def order(a,p,small):
    d=p-1
    for q in factors(d,small):
        while d%q==0 and pow(a,d//q,p)==1:d//=q
    assert pow(a,d,p)==1
    return d

def vp(a,p):
    v=0
    while a%p==0:a//=p;v+=1
    return v

def coarse_exceeds(p,q,b,d):
    return (p.bit_length()-1)*(1+b)+(q.bit_length()-1)*(1+d)>=q+2

def exact_exceeds(p,q,b,d):
    # rigorous base-2 log lower bound in units of 1/64, without floats
    lp=(p**64).bit_length()-1; lq=(q**64).bit_length()-1
    return lp*(1+b)+lq*(1+d)>=64*(q+2)

def sieve(N):
    P=prime_sieve(N+2);small=[i for i in range(2,isqrt(N+2)+1) if P[i]]
    survivors=[];cnt=0;coarse=0;exact=0
    for p in range(5,N+1,2):
        q=p+2
        if not(P[p] and P[q]):continue
        cnt+=1
        if q<13:
            assert q*p*p*q*q>=4*pow(2,q)
            continue # elementary size bound
        assert p!=1361
        b=lcm(order(-2,q,small),6); d=lcm(order(2,p,small),2)
        vb,vd=vp(b,3),vp(d,3);v=max(vd,vb-1)
        b*=3**(v+1-vb);d*=3**(v-vd)
        if coarse_exceeds(p,q,b,d):coarse+=1;continue
        if exact_exceeds(p,q,b,d):exact+=1;continue
        survivors.append((p,q,b,d))
    print('twins',cnt,'coarse',coarse,'scaled',exact,'survivors',len(survivors),flush=True)
    # A non-prime prime power can only survive if its base is Wieferich
    # to at least that exponent. Check these finitely many powers exactly.
    ex=[]
    for p in small:
        if p<5:continue
        j=p*p;k=2
        while j<=N+2:
            if pow(2,p-1,j)==1:
                neigh=[]
                for x in (j-2,j+2):
                    if 5<=x<=N+2 and min(j,x)<=N:
                        f=factors(x,small)
                        assert len(f)>1,(j,x,f)
                        neigh.append((x,f))
                ex.append((j,p,k,neigh))
            j*=p;k+=1
    print('exceptional Wieferich powers',ex,flush=True)
    return survivors,ex

def vp_power_minus_one(base,exponent,p):
    v=1;mod=p*p
    assert pow(base,exponent,p)==1
    while pow(base,exponent,mod)==1:
        v+=1;mod*=p
    return v

def residual(survivors):
    cnt=0;bad=[];hist=Counter()
    for p,q,B,D in survivors:
        lp=(p**64).bit_length()-1;lq=(q**64).bit_length()-1
        pairs=0;left=0
        for b in range(B,(64*(q+2)-lq*(D+1))//lp,B):
            maxd=(64*(q+2)-lp*(b+1))//lq-1
            for d in range(D,maxd+1,D):
                if vp(b,3)!=vp(d,3)+1:continue
                pairs+=1;cnt+=1
                a=vp_power_minus_one(q,d,p);c=vp_power_minus_one(p,b,q)
                u=(pow(q,d,p**(a+1))-1)//p**a
                v=(pow(p,b,q**(c+1))-1)//q**c
                signs=[s for s in (-1,1) if (-4083+s*12*pow(q,c,p)*u)%p==0 and (3*pow(p,a,q)*v-s*12)%q==0]
                if not signs:hist['modular']+=1;continue
                if lp*(a+b)+lq*(c+d)>=64*(q+2) or q*pow(p,a+b)*pow(q,c+d)>=4*pow(2,q):hist['size']+=1;continue
                bad.append((p,q,a,b,c,d,signs));left+=1
        assert not left,(p,q)
    print('total exponent pairs',cnt,'bad',bad,'hist',hist,flush=True)
    return bad

if __name__=='__main__':
    survivors,ex=sieve(int(sys.argv[1]) if len(sys.argv)>1 else 100000000)
    assert not residual(survivors)
