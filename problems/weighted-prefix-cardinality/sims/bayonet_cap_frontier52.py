#!/usr/bin/env python3
"""Finite bayonet cap search with deadline-envelope continuation.

A78's exact integer bounds and four previously certified literal exclusions
are reused; this file adds a stronger constructive continuation certificate.
A failed branch is only a scalar profile, not a literal UD counterexample.
"""
import importlib.util
import sys
from math import comb
from pathlib import Path

R=int(sys.argv[1]) if len(sys.argv)>1 else 3
LIMIT=int(sys.argv[2]) if len(sys.argv)>2 else 30
EXTRA=sys.argv[3:]
sys.argv=[sys.argv[0],str(R),str(LIMIT),"0,2,1,1,2",
          "0,2,1,1,1,2","0,2,1,0,3"]+EXTRA
p=Path(__file__).with_name("bayonet_bounded_rank78.py")
spec=importlib.util.spec_from_file_location("prior",p)
a=importlib.util.module_from_spec(spec);spec.loader.exec_module(a)
nodes=[0]*(LIMIT+1); direct=[0]*(R+1); envelope=[0]*(LIMIT+1)
excluded=[0]*len(a.FORBIDDEN); checks=0

def expand(h):
    return [1]+[h[j]+h[j-1] for j in range(1,R+1)]

def freeze(h, k, total, bound, offset=0, paid=0):
    """Fixed-rank continuation using ORIGINAL deadline bound minus
    already paid envelope units. It is not legal to recompute a Kraft
    upper bound from the fictitious envelope's consumed probability."""
    for rank in range(2,R+1):
        need=2**(rank-1)
        for t in range(1,100):
            stock=sum(h[j]*comb(t,rank-j) for j in range(rank+1))
            if 4*comb(t,rank)>=need*11*(k+offset+t):
                # From here the ratio binom(t,rank)/(k+offset+t)
                # increases, so the global cumulative bound suffices.
                return rank
            rem=bound(offset+t)-paid
            if rem<0 or stock<need*rem:break
    return 0

def continuation(k,total,h,M):
    global checks
    def bound(t):
        return a.upper(k,total,M,t)
    r=freeze(h,k,total,bound)
    if r:
        direct[r]+=1
        return True
    # The envelope dominates every possible future cumulative unit count.
    # A fictitious selected unit can be delayed by appending only a's;
    # all selected prefix leaves stay incomparable and all ranks unchanged.
    # Dyadic leaves at one deadline partition into exact unit bundles.
    paid=0; H=h
    for t in range(1,13):
        u=bound(t)
        if u<paid: # fail closed if an implementation assumption is violated
            raise AssertionError(("nonmonotone envelope",k,t,paid,u))
        H=a.greedy(expand(H),u-paid)
        if H is None:return False
        paid=u
        checks+=1
        if freeze(H,k,total,bound,t,paid):
            envelope[k]+=1
            return True
    return False

def dfs(k,total,H,M,profile):
    nodes[k]+=1
    if continuation(k,total,H,M):return None
    if k==LIMIT:return ("uncertified",profile,H)
    i=k+1
    pre=expand(H)
    cap=a.upper(k,total,M,1)
    if i==1:cap=min(cap,0)
    for c in range(cap,-1,-1):
        pp=profile+[c]
        hit=next((z for z,f in enumerate(a.FORBIDDEN)
                  if len(pp)>=len(f) and all(x>=y for x,y in zip(pp,f))),None)
        if hit is not None:
            excluded[hit]+=1;continue
        h=a.greedy(pre,c)
        if h is None:return ("scalar cap failure",pp,pre)
        m=[b*M[j]+c*(b-aa)*a.powA[j][i-1] for j,(aa,b) in enumerate(a.P)]
        out=dfs(i,total+c,h,m,pp)
        if out is not None:return out
    return None

if __name__=="__main__":
    out=dfs(0,0,[1]+[0]*R,[0]*len(a.P),[])
    print("rank",R,"nodes",nodes,"direct",direct,"envelope",envelope,
          "envelope steps",checks,"exclusions",excluded,flush=True)
    print("RESULT",out if out else "all branches safe",flush=True)
    if out is not None:sys.exit(1)
