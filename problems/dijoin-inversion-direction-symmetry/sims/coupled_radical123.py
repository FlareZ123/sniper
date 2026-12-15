#!/usr/bin/env python3
"""Joint radical-elimination state transitions, independent refinement of A142.
Run in the frozen A38+A61+A142 reproduction directory with update143.py.
"""
from functools import lru_cache as cache
from refined import G,L,I,high
from invariant61 import restriction as primary
from kernelradical142 import kernel_count

@cache(None)
def profiles(m,r,h,c,k):
    """Feasible superset of (rad P dimension, char-functional rank, Eproj intersection)."""
    beta=k-c; z=h-c
    out=[]
    for rho in range(beta%2,min(beta,2*m-beta)+1,2):
        for tau in range(min(1,rho)+1):
            for j in range(max(0,z-m+(beta+rho)//2),min(z,rho-tau)+1):
                out.append((rho,tau,j))
    return tuple(out)

@cache(None)
def cross_profile(c,k,rho,tau,j):
    """(new c, new k, multiplicity) for noncommon null radical vectors."""
    beta=k-c
    return tuple((cc,kk,(1<<c)*cnt) for cc,kk,cnt in (
        (c,k-2,(1<<beta)-(1<<rho)),
        (c,k-1,(1<<rho)-(1<<(rho-tau))),
        (c,k,(1<<(rho-tau))-(1<<j)),
        (c+1,k,(1<<j)-1),
    ) if cnt)

@cache(None)
def coupled_count(m,r,h,c,k,a,b,cap):
    if not (0<=c<=k<=r and 0<=a<=r and 0<=b<=m and c<=h<=m+c and k-c<=2*m and cap>=0):return 0
    if m==0 and (c!=k or h!=c):return 0
    pr=profiles(m,r,h,c,k)
    if not pr:return 0
    allcount=G(r,a)*I(m,b)*(1<<((r-a)*b))
    if cap>=a+b:return allcount
    lo=max(0,h-r);hi=min(m,h+r-2*c);ell=cap+2*(m-b)
    if b==0:v=1
    else:v=min(I(m,b),min(high(m,ell),primary(m,ell,lo,hi))*G(m,b)//L(m-b))
    allcount=min(allcount,G(r,a)*(1<<((r-a)*b))*v)
    if a<=cap:return allcount
    ans=0
    if c:
        ans+=((1<<c)-1)*coupled_count(m,r-1,h-1,c-1,k-1,a-1,b,cap)
    p=r-k
    if p>=2:
        cnt=(1<<(r-(p%2)))-(1<<k)
        ans+=cnt*coupled_count(m,r-2,h,c,k,a-1,b,cap)
    if k>c and m:
        options={}
        for rho,tau,j in pr:
            total=0
            for cc,kk,cnt in cross_profile(c,k,rho,tau,j):
                if (cc,kk) not in options:
                    options[cc,kk]=coupled_count(m-1,r,h,cc,kk,a-1,b,cap)+coupled_count(m-1,r,h,cc,kk,a,b-1,cap)
                total+=cnt*options[cc,kk]
            # The profile is shared across all choices v, not maximized per v.
            if total>options.get('max',0):options['max']=total
        ans+=options.get('max',0)
    return min(allcount,ans//((1<<(a-cap))-1))

@cache(None)
def coupled_uniform(m,r,h,a,b,cap):
    return max((coupled_count(m,r,h,c,k,a,b,cap) for c in range(max(0,h-m),min(h,r)+1)
                for k in range(c,min(r,c+2*m)+1)),default=0)

if __name__=='__main__':
    import time
    for m,r,h,c,k,a,b,cap in [(5,5,4,0,3,3,5,0),(8,6,6,1,5,4,8,0),(12,8,8,0,6,6,11,1),(20,10,14,1,8,8,19,2),(34,12,23,1,10,10,33,1)]:
        start=time.monotonic();old=kernel_count(m,r,h,c,k,a,b,cap);new=coupled_count(m,r,h,c,k,a,b,cap)
        assert new<=old
        print((m,r,h,c,k,a,b,cap),'old',old.bit_length(),'new',new.bit_length(),'ratio',float(new/old) if old else None,'time',time.monotonic()-start,flush=True)
