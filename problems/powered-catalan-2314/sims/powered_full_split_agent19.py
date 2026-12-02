#!/usr/bin/env python3
"""Exact min-split DP and independent literal checks of full Lin-Fu recurrence.
Counter keys are (rmin,lmin,rmax-high,asc) for perms and (zero,max,rmin,rep)
for inversion sequences. F/G/H mark only rmax entries above the asc cutoff.
"""
from collections import Counter
from functools import lru_cache
from math import comb
from itertools import permutations
import sys
ONE=Counter({(0,0,0,0):1})

@lru_cache(None)
def aproj(which,args):
    p=F(*args) if which==0 else H(*args)
    d=Counter()
    for (k,v,w,q),n in p.items():d[v,w,q]+=n
    return d
@lru_cache(None)
def bproj(m,r):
    d=Counter()
    for (k,v,w,q),n in G(m,r).items():d[k,w,q]+=n
    return d

def add_empty(out,A,root_high=False):
    for (v,w,q),n in A.items():out[1,v+1,w+root_high,q]+=n

def add_pair(out,A,B,m):
    for (va,wa,qa),na in A.items():
        for (kb,wb,qb),nb in B.items():out[kb+1,va+1,wa+wb,qa+qb+1]+=m*na*nb

@lru_cache(None)
def F(m,r):
    if m+r==0:return ONE
    root_high=m==0
    if root_high:r-=1
    else:m-=1
    out=Counter();add_empty(out,aproj(0,(m,r)),root_high)
    for j in range(1,r+1):
        for lo in range(m+1):
            for hi in range(j):
                add_pair(out,aproj(0,(m-lo+j-1-hi,r-j)),bproj(lo,hi+1),comb(m,lo)*comb(j-1,hi))
    return out

@lru_cache(None)
def G(m,r):return H(m,0,r)
@lru_cache(None)
def H(a,b,c):
    if a==0:return F(b,c)
    a-=1;out=Counter()
    if a+b+c:add_empty(out,aproj(1,(a,b,c)))
    for j in range(1,c+1):
        for al in range(a+1):
            for bl in range(b+1):
                for hi in range(j):
                    if a-al+b-bl+j-1-hi+c-j==0:continue
                    add_pair(out,aproj(1,(a-al,b-bl+j-1-hi,c-j)),bproj(al+bl,hi+1),comb(a,al)*comb(b,bl)*comb(j-1,hi))
    return out

def recurrence(parent):
    out=Counter()
    for (h,v,w,q),n in parent.items():
        out[h+1,v,w,q+1]+=n
        for k in range(1,h+1):
            if k==1:out[k,v+1,w+1,q]+=n
            elif k<h:
                out[k,v+1,w+1,q]+=n
                out[k,v,w+1,q]+=(k-1)*n
            else:
                out[k,v,w+1,q]+=n
                out[k,v+1,w,q]+=n
                if k>2:out[k,v,w,q]+=(k-2)*n
    return out

def avoid(p):
    n=len(p)
    return not any(p[j]<p[i]<p[i+1]<p[k] for i in range(n-3) for j in range(i+2,n-1) for k in range(j+1,n))
def stats(p,m):
    n=len(p)
    return (sum(p[i]<min(p[i+1:],default=n+1) for i in range(n)),sum(p[i]<min(p[:i],default=n+1) for i in range(n)),sum(p[i]>max(p[i+1:],default=0) and p[i]>m for i in range(n)),sum(a<b for a,b in zip(p,p[1:])))
def literal(n):
    fs=[Counter() for _ in range(n+1)];gs=[Counter() for _ in range(n+1)]
    for p in permutations(range(1,n+1)):
        if not avoid(p):continue
        t=min((b-1 for a,b in zip(p,p[1:]) if a<b),default=n)
        S=min(p[0],t+1)
        for m in range(t+1):fs[m][stats(p,m)]+=1
        for m in range(S):gs[m][stats(p,m)]+=1
    for m in range(n+1):
        assert F(m,n-m)==fs[m],('F',n,m)
        assert G(m,n-m)==gs[m],('G',n,m)

def inv_literal(n):
    out=Counter()
    def rec(e,used,lo):
        if len(e)==n:
            out[e.count(0),sum(v==i for i,v in enumerate(e)),sum(e[i]<min(e[i+1:],default=n) for i in range(n)),n-len(used)]+=1
            return
        for v in range(lo,len(e)+1):
            rec(e+(v,),used|{v},v if v in used else lo)
    rec((),set(),0);return out

if __name__=='__main__':
    N=int(sys.argv[1]) if len(sys.argv)>1 else 12
    p=Counter({(1,1,1,0):1})
    for n in range(1,N+1):
        assert F(0,n)==p,(n,'recurrence')
        if n<=8:
            literal(n);assert inv_literal(n)==p,(n,'inversion')
        print(n,sum(p.values()),len(p),'PASS',flush=True)
        p=recurrence(p)
