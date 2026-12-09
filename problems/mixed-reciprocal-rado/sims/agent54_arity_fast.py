#!/usr/bin/env python3
"""Faster exact count-mask queries and sparse upper certificates.
Requires agent54_arity.py (the original proved count-mask implementation).
"""
import agent54_arity as b
from functools import lru_cache
from collections import defaultdict
from fractions import Fraction as F
from math import lcm,gcd
import sys,time

@lru_cache(None)
def minimum_filter(W):
    L,P,D,gps,sm=b.arbitrary_structure(W)
    _,gdp=b.arbitrary_prepare(W,1)
    fs=[]
    for (p,pp,d,c,inv,den),dp in zip(gps,gdp):
        mins=[None]*p
        for h,m in enumerate(dp):
            if m and mins[h%p] is None:mins[h%p]=h*c
        fs.append((p,inv,mins))
    return L,tuple(fs)

@lru_cache(maxsize=600000)
def possible(W,r):
    # Any residual at y>1 lifts to the target 1 by adding y-1 copies of y.
    # The group congruence minima cheaply reject impossible r before exact DP.
    L,fs=minimum_filter(W);T=L-r;cost=0
    if T<0:return 0
    for p,inv,mins in fs:
        v=mins[T*inv%p]
        if v is None:return 0
        cost+=v
        if cost>T:return 0
    m1=b.arbitrary_counts(W,1,r)
    if not m1:return 0
    allmask=m1
    for y in W[1:]:
        if L//y<r:break
        if (m1>>(y-1))&~allmask:
            allmask|=b.arbitrary_counts(W,y,r)
    return allmask

@lru_cache(None)
def maxmean(l,bb):
    W=b.denominators(bb-1);L,*_=b.arbitrary_structure(W);best=F(l);w=(1,0,L);r=1
    while r<=l*L//best:
        m=possible(W,r)
        if m:
            j=(m&-m).bit_length()-1
            if j<l:
                M=F((l-j)*L,r)
                if M>best:best=M;w=(None,j,r)
        r+=1
    return best,w,r-1

@lru_cache(None)
def fullseeds(l,bb):
    n=bb-1;W=b.denominators(n);L,*_=b.arbitrary_structure(W)
    ss={bb}|{l*i for i in range(1,bb)};cand=defaultdict(int)
    for j in range(1,n):
        t=l-j
        for r in b.divisors(t*L):
            if r*n>L*(n-j):break
            cand[r]|=1<<j
    for r,js in cand.items():
        for j in b.bitinds(possible(W,r)&js):
            assert (l-j)*L%r==0;ss.add((l-j)*L//r)
    return tuple(sorted(ss))

@lru_cache(None)
def near_residuals(l,bb,Q,N=None):
    W=b.denominators(bb-1);L,*_=b.arbitrary_structure(W);out=set()
    for r in range(1,l*L//Q+1):
        for j in b.bitinds(possible(W,r)):
            t=l-j
            if t>0 and t*L>=Q*r and (N is None or t*L<=N*r):out.add((t,r,L))
    return tuple(sorted(out))

def count_mask_range(n,r,j):return bool(possible(b.denominators(n),r)>>j&1)

def arbitrary_near(l,W,Q,N):
    L,*_=b.arbitrary_structure(W);out=set()
    if possible(W,0)>>l&1:return None
    for r in range(1,l*L//Q+1):
        for j in b.bitinds(possible(W,r)):
            t=l-j
            if t>0 and Q*r<=t*L<=N*r:out.add((t,F(r,L)))
    return tuple(sorted(out))

@lru_cache(None)
def arbitrary_seeds(l,W,Q,N):
    L,*_=b.arbitrary_structure(W)
    if possible(W,0)>>l&1:return None
    cand=defaultdict(int)
    for t in range(1,l+1):
        j=l-t
        for r in b.divisors(t*L):
            if r*N<t*L:continue
            if r*Q>t*L or r>L:break
            cand[r]|=1<<j
    out=set()
    for r,js in cand.items():
        for j in b.bitinds(possible(W,r)&js):out.add((l-j)*L//r)
    return tuple(sorted(out))

def gap_upper(k,l,a,bb,g,verbose=False):
    Q=k*bb;N=k*l*a;H=b.Hvalue(k,l,bb)
    assert 0<g<=k and Q+g<=N and Q+g in fullseeds(l,bb)
    allG=b.semigaps(g);ncert=0;bad=[];covered=[]
    for G in sorted(allG,key=lambda x:(len(x),x)):
        W=tuple(range(1,bb))+tuple(bb+h for h in G)
        if any(set(G0)<=set(G) for G0 in covered):continue
        Ts=arbitrary_seeds(l,W,Q,N)
        if Ts is None:covered.append(G);ncert+=1;continue
        T=next((x for x in Ts if x>=H or x==Q),None)
        if T is not None:
            covered.append(G);ncert+=1
            if verbose:print('direct',G,T,flush=True)
            continue
        ds=[h for h in range(1,g+1) if h not in G]
        lim=min(k,max(Ts,default=Q)-Q);sums=b.add_sums(ds,k,lim)[-1]
        T=next((x for x in Ts if x-Q<=lim and sums>>(x-Q)&1),None)
        if T is not None:
            ncert+=1
            if verbose:print('sum',G,T,flush=True)
        else:bad.append(G)
    return not bad,(len(allG),ncert,bad)

def install():
    for f in (maxmean,fullseeds,near_residuals,count_mask_range,arbitrary_near,gap_upper):
        setattr(b,f.__name__,f)

if __name__=='__main__':
    if sys.argv[1:]==['test']:
        for n in range(1,11):
            W=b.denominators(n);L,*_=b.arbitrary_structure(W)
            for r in range(L+1):
                v=0
                for y in W:v|=b.arbitrary_counts(W,y,r)
                assert possible(W,r)==v,(n,r)
        print('target-one mask reduction PASS')
    else:
        install()
        for l in map(int,sys.argv[1:] or ['39']):b.verify_row(l)
