#!/usr/bin/env python3
"""Exact critical Egyptian-fraction deficit using independent large-prime groups.
C_{n+1}=L/r where r is the least positive reachable deficit L-sum L/x.
The prime elimination is exact (see companion manuscript).
"""
from math import lcm,prod,isqrt,gcd
from heapq import heappush,heappop
from fractions import Fraction
import sys,time

def prime(p): return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def prepare(n):
    L=lcm(*range(1,n+1)); groups=[]
    for p in range(n, isqrt(n), -1):
        if not prime(p): continue
        m=n//p;d=lcm(*range(1,m+1))
        if d>n: continue
        w=[d//j for j in range(1,m+1)]
        dist=[None]*p;dist[0]=0;heap=[(0,0)]
        while heap:
            h,r=heappop(heap)
            if dist[r]!=h: continue
            for a in w:
                q=(r+a)%p;v=h+a
                if dist[q] is None or v<dist[q]:
                    dist[q]=v;heappush(heap,(v,q))
        assert all(v is not None for v in dist)
        c=L//(p*d); inv=pow(c,-1,p)
        groups.append((p,d,[dist[(-r*inv)%p]*c for r in range(p)]))
    P=prod(p for p,d,t in groups);D=L//P
    assert D>=1
    bits=1;mask=(1<<D)-1
    den=[x for x in range(2,n+1) if all(x%p for p,d,t in groups)]
    for x in den:
        assert D%x==0
        w=D//x
        while w<D:
            bits=(bits|(bits<<w))&mask;w*=2
    raw=bits.to_bytes((D+7)//8,'little')
    return L,P,D,groups,raw,den

def search(n,limit=10_000_000):
    L,P,D,groups,raw,den=prepare(n)
    t0=time.monotonic()
    print('n',n,'L',L,'D',D,'P',[p for p,d,t in groups],flush=True)
    for r in range(1,min(limit,L)+1):
        T=L-r
        for p,d,t in groups:
            T-=t[r%p]
            if T<0:break
        if T<0:continue
        q,rem=divmod(T,P);assert rem==0
        if (raw[q>>3]>>(q&7))&1:
            print('r',r,'C',Fraction(L,r),'integral',L%r==0,'seconds',round(time.monotonic()-t0,3),flush=True)
            return r,L
    print('no r <=',limit,'seconds',round(time.monotonic()-t0,3),flush=True)
    return None

if __name__=='__main__':
    lo=int(sys.argv[1]) if len(sys.argv)>1 else 1
    hi=int(sys.argv[2]) if len(sys.argv)>2 else 43
    lim=int(sys.argv[3]) if len(sys.argv)>3 else 10_000_000
    for n in range(lo,hi+1):
        search(n,lim)
