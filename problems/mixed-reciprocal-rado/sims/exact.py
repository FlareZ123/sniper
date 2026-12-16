#!/usr/bin/env python3
"""Exact nondecreasing reciprocal enumeration and bitset color propagation."""
from fractions import Fraction as F
from functools import lru_cache
from math import ceil
import sys
def edges(N,L):
    es=set()
    for y in range(1,N//L+1):
        def gen(R,t,lo,mask):
            if R<=0 or R<F(t,N) or R>F(t,lo):return
            if t==1:
                x=1/R
                if x.denominator==1 and lo<=x<=N:es.add(mask|1<<int(x))
                return
            lower=max(lo,int(1/R)+1)
            rem=R-F(t-1,N)
            if rem<=0:return
            lower=max(lower,ceil(1/rem))
            upper=min(N,int(F(t)/R))
            for x in range(lower,upper+1):gen(R-F(1,x),t-1,x,mask|1<<x)
        gen(F(1,y),L,y+1,1<<y)
    return sorted(es,key=lambda m:(m.bit_count(),m))
def solve(N,K,L):
    E=edges(N,L); mask=(1<<(N+1))-1
    nodes=0
    def sat(R,B):
        nonlocal nodes
        nodes+=1
        while True:
            r,b=R,B
            for e in E:
                if e&R:continue
                u=e&~B
                if not u:return None
                if u&(u-1)==0:R|=u
            red=[i for i in range(1,N+1) if R>>i&1]
            dp=[1]
            for j in range(K):
                p=0
                for x in red:p|=dp[-1]<<x
                dp.append(p&mask)
            if dp[K]&R:return None
            B|=dp[K]&~R
            for x in range(1,N+1):
                if (R|B)>>x&1:continue
                for m in range(1,K+1):
                    if m*x>N:break
                    if (dp[K-m]<<(m*x))&R:
                        B|=1<<x;break
            if r==R and b==B:break
        scores={}
        for e in E:
            if e&R:continue
            u=e&~(R|B)
            while u:
                p=u&-u;u-=p;scores[p]=scores.get(p,0)+1
        if not scores:return R,B
        p=max(scores,key=scores.get)
        s=sat(R|p,B)
        return s if s is not None else sat(R,B|p)
    for a in range(1,min(L,N)+1):
        old=nodes;s=sat(1<<a,(1<<a)-2)
        print('minred',a,'nodes',nodes-old,'SAT' if s else 'UNSAT',flush=True)
        if s:return s
    return None
def check_interval(N,K,L,a):
    R=sum(1<<i for i in range(a,K*a))
    assert K*a>max(i for i in range(1,N+1) if R>>i&1)
    assert all(e&R for e in edges(N,L))
if __name__=='__main__':
    for K,L,a in [(6,5,3),(7,5,4)]:
        n=K*L*a
        check_interval(n-1,K,L,a)
        assert solve(n,K,L) is None
        print(K,L,n,'EXACT',flush=True)
