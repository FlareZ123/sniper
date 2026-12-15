#!/usr/bin/env python3
"""Exact worst-profile cumulative tail of TOTAL higher-primary chain excess."""
from functools import lru_cache as cache
from spectral_tail33 import prime_types, rankmap

@cache(None)
def group_mass(e,selfpair,k,j):
    q=1<<e
    ranks=[rankmap(q,k,j,r) for r in range(min(k,j)+1)]
    mass=[0]*(k+1)
    if selfpair:
        for r,v in enumerate(ranks):mass[max(0,k-2*r)]+=v
    else:
        for r,v in enumerate(ranks):
            for s,w in enumerate(ranks):mass[max(0,k-r-s)]+=v*w
    assert sum(mass)==q**(k*j*(1 if selfpair else 2))
    return tuple(mass)

def tails(mass):
    out=[];v=0
    for w in reversed(mass[1:]):v+=w;out.append(v)
    while out and out[0]==0:out.pop(0)
    return tuple(reversed(out))

def from_tails(t,T):
    return tuple(x-y for x,y in zip((T,)+t,t+(0,)))

def dominates(a,b):
    return len(a)>=len(b) and all(x>=y for x,y in zip(a,b))

def insert(states,x):
    if any(dominates(y,x) for y in states):return
    states[:]=[y for y in states if not dominates(x,y)]
    states.append(x)

def multiply(a,mass,T):
    v=from_tails(a,T);den=sum(mass)
    out=[0]*(len(v)+len(mass)-1)
    for i,x in enumerate(v):
        if x:
            for k,y in enumerate(mass):out[i+k]+=x*y
    assert all(x%den==0 for x in out)
    return tails([x//den for x in out])

@cache(None)
def worst_tails(b,j,p):
    """For each positive E, exact MAX tail over relaxed old profiles."""
    assert b>=0 and j>=0 and p>=0
    T=1<<(2*b*j)
    if not b or not p:return ()
    dp=[[] for _ in range(b+1)];dp[0]=[()]
    for e in range(3,2*b+1):
        S,P=prime_types(e)
        for selfpair,num in ((True,S),(False,P)):
            if not num:continue
            unit=e//2 if selfpair else e
            if unit>b:continue
            opts=[(unit*k,group_mass(e,selfpair,k,j))
                  for k in range(1,min(p,b//unit)+1)]
            for _ in range(min(num,b//unit)):
                for c in range(b-unit,-1,-1):
                    for old in dp[c]:
                        for cost,m in opts:
                            if c+cost>b:break
                            insert(dp[c+cost],multiply(old,m,T))
                cheaper=[]
                for states in dp:
                    states[:]=[x for x in states if not any(dominates(y,x) for y in cheaper)]
                    for x in states:insert(cheaper,x)
    M=max((len(x) for states in dp for x in states),default=0)
    return tuple(max((x[i] for states in dp for x in states if len(x)>i),default=0)
                 for i in range(M))

@cache(None)
def excess_bins(b,j,p):
    T=1<<(2*b*j);t=worst_tails(b,j,p)
    assert all(x>=y for x,y in zip((T,)+t,t+(0,)))
    return tuple(x-y for x,y in zip((T,)+t,t+(0,)))

def weighted_excess(b,j,p,values):
    bins=excess_bins(b,j,p)
    assert len(bins)==len(values) and all(x<=y for x,y in zip(values,values[1:]))
    return sum(x*y for x,y in zip(bins,values))
