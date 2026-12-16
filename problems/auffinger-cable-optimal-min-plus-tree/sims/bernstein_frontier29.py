#!/usr/bin/env python3
"""Exact coefficientwise cap-order Pareto DP (all p simultaneously).
Each law vector stores a polynomial in z counting MIN-gates, with
base 2^BITS digits; coefficientwise compare by guarded subtraction.
Only use n<=64 with BITS=80, so counts*mass fit far below guard bit.
"""
from functools import lru_cache
from math import comb
from bisect import bisect_right
import pickle,os
import argparse,time
BITS=80; Z=1<<BITS; MASK=Z-1

def combine(a,b):
    n=len(a)+len(b)-2
    c=[0]*(n+1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y:c[i+j]+=x*y
    ta,tb=sum(a),sum(b)
    for i in range(min(len(a),len(b))):
        aa,bb=ta-a[i],tb-b[i]; c[i]+=(ta*tb-aa*bb)*Z;ta,tb=aa,bb
    assert sum(c)==(1+Z)**(n-1)
    return tuple(c)

def coeffs(a,n):return tuple((a>>(BITS*k))&MASK for k in range(n))

def caps(a):
    t=sum(a[1:]);s=0;c=[]
    for x in a[1:]:s+=t;c.append(s);t-=x
    return tuple(c)

def packed_caps(a):
    n=len(a)-1
    return sum(x<<(BITS*n*k) for k,x in enumerate(caps(a)))

def guard(n):return ((Z**(n*n)-1)//(Z-1))*(Z>>1)

def dominates(a,b,G):return ((a+G-b)&G)==G

def run(nmax):
    assert nmax<=64
    F=[[],[((0,1),packed_caps((0,1)),'1')]]
    P=[(0,1)]
    while 2**len(P)<=nmax:P.append(combine(P[-1],P[-1]))
    total=0;t=time.monotonic()
    for n in range(2,nmax+1):
        C={};G=guard(n)
        for i in range(1,n//2+1):
            for u,(a,ac,at) in enumerate(F[i]):
                for v,(b,bc,bt) in enumerate(F[n-i]):
                    if i==n-i and v<u:continue
                    c=combine(a,b);total+=1
                    if c not in C:C[c]=(packed_caps(c),'('+at+','+bt+')')
        if n&(n-1)==0:
            pp=P[n.bit_length()-1];pc=packed_caps(pp)
            if all(dominates(pc,cc,G) for cc,ct in C.values()):
                print('POWER',n,'all coefficients of all caps dominated by perfect tree',flush=True)
                F.append([(pp,pc,'P'+str(n))]);print(n,'candidates',len(C),'front',1,'total',total,'sec',time.monotonic()-t,flush=True);continue
            else:
                print('POWER',n,'VIOLATIONS',sum(not dominates(pc,cc,G) for cc,ct in C.values()),flush=True)
        # Positive sum of all cap coefficients. Since every coefficient
        # and their total fit below Z-1, reduction mod Z-1 sums the digits.
        C=sorted(C.items(),key=lambda e:e[1][0]%MASK,reverse=True)
        fronts=[]; nf=len(C)
        # Necessary coordinate filters; the final guard test is always exact.
        # A bucket mask includes every candidate with value >= the query;
        # extra candidates from a partly filled bucket are harmless.
        filters=[]
        if nf>=128:
            pairs=[]
            for k in sorted(set([1,2,3,4,5,6,n//4,n//2,n-2,n-1])):
                for cap in sorted(set([2,3,n//4,n//2,3*n//4,n])):
                    if 0<=k<n and 1<=cap<=n:
                        pairs.append((cap,k))
            # Select coordinates by variation, favoring a broad spread.
            coords=[]
            for cap,k in pairs:
                shift=BITS*((cap-1)*n+k)
                vals=[(c>>shift)&MASK for _,(c,_) in C]
                distinct=len(set(vals))
                if distinct>1:coords.append((distinct,shift,vals))
            coords.sort(key=lambda t:t[0],reverse=True)
            # Cap 64 filters, each with <=128 bucket boundaries.
            for _,shift,vals in coords[:32]:
                order=sorted(range(nf),key=vals.__getitem__,reverse=True)
                block=(nf+127)//128
                endval=[];masks=[];b=0
                for j,idx in enumerate(order):
                    b|=1<<idx
                    if (j+1)%block==0 or j+1==nf:
                        endval.append(-vals[idx]);masks.append(b)
                filters.append((vals,endval,masks))
        frontmask=0
        for i,(a,(cc,ct)) in enumerate(C):
            possible=frontmask
            for vals,endval,masks in filters:
                if not possible:break
                j=bisect_right(endval,-vals[i])
                if j<len(masks):possible &= masks[j]
            dominated=False
            while possible:
                low=possible&-possible;ix=low.bit_length()-1
                if dominates(C[ix][1][0],cc,G):dominated=True;break
                possible-=low
            if not dominated:
                fronts.append((a,cc,ct));frontmask|=1<<i
        F.append(fronts)
        print(n,'candidates',len(C),'front',len(fronts),'total',total,'sec',time.monotonic()-t,flush=True)

if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('--nmax',type=int,default=32);args=a.parse_args();run(args.nmax)
