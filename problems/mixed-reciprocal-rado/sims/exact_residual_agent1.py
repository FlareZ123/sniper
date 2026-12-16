#!/usr/bin/env python3
"""Exact attainable residual test using all maximal-prime-power groups.
Usage: python exact_residual.py n R [R ...].
Pure integer arithmetic; a witness is reconstructed for every attainable R.
"""
from math import lcm, prod, isqrt
from fractions import Fraction
from functools import lru_cache
from collections import Counter
import heapq
def prime(n):
 return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def groups(n):
 L=lcm(*range(1,n+1));out=[]
 for p in range(n,1,-1):
  if not prime(p): continue
  A=p
  while A*p<=n:A*=p
  d=lcm(*range(1,n//A+1));c=L//(A*d);ci=pow(c,-1,p)
  assert A*A>n and d%p!=0 and L%(A*d)==0
  weights=[d//j for j in range(1,n//A+1)]
  H=[10**20]*p;H[0]=0;heap=[(0,0)]
  while heap:
   x,r=heapq.heappop(heap)
   if x!=H[r]:continue
   for w in weights:
    a=(r+w)%p
    if x+w<H[a]: H[a]=x+w;heapq.heappush(heap,(x+w,a))
  out.append((p,A*d,[H[(-r*ci)%p] for r in range(p)]))
 return L,out

import sys

def coin_bits(coins, cap, keep=False):
    bits=1; mask=(1<<(cap+1))-1; history=[bits]
    for w in coins:
        h=w
        while h<=cap:
            bits=(bits|(bits<<h))&mask; h*=2
        if keep: history.append(bits)
    return (bits,history) if keep else bits

def reconstruct(coins,history,target):
    ans=[]
    for i,w in reversed(list(enumerate(coins))):
        c=0
        while not ((history[i]>>target)&1):
            target-=w; c+=1; assert target>=0
        ans.append(c)
    assert target==0
    return ans[::-1]

@lru_cache(None)
def setup(n):
    L,raw=groups(n); primes=[x[0] for x in raw]; P=prod(primes); D=L//P
    smooth=[x for x in range(2,n+1) if D%x==0]
    coins=[D//x for x in smooth]
    sbits=coin_bits(coins,D-1)
    ginfo=[]
    for p,ad,cost in raw:
        A=p
        while A*p<=n: A*=p
        d=ad//A; denoms=list(range(A,n+1,A)); ws=[d//j for j in range(1,len(denoms)+1)]
        assert all(d%j==0 for j in range(1,len(denoms)+1)); assert D%(ad//p)==0
        inc=D//(ad//p)
        transfer=ad//p<=n and ad//p>=2
        ginfo.append((p,A,d,ad,cost,denoms,ws,inc,transfer,coin_bits(ws,ad-1)))
    assert sorted(smooth+[x for g in ginfo for x in g[5]])==list(range(2,n+1))
    return L,P,D,smooth,coins,sbits,ginfo

def test(n,R,witness=True):
    L,P,D,smooth,coins,bits,info=setup(n)
    if not 0<R<=L: return None
    h=[g[4][R%g[0]] for g in info]
    T=L-R-sum((L//g[3])*v for g,v in zip(info,h))
    assert T%P==0
    t=T//P
    if t<0:return None
    mask=(1<<(t+1))-1; bits&=mask
    histories=[]
    for i,g in enumerate(info):
        p,A,d,ad,cost,denoms,ws,inc,transfer,hbits=g
        if transfer or ad//p==1: continue
        choices=[j*inc for j in range(min(t//inc,(ad-1-h[i])//p)+1) if (hbits>>(h[i]+j*p))&1]
        if not choices: return None
        if len(choices)==1: assert choices==[0];continue
        histories.append((i,bits,choices));new=0
        for s in choices: new|=bits<<s
        bits=new&mask
    if not ((bits>>t)&1):return None
    if not witness:return True
    for i,bits,choices in histories[::-1]:
        for s in choices:
            if s<=t and ((bits>>(t-s))&1):h[i]+=s//info[i][7]*info[i][0];t-=s;break
        else: raise AssertionError('No predecessor')
    counter=Counter();_,hist=coin_bits(coins,t,True)
    for x,c in zip(smooth,reconstruct(coins,hist,t)):counter[x]+=c
    for g,v in zip(info,h):
        denoms,ws=g[5:7];_,hist=coin_bits(ws,v,True)
        for x,c in zip(denoms,reconstruct(ws,hist,v)):counter[x]+=c
    counter=+counter
    assert sum((L//x)*c for x,c in counter.items())==L-R
    return dict(sorted(counter.items()))

if __name__=='__main__':
    n=int(sys.argv[1]);L,*_=setup(n)
    for R in map(int,sys.argv[2:]):
        w=test(n,R)
        print(n,R,'ATTAINABLE' if w is not None else 'IMPOSSIBLE',Fraction(L,R), w,flush=True)
