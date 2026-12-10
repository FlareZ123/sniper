#!/usr/bin/env python3
"""Exact bounded-quotient centered-scalar certificate (Agent72).

Requires SymPy. Python integers/rationals only; sieve uses exact modular square
and prime-unit necessary conditions. No primality test on retained p.
"""
import argparse
from math import gcd,isqrt,lcm
from sympy import Poly,QQ,Rational,ceiling,floor,symbols
z=symbols('z')
PRIMES=(3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97)

def polynomials(d,c,a0,R):
    p=Poly(1+Rational(c,a0)*z*(d*d*z-1),z,domain=QQ)
    m=d*p**(R-1)
    E=Poly(z-Rational(a0,c),z,domain=QQ)
    P=p**(2*R)+4*E*(m-2)*((p+1)*m-2)
    S=Poly(4*d*z,z,domain=QQ)
    inv=(2*S).invert(p)
    for k in range(1,R):
        q,r=(P-S*S).div(p**k)
        assert r.is_zero
        S+=p**k*((q*inv).rem(p))
    assert (P-S*S).rem(p**R).is_zero and S.degree()<2*R
    M=lcm(*(int(x.q) for x in S.all_coeffs()))
    lam=Rational(c*(d*d-1),a0)
    L=M*(sum(abs(x) for x in S.all_coeffs())/lam**R+4*Rational(d*d,1)/lam)
    # z>L => j=+/-M, then an exact nonzero polynomial root is necessary.
    rootmax=0
    for sig in (-1,1):
        Q,r=(P-(sig*p**R+S)**2).div(p**R)
        assert r.is_zero and not Q.is_zero
        cf=Q.all_coeffs()
        if Q.degree()>0:rootmax=max(rootmax,int(ceiling(1+max(abs(x/cf[0]) for x in cf[1:]))))
    return p,P,S,M,max(a0,int(floor(L)),rootmax),rootmax

def mod_masks(d,c,a0,R):
    masks=[]
    for mod in (4,8,9,16,25,27,49,81)+PRIMES:
        if gcd(a0*c,mod)!=1:continue
        squares={i*i%mod for i in range(mod)}
        ca=c*pow(a0,-1,mod)%mod; ac=a0*pow(c,-1,mod)%mod
        bad=[]
        for r in range(mod):
            p=(1+ca*r*(d*d*r-1))%mod
            if gcd(p,mod)>1:
                bad.append(r);continue
            m=d*pow(p,R-1,mod)%mod
            DD=(pow(p,2*R,mod)+4*(r-ac)*(m-2)*((p+1)*m-2))%mod
            if DD not in squares:bad.append(r)
        if bad:masks.append((mod,bad))
    return masks

def scan(d,c,a0,R,chunk=2_000_000,cap=None):
    assert d>=3 and R>=3 and c>0 and (d-1)*(d-2)%c==0 and gcd(c,a0)==1
    ppoly,P,S,M,B,rootmax=polynomials(d,c,a0,R)
    masks=mod_masks(d,c,a0,R)
    if cap is not None and B>cap and not any(len(bad)==mod for mod,bad in masks):return dict(d=d,c=c,a0=a0,R=R,M=M,B=B,skip=True)
    # p>100000 residual; for small p the A22 all-rank exact cover applies.
    # p(z) is increasing for z>=1. Find first z with p>100000 exactly.
    lo=1;hi=B+1
    while lo<hi:
        mid=(lo+hi)//2
        if a0+c*mid*(d*d*mid-1)>100000*a0:hi=mid
        else:lo=mid+1
    start=lo
    if any(len(bad)==mod for mod,bad in masks):
        return dict(d=d,c=c,a0=a0,R=R,M=M,B=B,start=start,rootmax=rootmax,retained=0,exact=0,roots=[],uniform_mod=[mod for mod,bad in masks if len(bad)==mod])
    retained=exact=0;roots=[]
    for a in range(start,B+1,chunk):
        b=min(B+1,a+chunk);n=b-a;ok=bytearray(b'\x01')*n
        for mod,bad in masks:
            for r in bad:
                pos=(r-a)%mod
                if pos<n:ok[pos::mod]=b'\x00'*((n-1-pos)//mod+1)
        # bytearray.find only visits surviving entries.
        pos=ok.find(b'\x01')
        while pos>=0:
            zz=a+pos;retained+=1;pos=ok.find(b'\x01',pos+1)
            n0=a0+c*zz*(d*d*zz-1)
            if n0%a0:continue
            p=n0//a0;u=d*d*zz
            if p==d or p%2==0 or not 2<=u<=p-2:continue
            # c*D' must be integer; if D' square, numerator divisible by c.
            m=d*p**(R-1)
            Dnum=c*p**(2*R)+4*(c*zz-a0)*(m-2)*((p+1)*m-2)
            exact+=1
            if Dnum<0 or Dnum%c:continue
            D=Dnum//c;t=isqrt(D)
            if t*t==D:roots.append((zz,p,u,t))
    return dict(d=d,c=c,a0=a0,R=R,M=M,B=B,start=start,rootmax=rootmax,retained=retained,exact=exact,roots=roots)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--d',type=int,nargs='+',default=[3,5]);ap.add_argument('--a0',type=int,nargs='+',default=[1]);ap.add_argument('--rmax',type=int,default=5);ap.add_argument('--cap',type=int,default=300_000_000);ap.add_argument('--chunk',type=int,default=2_000_000);args=ap.parse_args()
    count=ret=ex=0;skips=[];bad=[];maxB=0
    for d in args.d:
        for c in range(1,(d-1)*(d-2)+1):
            if (d-1)*(d-2)%c:continue
            for a0 in args.a0:
                if gcd(c,a0)!=1:continue
                for R in range(3,args.rmax+1):
                    row=scan(d,c,a0,R,chunk=args.chunk,cap=args.cap);print(row,flush=True)
                    if row.get('skip'):skips.append((d,c,a0,R,row['B']));continue
                    count+=1;ret+=row['retained'];ex+=row['exact'];bad+=row['roots'];maxB=max(maxB,row['B'])
    print(dict(profiles=count,retained=ret,exact=ex,maxB=maxB,skips=skips,roots=bad),flush=True)
    assert not bad
