#!/usr/bin/env python3
"""A23 exact higher-order intersection spectrum and selected-witness repairs.
Core is standalone standard-library arithmetic. The frontier wrapper imports prior
A1 certificates for branches already solved by them.
"""
from functools import lru_cache as cache
from fractions import Fraction as Q
from math import comb
@cache(None)
def C(n,k):return comb(n,k) if 0<=k<=n else 0
@cache(None)
def H(n,k,d):return Q(C(n-k,d),C(n,d))
@cache(None)
def unionpq(x,p,q,d):
    c,e,f=C(x,p),C(x,q),C(x,p+q)
    return C(d,p)*e*f+C(d,q)*c*f-C(d,p+q)*c*e,c*e*f
@cache(None)
def expect_ok(M,x,p,q,d,z,a):
    u,v=unionpq(x,p,q,d)
    if x==p+q or a==2:return (M-x)*u>=z*v
    if a==1:U,V=C(d-1,q),C(x-1,q)
    else:U,V=unionpq(x-1,p,q,d-1)
    return (M-x)*u*V+(x-p-q)*U*v>=z*v*V
@cache(None)
def lower(M,x,b,o,h,L,g):
    assert 1<=x<=M
    d=1
    def strengthen(test):
        nonlocal d
        if test(d):return True
        if not test(x):d=x+1;return False
        lo,hi=d+1,x
        while lo<hi:
            m=(lo+hi)//2
            if test(m):hi=m
            else:lo=m+1
        d=lo;return True
    # Common-neighborhood moments, including mixed with existing own-color vertices.
    for k in range(1,max(len(L),g-1)+1):
        l=max(L[k-1] if k<=len(L) else 0,g-k)
        z=l-o
        if z<=0:continue
        if k<=x and not strengthen(lambda d:(M-x)*C(d,k)+x*C(d-1,k)>=z*C(x,k)):return d
        for a in range(1,min(h,k-1)+1):
            p=k-a
            if p<=x and not strengthen(lambda d:(M-x)*C(d,p)>=z*C(x,p)):return d
    # Complement repair: disjoint nonempty X seeds, optionally own-color witnesses.
    for a in range(min(h,2)+1):
        for k in range(2,min(x,b-o-a-1)+1):
            z=b-o-a-k
            for p in range(1,k//2+1):
                q=k-p
                if not strengthen(lambda d:expect_ok(M,x,p,q,d,z,a)):return d
    return d
@cache(None)
def advance(M,c,b,o,h,L,g,first=False):
    c=min(M,c)
    if c<=0:return 0
    if first:
        w=lower(M,c,b,o,h,L,g)
        return -1 if w>c else c-w
    z=0
    for x in range(c,0,-1):
        if x-1<=z:break
        w=lower(M,x,b,o,h,L,g)
        if w<=x:z=max(z,x-w)
    return z
def insert(front,x,y):
    if any(a<=x and b<=y for a,b in front):return
    front[:]=[(a,b) for a,b in front if not(x<=a and y<=b)];front.append((x,y))
@cache(None)
def interleave(n,b,L,A,g):
    level={(0,0):[(n,n)]}
    for k in range(min(n,A)+1):
        nex={};M=n-k
        for (r,o),front in level.items():
            for x,y in front:
                if (x==0 and y==0 and r and o) or M==0:return k
                if k==A:continue
                if x:
                    z=advance(M,x,b,o,r,L,g,first=r==0)
                    if z<0:return -1
                    key=(r+1,o);a=z;c=min(y,M-1)
                    if key[0]>key[1]:key=key[::-1];a,c=c,a
                    insert(nex.setdefault(key,[]),a,c)
                if y:
                    z=advance(M,y,b,r,o,L,g,first=o==0)
                    if z<0:return -1
                    key=(r,o+1);a=min(x,M-1);c=z
                    if key[0]>key[1]:key=key[::-1];a,c=c,a
                    insert(nex.setdefault(key,[]),a,c)
        level=nex
    return None
@cache(None)
def monochrome(M,b,g,s,L,A):
    if s>=A:return False
    x=M-s
    for h in range(A-s):
        if not x:return True
        x=advance(M-s-h,x,b,s,h,L,g,first=h==0)
        if x<0:return True
    return not x
@cache(None)
def cost(M,b,g,L,r,s,x,y):
    V=M-r-s;x=min(x,V);y=min(y,V)
    if x<y:return cost(M,b,g,L,s,r,y,x)
    if not x and not y:return 0
    if V<=1:return V
    z=min(V,x+y)
    if x:z=min(z,1+cost(M,b,g,L,r+1,s,advance(V,x,b,s,r,L,g),min(y,V-1)))
    if y:z=min(z,1+cost(M,b,g,L,r,s+1,min(x,V-1),advance(V,y,b,r,s,L,g)))
    return z
@cache(None)
def failfront(M,b,g,L,r,s,K,cap_sum,capx,capy):
    out=[];besty=capy+1
    for x in range(capx+1):
        hi=min(capy,cap_sum-x,besty-1)
        if hi<0:break
        # Enumerate, not binary-search: no monotonicity of the cost bound is needed.
        for y in range(hi+1):
            if cost(M,b,g,L,r,s,x,y)>K:
                out.append((x,y));besty=y;break
        if besty==0:break
    return tuple(out)
@cache(None)
def lin2(front):
    if not front:return ((Q(0),Q(0)),)
    if (0,0) in front:return ()
    ans=set()
    if all(x>0 for x,y in front):ans.add((max(Q(1,x) for x,y in front),Q(0)))
    if all(y>0 for x,y in front):ans.add((Q(0),max(Q(1,y) for x,y in front)))
    for x,y in front:
        for u,v in front:
            D=x*v-u*y
            if not D:continue
            a=Q(v-y,D);b=Q(x-u,D)
            if a>=0 and b>=0 and all(a*i+b*j>=1 for i,j in front):ans.add((a,b))
    return tuple(ans)
@cache(None)
def sample(M,b,g,A,L):
    for k in range(1,len(L)):
        T=L[k-1];h=L[k];ref=k
        for r in range(min(T,A)+1):
            for s in range(min(r,T-r,A-r)+1):
                z=r+s
                if not z:continue
                V=M-z;N=M-T-ref
                assert N>=0
                X=N*H(T,r,h)+ref*(r==0);Y=N*H(T,s,h)+ref*(s==0)
                if T>z:
                    X+=(T-z)*H(T-1,r,h);Y+=(T-z)*H(T-1,s,h)
                cap_sum=V-(ref if r and s else 0) if z==T else 2*V-(ref*2 if r and s else ref)
                capx=V-ref if r else V;capy=V-ref if s else V
                front=failfront(M,b,g,L,r,s,A-z,cap_sum,capx,capy)
                if any(a*X+bb*Y<1 for a,bb in lin2(front)):return True
    return False
@cache(None)
def spectrum(M,b,g,A,L):
    assert g>=4 and L[-1]>=1
    k=len(L);s=L[-1]
    if interleave(M,b,L,A,g) is not None:return True
    if k<=g-2 and monochrome(M,b,g,s,L,A):return True
    if sample(M,b,g,A,L):return True
    if k>=g-1:return False
    return all(spectrum(M,b,g,A,L+(h,)) for h in range(max(1,g-(k+1)),s))
def clear():
    for f in (lower,advance,interleave,monochrome,cost,failfront,lin2,sample,spectrum):f.cache_clear()

# Frontier wrapper: inherited branch tests are not replaced, only extended.
import stratified_frontier_agent1 as B
from colored_domination_frontier import global_pair_lower,global_degree_lower,global_reference,dense_anchor,greedy_anchor
@cache(None)
def global_spec(n,b,A,s,t):
    if t<4:return False
    for l in range(max(s,t-2),n-1):
        if B.paircase(n,0,0,l,A):return True
        d0=global_degree_lower(n,b,A,l,t)
        if d0==n:continue
        if interleave(n,b,(d0,l),A,t) is not None or monochrome(n,b,t,l,(d0,l),A):continue
        for d in range(d0,n):
            if B.dense(n,0,0,d,A) or B.low(n,0,0,d,l,A) or B.hybrid(n,0,d,l,A) or global_reference(n,b,l,d,A,t):continue
            if spectrum(n,b,t,A,(d,l)):continue
            return False
    return True
@cache(None)
def residual_spec(n,b,A,s,t,verbose=False):
    M=n-t;g=b-t;q=g-2
    if g<4:return False
    ss=max(s,t-2);d0=global_degree_lower(n,b,A,ss,t)
    if d0==n:return True
    c=max(0,d0-t+1);bad=[]
    for l in range(q,M-1):
        if B.ginterleave(M,g,g,l,A-t) is not None or B.paircase(M,t,0,l,A):break
        if B.disjoint(M,t,l,A) or q>=3 and B.pair_repair2(M,t,0,q,l,A):continue
        dd=max(l+1,d0-(t-1))
        if interleave(M,g,(dd,l),A-t,g) is not None or monochrome(M,g,g,l,(dd,l),A-t):continue
        for d in range(dd,M):
            if B.dense(M,t,0,d,A) or B.low(M,t,0,d,l,A) or B.hybrid(M,t,d,l,A):continue
            if 2<=t<=4 and (dense_anchor(M,t,g,c,ss,d,A) or greedy_anchor(M,t,g,c,ss,d,l,A)):continue
            if spectrum(M,g,g,A-t,(d,l)):continue
            bad.append((l,d))
            if not verbose:return False
        clear()
    if verbose:print("  residual",n,b,t,"bad",bad,flush=True)
    return not bad
def test(n,b,A,verbose=False):
    if B.sequential(n,b,0)<=A or B.interleave(n,b,0,A) is not None:return True
    s=global_pair_lower(n,b,A)
    if s==n:return True
    if interleave(n,b,(s+1 if s else 0,s),A,0) is not None:return True
    ts=[]
    for t in range(1,b+1):
        if B.gb3(n,0,t,b,A) or B.gb3(n-t,t,b-t,b-t,A):continue
        if interleave(n,b,(max(s+1 if s else 0,t-1),max(s,t-2)),A,t) is not None:continue
        if global_spec(n,b,A,s,t) or residual_spec(n,b,A,s,t,verbose):continue
        ts.append(t)
    if verbose and ts:print("  t gaps",n,b,ts,flush=True)
    return not ts
def scan(lo,hi):
    ans={}
    for n in range(hi,lo-1,-1):
        bad=[]
        for b in range(7,(n+2)//2+1):
            A=max(b-1,3*(n-1)//b)
            if test(n,b,A,True):
                if A==b-1:break
            else:bad.append(b)
            clear()
        print("n",n,"bad",bad,flush=True);ans[n]=bad
    return ans
if __name__=="__main__":
    import sys
    lo,hi=map(int,sys.argv[1:3]) if len(sys.argv)>1 else (41,44)
    ans=scan(lo,hi)
    assert all(not bad for n,bad in ans.items() if 41<=n<=44)
    if (lo,hi)==(41,44):print("PASS n=41..44 b>=7; conditional uniform cutoff 41")
