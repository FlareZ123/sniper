#!/usr/bin/env python3
"""Fast interval-nullity joint witness cap; uses frozen A143 helpers.
The chi dimension is not needed to count pairs when bounding it by an interval.
The pair_core(..., sigma=0) histogram has exactly the same (eta,alpha,beta)
marginal for every possible secondary pairing. A rigorous cap for all chi is
used in each cell. Nothing is sampled or dropped.
"""
from joint_kernel6 import G, SG, cache, pair_core, multiplicity, elementary_graph_bound
from tight import base_graph
from update143 import restriction

@cache(None)
def interval_cap(n,d,r,g,lo,hi):
    if n < 0 or not 0<=r<=min(d,2*n-d) or (d-r)%2:return 0
    lo=max(lo,0);hi=min(hi,(d+r)//2,n)
    if lo>hi:return 0
    c=2*n-d+g-1
    if c<0:return 0
    if (d-g+2)//2<=0: v=SG(n)
    else: v=min(SG(n),base_graph(n,d,r,g))
    if c<n and v: v=min(v,restriction(n,c,lo,hi))
    return v

@cache(None)
def projected_pairs(z,rho,kappa,w):
    # Sum over x+y=w. For each eta,alpha,beta retain one finer lower bound
    # on the nullity via chi<=min(x-alpha-eta,y-beta-eta,z-rho-kappa).
    from collections import defaultdict
    C=defaultdict(int)
    for x in range(max(0,w-z),min(w,z)+1):
        y=w-x
        for eta,alpha,beta,chi,count in pair_core(z,rho,kappa,0,x,y):
            assert chi==0
            lim=min(x-alpha-eta,y-beta-eta,z-rho-kappa)
            C[eta,alpha+beta,lim]+=count
    return tuple((*key,c) for key,c in C.items())

@cache(None)
def joint_interval_fixed(n,d,r,g,a,s,rho,kappa,mode=0):
    z=a-s
    total=0
    for j0 in range(s+1):
        H=max(0,a-g+1-2*j0)
        if H>2*z:continue
        best=G(s,j0)*SG(n-j0)
        # Mode 0: a few large witnesses. Mode 1: every w.
        ws=range(H+1) if mode else sorted(set((0,H//2,H)))
        for w in ws:
            ell=j0+w
            if ell>n:continue
            den=multiplicity(z,H,w)
            if not den:continue
            nn=n-ell
            num=0
            for eta,ab,lim,count in projected_pairs(z,rho,kappa,w):
                j=j0+eta; hi=a-j-ab;lo=max(a-ell,hi-lim)
                num+=count*interval_cap(nn,d-2*ell+j,r-j,g+j,lo,hi)
            num*=G(s,j0)*(1<<(w*(s-j0)))
            best=min(best,num//den)
        total+=best
    return min(SG(n),total)

@cache(None)
def joint_interval(n,d,r,g,a,s,mode=0):
    if not 0<=r<=min(d,2*n-d) or (d-r)%2:return 0
    m=(d-r)//2;z=a-s
    if not 0<=s<=min(a,r) or not 0<=z<=m:return 0
    return max((joint_interval_fixed(n,d,r,g,a,s,rho,kappa,mode)
                for rho in range(z+1)
                for kappa in range(max(0,2*z-rho-m),min(z-rho,r-s)+1)),default=0)

@cache(None)
def joint_meta_range(n,d,r,g,lo,hi,slo,shi,mode=0):
    m=(d-r)//2
    return max((joint_interval(n,d,r,g,a,s,mode)
                for a in range(max(0,lo),min(hi,m+r)+1)
                for s in range(max(0,slo,a-m),min(shi,a,r)+1)),default=0)

if __name__=='__main__':
    import time
    from joint_kernel6 import one_sided_coarse
    for n,d,r,g,a,s in [(47,76,18,2,18,3),(46,76,16,2,18,3),(46,72,20,2,20,5),(46,80,12,2,16,2)]:
        t=time.monotonic()
        base=interval_cap(n,d,r,g,a,a)
        one=one_sided_coarse(n,d,r,g,a,s,lambda n,d,r,g,a:interval_cap(n,d,r,g,a,a))
        joint=joint_interval(n,d,r,g,a,s)
        print(n,d,r,g,a,s,'base',base.bit_length(),'one',one.bit_length(),'joint',joint.bit_length(),'sec',time.monotonic()-t,flush=True)

@cache(None)
def joint_coarse(n,d,r,g,a,s,mode=0):
    """Coarser joint incidence: drop primary/secondary pairing metadata.
    Count all projected pairs, maximize only over possible radical overlap.
    Every actual witness pair lies in one of these cells; no independence.
    """
    m=(d-r)//2;z=a-s
    if not (0<=r<=min(d,2*n-d) and (d-r)%2==0 and 0<=s<=min(a,r) and 0<=z<=m):return 0
    total=0
    for j0 in range(s+1):
        H=max(0,a-g+1-2*j0)
        if H>2*z:continue
        best=G(s,j0)*SG(n-j0)
        ws=range(H+1) if mode else sorted(set((0,H//2,H)))
        for w in ws:
            ell=j0+w;nn=n-ell
            if nn<0:continue
            den=multiplicity(z,H,w)
            if not den:continue
            num=0
            for x in range(max(0,w-z),min(w,z)+1):
                y=w-x
                val=max((interval_cap(nn,d-2*ell+j0+eta,r-j0-eta,g+j0+eta,a-ell,a-j0-eta)
                         for eta in range(max(0,w-m),min(x,y,r-s)+1)),default=0)
                num+=G(z,x)*G(z,y)*val
            num*=G(s,j0)*(1<<(w*(s-j0)))
            best=min(best,num//den)
        total+=best
    return min(SG(n),total)

@cache(None)
def one_sided(n,d,r,g,a,s):
    """A49 quotient-nullity interval incidence for same callback."""
    if not (0<=s<=min(a,r) and 0<=a-s<=(d-r)//2):return 0
    h=max(0,(a-g+2)//2)
    best=SG(n)
    for q in range(1,h+1):
        num=0
        for j in range(max(0,q-a+s),min(q,s)+1):
            c=G(s,j)*G(a-s,q-j)*(1<<((q-j)*(s-j)))
            if c:num+=c*interval_cap(n-q,d-2*q+j,r-j,g+j,a-q,a-j)
        best=min(best,2*num//G(h,q))
    return best
