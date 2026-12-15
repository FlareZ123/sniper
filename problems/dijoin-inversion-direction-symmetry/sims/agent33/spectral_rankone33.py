#!/usr/bin/env python3
"""Exact joint binary/quadratic rank-one correction law.

Parameters x,y are the second Weyr columns of the zero/one and
quadratic primary respectively. sigma is the sign of the Gauss sum
of the original nonsingular binary quadratic form h(v,v).
"""
from collections import Counter
from functools import lru_cache as cache
from spectral132 import orth_order,sp_order,lag
from spectral_inventory33 import invbound
from spectral_budget33 import correction as budget_correction
from spectral_incidence33 import pullback_upper_from_combined

@cache(None)
def transition(n,a,k,x,y,sigma):
    """Integer distribution of (a',k') over all 2^(2n) functionals."""
    b=n-a-k
    assert b>=0 and 0<=x<=a and 0<=y<=k and x+y<=b and sigma in (-1,1)
    T=1<<(2*b)
    c=(1<<a)-1;d=(1<<(2*k))-1
    S0full=sigma*(1<<(n-a))
    S0=sigma*(-1 if (k+y)%2 else 1)*(1<<(b+y))
    S1full=sigma*(-1 if k%2 else 1)*(1<<(n-k))
    S1=sigma*(-1 if k%2 else 1)*(1<<(b+x))
    S01=sigma*(-1 if k%2 else 1)*(1<<b)
    out=Counter()
    def add(a1,k1,num,den=1):
        if num<0 or num%den or (num and (min(a1,k1)<0 or a1+k1>n)):
            return False
        if num:out[a1,k1]+=num//den
        return True
    for u in (0,1):
        for v in (0,1):
            for w in (0,1):
                N=T*c**(u+v)*d**w
                if u==v==w==0:
                    for q in (0,1):
                        for r in (0,1):
                            z=T+(-1 if q else 1)*S0+(-1 if r else 1)*S1+(-1 if (q+r)%2 else 1)*S01
                            if not add(a+q,k+r,z,4):return None
                elif u==v==0:
                    S=S0full-S0
                    if not(add(a,k-1,N+S,2) and add(a+1,k-1,N-S,2)):return None
                elif not w:
                    a1=a-int(u==v==1)
                    S=(S1full-S1)*(-1 if u==v==1 else 1)
                    if not(add(a1,k,N+S,2) and add(a1,k+1,N-S,2)):return None
                else:
                    if not add(a-int(u==v==1),k-1,N):return None
    if sum(out.values())!=1<<(2*n):return None
    if not out[a,k]:return None
    return tuple(sorted(out.items()))

@cache(None)
def laws(n,a,k):
    """All necessary-admissible laws, not an asserted realizability list."""
    if min(a,k)<0 or a+k>n:return ()
    b=n-a-k
    result=set()
    for x in range(min(a,b)+1):
        for y in range(min(k,b-x)+1):
            for s in (-1,1):
                d=transition(n,a,k,x,y,s)
                if d is not None:result.add(d)
    return tuple(result)

@cache(None)
def transfer(n,a,k,j,p):
    """Upper count of invariant Lagrangians summed over j independent rows."""
    if min(a,k)<0 or a+k>n:return 0
    if not j:return invbound(n,a,k,p,0,0)
    return max((sum(m*transfer(n,a1,k1,j-1,p+1) for (a1,k1),m in d)
                for d in laws(n,a,k)),default=0)

@cache(None)
def correction(n,a,k,j,p):
    if not j:return invbound(n,a,k,p,0,0)
    if a+k>n:return 0
    old=budget_correction(n,a,k,j,p)
    U=pullback_upper_from_combined(j,old)
    nonalt=min(U//orth_order(j),transfer(n,a,k,j,p)//((1<<(n*j))*orth_order(j)))
    return nonalt+(U//sp_order(j) if j%2==0 else 0)

@cache(None)
def restrict(n,a,k,cap,p):
    if a+k>n:return 0
    if cap==0:return invbound(n,a,k,p,0,0)
    if cap>=n:return lag(n)
    return min(lag(n),restrict(n,a,k,cap-1,p)+correction(n,a,k,cap,p))

@cache(None)
def signed_bound(n,d,g,lo,hi,kcap=2):
    c=2*n-d;cap=c+g-1
    if c<0 or cap<0 or lo>hi:return 0
    p=max(1,kcap)
    return max((restrict(n,a,k,cap,p)
                for a in range(max(0,lo-c),min(n,max(1,hi))+1)
                for k in range(min(kcap,n-a)+1)),default=0)
