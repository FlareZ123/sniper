#!/usr/bin/env python3
"""Exact finite residual certificate for the normalized affine norm theorem.

No numerical approximations or primality tests on p are needed: every integer
p in the necessary progression is tested. For d, an ordinary sieve is exact.
"""
from fractions import Fraction as F
from math import gcd,isqrt
from functools import lru_cache
from array import array
import argparse, time

P_MIN=100000
MODULI=(3,5,7,11,13,17,19,23,29,31,37,41,43,47)

def ceilq(x): return -(-x.numerator//x.denominator)

def constants(a,b,R):
    g=gcd(a,2); W=(a//g)**R; N=2*R; rho=F(b,a)
    P=max(P_MIN,ceilq(N*N*rho))
    y=N*N*rho/P
    S2=F(a*a+6*a*b+b*b)+F(4*b*(a+b),P)+F(4*b*b,P*P)
    # Integer thousandth strictly above sqrt(S2).
    S=F(isqrt((S2.numerator*1000000)//S2.denominator)+1,1000)
    K=ceilq(2+(1+F(2,P))*N*N*rho/(2*(1-y/12))+F(N,a)*S/(1-y/6))
    # Delta = Y-dW; residue modulo 4 when a odd or a=2 mod 4.
    if a%2: v4=0 if R%2 else 2
    elif a%4==2: v4=0 if R%4 in (1,2) else 2
    else: v4=None
    step=4 if v4 is not None else 1
    delta_min=(4 if v4==0 else 2) if v4 is not None else 1
    return P,K,W,g,step,v4,delta_min

@lru_cache(maxsize=3)
def prime_array(limit):
    if limit<2:return ()
    s=bytearray(b'\x01')*(limit+1);s[:2]=b'\x00\x00'
    for i in range(2,isqrt(limit)+1):
        if s[i]:s[i*i::i]=b'\x00'*(((limit-i*i)//i)+1)
    return array("I",(i for i in range(3,limit+1,2) if s[i]))

def residue_delta(d,a,b,g,R,step,v4):
    r=(-4*pow(a,2*R,d)*pow(pow(b*g,R,d),-1,d))%d
    # r nonzero because d odd and d does not divide ab.
    if step==4:
        r=(r+d*((v4-r)*pow(d,-1,4)%4))%(4*d)
    mod=step*d
    assert 0<r<mod
    return min(r,mod-r)

def discr(p,d,a,b,R):
    m=d*pow(p,R-1);C=b*(a*p+b)
    return m*m*((a*a+6*a*b+b*b)*p*p+4*b*(a+b)*p+4*b*b)-8*C*m*(p+2)+16*C

def mod_masks(a,b,R):
    tables=[]
    for q in MODULI:
        squares={i*i%q for i in range(q)}
        rows=[]
        for d in range(q):
            mask=0
            for p in range(q):
                m=d*pow(p,R-1,q)%q; C=b*(a*p+b)%q
                z=(m*m*((a*a+6*a*b+b*b)*p*p+4*b*(a+b)*p+4*b*b)-8*C*m*(p+2)+16*C)%q
                if z in squares:mask|=1<<p
            rows.append(mask)
        tables.append((q,rows))
    return tables

def progressions(a,b,R,d,lower,upper):
    M=a+b;mod=M*d*d
    base=(-b*pow(a,-1,mod))%mod
    # u >= d^2 and 2 <= u <= p-2 are necessary. Enforce below too.
    lower=max(lower,(M*d*d-b+a-1)//a)
    p=lower+(base-lower)%mod
    while p<=upper:
        yield p
        p+=mod

def candidates(a,b,R,ps=None):
    P,K,W,g,step,v4,delta_min=constants(a,b,R)
    M=a+b
    # For p>P, p*|Delta|<dWK. Since M*d^2<=a*p+b,
    # d < (aWK/delta_min+b/3)/M. For p<=P, d<sqrt(P).
    Dmax=max(isqrt(P),(3*a*W*K+b*delta_min)//(3*M*delta_min))
    if ps is None:ps=prime_array(Dmax)
    for d in ps:
        if d>Dmax:break
        if (a*b)%d==0:continue
        delta=residue_delta(d,a,b,g,R,step,v4)
        hi=(d*W*K-1)//delta
        if d<=isqrt(P) and P>P_MIN:
            yield d,max(P,hi),P
        elif hi>P_MIN:
            yield d,hi,0

def check(a,b,R,ps=None):
    assert gcd(a,b)==1 and R>=3 and a>0 and b>0
    P,K,W,g,step,v4,delta_min=constants(a,b,R)
    tables=mod_masks(a,b,R)
    count=retained=mod_survivors=0;bad=[];maxp=0;numd=0
    for d,hi,_ in candidates(a,b,R,ps):
        if hi<=P_MIN:continue
        masks=[(q,rows[d%q]) for q,rows in tables]
        dc=0
        for p in progressions(a,b,R,d,P_MIN+1,hi):
            # If p<=P, the direct small interval is permitted; if p>P,
            # the strict integer-gap bound is already built into hi.
            if p==d or p%2==0:continue
            count+=1;dc+=1;maxp=max(maxp,p)
            u=(a*p+b)//(a+b)
            if not (2<=u<=p-2 and u%(d*d)==0):continue
            dv=d*d;pm=p-1
            while pm%d==0:dv*=d;pm//=d
            if u%dv or (u*(u-1)*(d-1)*(d-2))%(p-1):continue
            retained+=1
            if any(not (mask>>(p%q)&1) for q,mask in masks):continue
            mod_survivors+=1
            D=discr(p,d,a,b,R)
            if D>=0 and isqrt(D)**2==D:bad.append((p,d,u,isqrt(D)))
        if dc:numd+=1
    return dict(a=a,b=b,R=R,P=P,K=K,W=W,d_profiles=numd,progression_profiles=count,necessary=retained,mod_survivors=mod_survivors,maxp=maxp,squares=bad)

def run(a,b,rmax):
    # One exact sieve for the entire rank range, reused at each rank.
    Dmax=0
    for R in range(3,rmax+1):
        P,K,W,g,step,v4,delta_min=constants(a,b,R)
        Dmax=max(Dmax,isqrt(P),(3*a*W*K+b*delta_min)//(3*(a+b)*delta_min))
    print(f'# a={a} b={b} ranks=3..{rmax} d_max={Dmax}',flush=True)
    ps=prime_array(Dmax)
    sums={k:0 for k in ('d_profiles','progression_profiles','necessary','mod_survivors')};bad=[];maxp=0
    for R in range(3,rmax+1):
        out=check(a,b,R,ps)
        for k in sums:sums[k]+=out[k]
        bad.extend((R,*x) for x in out['squares']);maxp=max(maxp,out['maxp'])
        if R<=10 or R%10==0 or R==rmax or out['squares']:print(out,flush=True)
    print('TOTAL',a,b,rmax,sums,'maxp',maxp,'squares',bad,flush=True)
    assert not bad, bad

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('a',type=int);ap.add_argument('b',type=int);ap.add_argument('rmax',type=int);args=ap.parse_args()
    run(args.a,args.b,args.rmax)
