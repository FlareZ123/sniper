#!/usr/bin/env python3
"""Exact r=42..100 noncentral exclusion; use with neighboring C++ and A52 digit lift."""
from math import comb,gcd
from functools import lru_cache
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess

MAXR,MINR=100,42
NMAX=71*MAXR
spf=list(range(NMAX+1)); lpf=list(range(NMAX+1))
for p in range(2,NMAX+1):
    if spf[p]==p:
        for n in range(p,NMAX+1,p):
            if spf[n]==n:spf[n]=p
            lpf[n]=p
P=[p for p in range(2,NMAX) if spf[p]==p]
@lru_cache(None)
def factor(m):
    ans=[]
    while m>1:
        p=spf[m]; k=0
        while m%p==0:m//=p;k+=1
        ans.append((p,k))
    return ans
@lru_cache(None)
def divisors(n):
    ds=[1]
    for p,e in factor(n):ds=[d*p**k for d in ds for k in range(e+1)]
    return sorted(ds)
def aug(m,r,p):
    b=m-r; R=r; v=carry=0; ds=[]
    while R or b:
        a=R%p; c=b%p; carry=int(a+c+carry>=p);v+=carry
        ds.append((a,p-1-c)); R//=p;b//=p
    if not v:return True,0
    free=False; u=0
    for a,c in reversed(ds):
        if free:z=c
        else:
            z=min(a,c);free=(z<a)
        u=u*p+z
    return r-u<p**v,v

def order(g,p):
    n=p-1
    for q,_ in factor(n):
        while n%q==0 and pow(g,n//q,p)==1:n//=q
    return n

def parity(m,r):
    candidates=range(m//2+1)
    for q in P:
        if q<=r:continue
        roots=set()
        for x in range(q):
            a,b=1,x
            for k in range(1,r): a,b=b,(x*b-k*(m-k+1)*a)%q
            if b==0:roots.add(x)
        candidates=[b for b in candidates if (m-2*b)%q in roots]
        if not candidates:return []
        if len(candidates)<8:break
    out=[]
    for b in candidates:
        x=m-2*b;a,u=1,x
        for k in range(1,r):a,u=u,x*u-k*(m-k+1)*a
        if u==0:out.append(b)
    return out

def sieve():
    counts=[0]*5; out=[]
    for r in range(MINR,MAXR+1):
        bad=[0]*(71*r+1)
        for m in range(1,71*r+1):bad[m]=bad[m-1]+int(lpf[m]>r)
        for m in range(2*r+1,71*r):
            counts[0]+=1
            if lpf[m]>r:
                d=1
                for p,e in factor(m):
                    if p<=r:d*=p**e
                if d<=r//2 or bad[m-1]-bad[m-r]:continue
            counts[1]+=1
            vs={};ok=True
            for p in P:
                if p>r:break
                a,v=aug(m,r,p);vs[p]=v
                if not a or (p>2 and v==1 and m%p==r%p==0):ok=False;break
            if not ok:continue
            counts[2]+=1
            roots=parity(m,r) if vs[2] else []
            if vs[2] and not roots:continue
            counts[3]+=1
            for p,e in factor(m-1):
                if p<=r:continue
                c=m//p
                if not 1<=c<=min(p-2,r//2):continue
                L=order(r*pow(r-1,-1,p)%p,p);d=(p-1)//L
                if L>=3 and (d==1 or (L>=d>=2 and 2*(d-1)*m<d*L*(L-d+1))):ok=False;break
            if not ok:continue
            counts[4]+=1;out.append((r,m,roots))
    assert counts==[288982,108700,8903,5521,2682],counts
    print('arithmetic',counts,flush=True)
    return out

def lucas(n,k,p):
    if n<k or k<0:return 0
    a=1
    while k:
        x,y=n%p,k%p
        if y>x:return 0
        a=a*comb(x,y)%p;n//=p;k//=p
    return a

def first(r,m,p,h,start,stop):
    if h==1:
        j=m%p;x=[r-l for l in range(j+1)];a=[(-1)**l*comb(j,l)%p for l in range(j+1)]
    else:
        if h>r:return stop+1
        x=[r-l*h for l in range(r//h+1)];a=[(-1)**l*lucas(m//h,l,p)%p for l in range(r//h+1)]
    if start>1:a=[u*pow(v,start-1,p)%p for u,v in zip(a,x)]
    for k in range(start,stop+1):
        if sum(a)%p==0:return k
        a=[u*v%p for u,v in zip(a,x)]
    return stop+1

def balanced_orders(m,r,roots,forced=()):
    good=[1]
    for t in divisors(m)[1:]:
        if gcd(r,t)!=1 or not all(d in good for d in divisors(t)[1:-1]):continue
        if t in forced or (t==2 and m%2==0 and roots==[m//2]) or any(lucas(m//t-1,r//t,q) for q,e in factor(t)):
            good.append(t)
    return sorted(good[1:],reverse=True)

def large_primes(m,r):
    return [p for p in P if r<p<m and 0<m%p<r and aug(m,r,p)[1]==1]

def balanced(m,r,roots,forced=()):
    orders=balanced_orders(m,r,roots,forced)
    if not orders:return None
    for p in reversed(large_primes(m,r)):
        j=m%p;mc={};sc={}
        def mixed(h,K):
            if h>r:return True
            old=mc.get(h,(0,True,1))
            if old[0]>=K:return old[1] or old[2]>K
            if not old[1]:return False
            a=first(r,m,p,h,old[0]+1,K);mc[h]=(K,a>K,a)
            return a>K
        for t in orders:
            D=m//t;K=D+j-1
            if t%p==0 or D>=p or K>=p-1:continue
            ds=divisors(t)[1:]
            if not all(mixed(h,min(2,D)) for h in ds):continue
            if K not in sc:sc[K]=first(r,m,p,1,j+1,K)>K
            if sc[K] and all(mixed(h,D) for h in ds):
                assert comb(m,r)%t==0 and comb(m,r)%p==0 and comb(m,r)%(p*p)!=0
                return p,t
    return None
