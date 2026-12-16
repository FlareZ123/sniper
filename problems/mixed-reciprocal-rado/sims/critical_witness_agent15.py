#!/usr/bin/env python3
"""Minimum-number witness at a fixed exact residual using group DP.
Works for all targets 1<=y<=n; does not rely on transferable group excess.
"""
from critical_prime_agent15 import prime
from math import lcm,prod,isqrt
from fractions import Fraction
from collections import Counter
import sys

def witness(n,r,y):
    L=lcm(*range(1,n+1));T=L//y-r
    if T<0:return None
    gps=[]
    for p in range(n,isqrt(n),-1):
        if not prime(p):continue
        m=n//p;d=lcm(*range(1,m+1))
        if d>n:continue
        c=L//(p*d);a=(T*pow(c,-1,p))%p
        mx=T//c;inf=10**9;best=[inf]*(mx+1);prev=[None]*(mx+1);best[0]=0
        coins=[(d//j,p*j) for j in range(1,m+1) if p*j>y]
        for h in range(1,mx+1):
            for w,x in coins:
                if h>=w and best[h-w]+1<best[h]:best[h]=best[h-w]+1;prev[h]=(w,x)
        opts=[]
        for h in range(a,mx+1,p):
            if best[h]>=inf:continue
            v=h;rep=[]
            while v:
                w,x=prev[v];rep.append(x);v-=w
            opts.append((h,best[h],rep))
        if not opts:return None
        gps.append((p,d,c,opts))
    P=prod(p for p,d,c,opts in gps);D=L//P
    T-=sum(opts[0][0]*c for p,d,c,opts in gps)
    if T<0:return None
    q,rem=divmod(T,P);assert rem==0
    den=[x for x in range(y+1,n+1) if all(x%p for p,d,c,opts in gps)]
    inf=10**9;best=[inf]*(q+1);prev=[None]*(q+1);best[0]=0
    coins=[(D//x,x) for x in den]
    for s in range(1,q+1):
        for w,x in coins:
            if s>=w and best[s-w]+1<best[s]:best[s]=best[s-w]+1;prev[s]=(w,x)
    parents=[]
    for p,d,c,opts in gps:
        h0=opts[0][0];new=[inf]*(q+1);choose=[None]*(q+1)
        for h,cost,rep in opts:
            w=(h-h0)*c//P;assert (h-h0)*c%P==0
            for s in range(w,q+1):
                v=best[s-w]+cost
                if v<new[s]:new[s]=v;choose[s]=(w,rep)
        best=new;parents.append(choose)
    if best[q]>=inf:return None
    sz=best[q];rep=[];s=q
    for choose in reversed(parents):
        w,rr=choose[s];rep+=rr;s-=w
    while s:
        w,x=prev[s];rep.append(x);s-=w
    assert len(rep)==sz and all(y<x<=n for x in rep)
    assert Fraction(1,y)-sum((Fraction(1,x) for x in rep),Fraction(0))==Fraction(r,L)
    return Counter(rep)

if __name__=='__main__':
    n=int(sys.argv[1]) if len(sys.argv)>1 else 38
    r=int(sys.argv[2]) if len(sys.argv)>2 else 12052
    best=None
    for y in range(1,n+1):
        w=witness(n,r,y)
        if w is not None:
            a=(sum(w.values()),y,sorted(w.items()));print(a)
            if best is None or a<best:best=a
    print('BEST',best)
