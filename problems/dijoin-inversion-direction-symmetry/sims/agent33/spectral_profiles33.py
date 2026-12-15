#!/usr/bin/env python3
"""Joint worst-profile distributions of max and sum of chain excesses."""
from functools import lru_cache as cache
from spectral_tail33 import prime_types
from spectral_excess33 import group_mass

def value(row,h):
    return row[h-1] if h<=len(row) else 0

def dominates(a,b):
    if a==b:return True
    ar,as_=a;br,bs=b
    H=max(map(len,(ar,as_,br,bs)))+1
    minimum=None
    # Every upper set excluding (0,0) is determined by h1>=h2>=1.
    for h in range(1,H+1):
        d2=value(as_,h)-value(bs,h)
        minimum=d2 if minimum is None else min(minimum,d2)
        if value(ar,h)-value(br,h)+minimum<0:return False
    return True

def insert(states,x):
    if any(dominates(y,x) for y in states):return
    states[:]=[y for y in states if not dominates(x,y)]
    states.append(x)

def row_masses(t):
    return tuple(x-y for x,y in zip(t,t[1:]+(0,)))

def row_tails(m):
    out=[];v=0
    for w in reversed(m):v+=w;out.append(v)
    while out and out[0]==0:out.pop(0)
    return tuple(reversed(out))

def profile_masses(profile,T):
    a,b=profile
    z=T-value(a,1)-value(b,1)
    yield 0,0,z
    for M,t in enumerate(profile,1):
        for E,v in enumerate(row_masses(t),1):
            if v:yield M,E,v

def multiply(profile,local,T):
    H=max(map(len,profile))+len(local)-1
    out=[[0]*H for _ in range(2)]
    den=sum(local)
    for M,E,v in profile_masses(profile,T):
        for x,w in enumerate(local):
            if max(M,x):out[max(M,x)-1][E+x-1]+=v*w
    assert all(v%den==0 for row in out for v in row)
    return tuple(row_tails([v//den for v in row]) for row in out)

@cache(None)
def profile_table(b,j,p):
    """Pareto profiles for every capacity 0..b, normalized per capacity."""
    assert b>=0 and j>=0 and p in (0,1,2)
    T=1<<(2*b*j)
    if not b or not p:return tuple((((),()),) for _ in range(b+1))
    dp=[[] for _ in range(b+1)];dp[0]=[((),())]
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
    result=[];table=[]
    for c,states in enumerate(dp):
        for x in states:insert(result,x)
        den=1<<(2*(b-c)*j)
        assert all(v%den==0 for x in result for row in x for v in row)
        table.append(tuple(tuple(tuple(v//den for v in row) for row in x) for x in result))
    return tuple(table)

def worst_profiles(b,j,p):
    return profile_table(b,j,p)[b]

def weighted_profiles(b,j,p,values):
    """Exact worst expectation numerator over the relaxed old profiles."""
    T=1<<(2*b*j)
    return max(sum(v*values[M,E] for M,E,v in profile_masses(profile,T))
               for profile in worst_profiles(b,j,p))
