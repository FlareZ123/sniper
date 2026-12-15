#!/usr/bin/env python3
"""Exact multiplicities of symmetric restriction representations Q^t C Q."""
from functools import lru_cache as cache
from math import prod
from spectral132 import gaussian,sp_order,orth_order

def types(n):
    if n==0:return (0,)
    if n%2:return (1,)
    return (0,1)

@cache(None)
def order(n,t):
    if t not in types(n):return 0
    return orth_order(n) if t else sp_order(n)

@cache(None)
def gl(n):return prod((1<<n)-(1<<i) for i in range(n))

@cache(None)
def iso(m,p):
    if not 0<=p<=m:return 0
    num=prod((1<<(2*m-i))-(1<<i) for i in range(p))
    den=gl(p)
    assert num%den==0
    return num//den

@cache(None)
def radical_quotients(j,t,p):
    if t not in types(j) or not 0<=2*p<=j:return ()
    if not t:return ((0,iso(j//2,p)),)
    if j%2:return ((1,iso((j-1)//2,p)),)
    return ((0,iso((j-2)//2,p-1)),(1,(1<<p)*iso((j-2)//2,p)))

@cache(None)
def nonsingular_subspace(j,t,r,s):
    if not 0<=r<=j or t not in types(j) or s not in types(r):return 0
    ans=0
    for u in types(j-r):
        if (s or u)!=t:continue
        den=order(r,s)*order(j-r,u);num=order(j,t)
        assert num%den==0
        ans+=num//den
    return ans

@cache(None)
def subspace_count(j,t,l,r,s):
    p=l-r
    if not 0<=r<=l<=j:return 0
    return sum(c*nonsingular_subspace(j-2*p,u,r,s)
               for u,c in radical_quotients(j,t,p) if c)

@cache(None)
def representations(n,r,s,j,t):
    """Exact # maps F2^n -> F2^j with pullback C of fixed rank r/type s."""
    if r>n or r>j or s not in types(r) or t not in types(j):return 0
    ans=0
    for l in range(r,min(n,j)+1):
        p=l-r
        ans+=gaussian(2,n-r,p)*subspace_count(j,t,l,r,s)*gl(p)*order(r,s)*(1<<(p*r))
    return ans

@cache(None)
def coverage(n,cap,j,t):
    return tuple((r,s,representations(n,r,s,j,t)) for r in range(cap+1) for s in types(r))

def pullback_upper_from_combined(j,B):
    """Recover common U from a min of common-numerator floor sums."""
    if j==0:return B
    if j%2:x=B
    else:
        m=(1<<j)-1
        q,r=divmod(B,m+1)
        x=q*m+min(r,m-1)
        assert x+x//m<=B<(x+1)+(x+1)//m
    return (x+1)*order(j,1)-1

def knapsack_upper(caps,coeff,U):
    """Floor of fractional max of sum x_i, 0<=x_i<=caps_i, sum c_i*x_i<=U."""
    ans=0
    for i in sorted(range(len(coeff)),key=coeff.__getitem__):
        c=coeff[i];x=caps[i]
        if c*x<=U:
            U-=c*x;ans+=x
        else:
            assert c>0
            return ans+U//c
    return ans

def cover_upper(n,cap,combined,extra=2):
    """Use rank correction incidences including all represented lower ranks."""
    cols=[(r,t) for r in range(cap+1) for t in types(r)]
    U={j:pullback_upper_from_combined(j,combined(j)) for j in range(cap+1)}
    caps=[U[r]//order(r,t) for r,t in cols]
    best=min(sum(combined(j) for j in range(cap+1)),sum(caps))
    for j in range(cap+1,min(n,cap+extra)+1):
        U[j]=pullback_upper_from_combined(j,combined(j))
    for j,w in U.items():
        for t in types(j):
            c=[representations(n,r,s,j,t) for r,s in cols]
            best=min(best,knapsack_upper(caps,c,w))
            caps=[min(x,w//v) if v else x for x,v in zip(caps,c)]
        best=min(best,sum(caps))
    for j,w in U.items():
        for t in types(j):
            c=[representations(n,r,s,j,t) for r,s in cols]
            best=min(best,knapsack_upper(caps,c,w))
    return best
