#!/usr/bin/env python3
"""Exact degree-aware, colored ordinary-domination split (Agent 1)."""
from fractions import Fraction as Q
from math import comb
from functools import lru_cache as cache
from stratified_frontier_agent1 import (dense,low,hybrid,sequential,interleave,
    nested2,anchor3,gamma_split2,gb3,ginterleave,paircase,disjoint,pair_repair2,gadvance,F)

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def H(n,k,d):return Q(C(n-k,d),C(n,d))

@cache(None)
def shrink(V,x,b,o,g,l,d):
    """New deficit cap after one greedy selection; d bounds original degree of deficits."""
    if not x:return 0
    L=min(V,max(1,d-o+1))
    return min(x-(x*L+V-1)//V,gadvance(V,x,b,o,g,l,False))

@cache(None)
def cost(M,d,b,g,l,r,s,x,y):
    V=M-r-s;x=min(x,V);y=min(y,V)
    if x<y:return cost(M,d,b,g,l,s,r,y,x)
    if not x and not y:return 0
    if V<=1:return V
    z=min(V,x+y)
    if x:z=min(z,1+cost(M,d,b,g,l,r+1,s,shrink(V,x,b,s,g,l,d),min(y,V-1)))
    if y:z=min(z,1+cost(M,d,b,g,l,r,s+1,min(x,V-1),shrink(V,y,b,r,g,l,d)))
    return z

def global_reference(n,b,s,d,A,t):
    if t<4 or d>A:return False
    # N(u) has pairwise-intersecting traces of all other vertices when gamma(H)>=4.
    f=F(d,s,d)[0];z=(n-d-1)*f;x=z.numerator//z.denominator
    for h in range(A-d):
        if not x:return True
        x=shrink(n-d-h,x,b,(d+1)//2,t,s,d)
    return not x

@cache(None)
def global_pair_lower(n,b,A):
    for s in range(b-3):
        if sequential(n,b,s)<=A or interleave(n,b,s,A) is not None or s and paircase(n,0,0,s,A):return n
        if s==b-4:return s
        M=n-2-s;q=b-4-s;w=b-2-s
        if 2+2*M//w<=A or nested2(M,2,w,q,A):continue
        return s
    raise AssertionError((n,b,A))

@cache(None)
def global_degree_lower(n,b,A,s,t):
    for d in range(max(s+1,t-1),n):
        if dense(n,0,0,d,A) or low(n,0,0,d,s,A) or hybrid(n,0,d,s,A) or global_reference(n,b,s,d,A,t):continue
        return d
    return n

def compositions(M,t):
    if t==1:yield (M,);return
    for i in range(M+1):
        for a in compositions(M-i,t-1):yield (i,)+a

@cache(None)
def trace_bounds(M,t,g,c,l0):
    """Relax counts of R vertices with j neighbors in D, j<=t-1."""
    a=t//2;b=t-a
    miss=[Q(C(t-j,a),C(t,a))+Q(C(t-j,b),C(t,b)) for j in range(t)]
    repair=[Q(C(j,a),C(t,a))+Q(C(j,b),C(t,b)) for j in range(t)]
    max_sum=Q(-1);pairs=[]
    for x in compositions(M,t):
        if sum(j*v for j,v in enumerate(x))<t*c:continue
        if sum(C(j,2)*v for j,v in enumerate(x))<C(t,2)*max(0,l0-t+2):continue
        if sum(p*v for p,v in zip(repair,x))<g:continue
        z=sum(p*v for p,v in zip(miss,x));max_sum=max(max_sum,z)
        pairs.append((x[0],z-2*x[0]))
    best={}
    for x,y in pairs:best[x]=max(best.get(x,Q(-1)),y)
    out=[];v=Q(-1)
    for x,y in sorted(best.items(),reverse=True):
        if y>v:out.append((x,y));v=y
    return max_sum,tuple(out)

def dense_anchor(M,t,g,c,l0,d,A):
    max_sum,pairs=trace_bounds(M,t,g,c,l0)
    if max_sum<0:return True
    for k in range(0,min(M-1,A-t)+1):
        f,j=F(M-1,d,k)
        z=max(f*x+j*y for x,y in pairs)
        if t+k+Q(M-k,M)*z<A+1:return True
    return False

@cache(None)
def greedy_anchor(M,t,g,c,l0,d,l,A):
    max_sum,_=trace_bounds(M,t,g,c,l0)
    if max_sum<0:return True
    for k in range(0,min(M-1,A-t)+1,2):
        V=M-k;r=k//2
        d_eff=max(d,c+t-1-(t+1)//2)
        E=Q(V,M)*max_sum*H(M-1,r,d_eff)
        z=E.numerator//E.denominator;cap=min(V,M-c)
        # Both deficit caps hold; choose a realization with sum <= floor(E).
        ok=True
        for x in range(min(cap,z)+1):
            y=min(cap,x,z-x)
            if t+k+cost(M,d_eff,g+t//2,g,l,r,r,x,y)>A:
                ok=False;break
        if ok:return True
    return False

def colored_branch(n,b,A,s,t,verbose=False):
    if not 2<=t<=4:return False
    s=max(s,t-2);M=n-t;g=b-t;q=max(0,g-2)
    d0=global_degree_lower(n,b,A,s,t)
    if d0==n:return True
    c=max(0,d0-t+1)
    for l in range(max(1,q),M-1):
        if ginterleave(M,g,g,l,A-t) is not None or paircase(M,t,0,l,A):return True
        if disjoint(M,t,l,A) or q>=3 and pair_repair2(M,t,0,q,l,A):continue
        for d in range(l+1,M):
            if dense(M,t,0,d,A) or low(M,t,0,d,l,A) or hybrid(M,t,d,l,A):continue
            if dense_anchor(M,t,g,c,s,d,A) or greedy_anchor(M,t,g,c,s,d,l,A):continue
            if verbose:print('branch gap',n,b,t,'s',s,'d0',d0,'l',l,'d',d,flush=True)
            cost.cache_clear();shrink.cache_clear()
            return False
        cost.cache_clear();shrink.cache_clear()
    return True

def gamma_split4(n,b,A,verbose=False):
    s=global_pair_lower(n,b,A)
    if s==n:return True
    for t in range(1,b+1):
        if gb3(n,0,t,b,A) or gb3(n-t,t,b-t,b-t,A):continue
        if colored_branch(n,b,A,s,t,verbose):continue
        if verbose:print('unresolved gamma',n,b,t,flush=True)
        return False
    return True

def scan(lo,hi):
    ans={}
    for n in range(hi,lo-1,-1):
        bad=[];cap=(n+2)//2
        for b in range(7,cap+1):
            A=max(3*(n-1)//b,b-1);a=sequential(n,b,0)
            if a<b:cap=b-1;break
            if a<=A or interleave(n,b,0,A) is not None or gamma_split2(n,b,A) or anchor3(n,b,A) or gamma_split4(n,b,A,True):
                if A==b-1:cap=b-1;break
                continue
            bad.append(b)
        ans[n]=(cap,bad);print('order',n,'cap',cap,'unresolved',bad,flush=True)
    return ans
if __name__=='__main__':
    import sys
    lo,hi=map(int,sys.argv[1:3]) if len(sys.argv)>1 else (45,52)
    ans=scan(lo,hi)
    assert all(not bad for n,(cap,bad) in ans.items() if 47<=n<=52)
    assert all(cap<=11 for n,(cap,bad) in ans.items() if 45<=n<=48)
    if 45 in ans:assert set(ans[45][1])<={7}
    if 46 in ans:assert set(ans[46][1])<={8}
