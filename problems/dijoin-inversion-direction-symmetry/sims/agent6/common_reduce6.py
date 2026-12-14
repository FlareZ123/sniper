#!/usr/bin/env python3
"""Reduce by the entire common kernel, with exact Lagrangian fibers."""
from functools import lru_cache as cache
from tight import G,L,iso,avoid,I,high,admissible
from update143 import restriction
from section143 import avg_restriction
from joint_fast6 import projected_pairs,multiplicity

@cache(None)
def all_lag_cap(n,d,r,g,lo,hi):
    if n<0 or not 0<=r<=min(d,2*n-d) or (d-r)%2:return 0
    lo=max(0,lo);hi=min(hi,(d+r)//2,n)
    if lo>hi:return 0
    c=2*n-d+g-1
    if c<0:return 0
    a=restriction(n,c,lo,hi)
    if not a:return 0
    m=(d-r)//2;total=0
    for t in range(max(0,(d-g+2)//2),min(n,m+r)+1):
        cc=2*t-d+g-1
        term=0;maxext=0
        for ar in range(max(0,t-m),min(t,r)+1):
            b=t-ar
            ext=avoid(n-t,d-2*t+ar,r-ar)
            if not ext:continue
            cap=cc+2*(m-b)
            v=min(I(m,b),min(high(m,cap),avg_restriction(m,cap,r-ar,lo-ar,hi+ar))*G(m,b)//L(m-b))
            term+=G(r,ar)*(1<<(b*(r-ar)))*v*ext
            maxext=max(maxext,ext)
        total+=min(term,admissible(d,r,t,cc)*maxext)
    return min(a,total)

@cache(None)
def all_lag_joint_fixed(n,d,r,g,z,rho,kappa,mode=0):
    # Common radical zero. All Lagrangians, not merely graphs.
    H=max(0,z-g+1)
    if H>2*z:return 0
    best=all_lag_cap(n,d,r,g,z,z)
    if not best or not H:return best
    ws=range(H+1) if mode else sorted(set((H//2,H)))
    for w in ws:
        if w>n:continue
        den=multiplicity(z,H,w)
        if not den:continue
        num=0
        for eta,ab,lim,count in projected_pairs(z,rho,kappa,w):
            hi=z-eta-ab;lo=max(z-w,hi-lim)
            num+=count*all_lag_cap(n-w,d-2*w+eta,r-eta,g+eta,lo,hi)
        best=min(best,num//den)
    return best

@cache(None)
def all_lag_joint(n,d,r,g,z,mode=0):
    if not 0<=r<=min(d,2*n-d) or (d-r)%2:return 0
    m=(d-r)//2
    if not 0<=z<=m:return 0
    return max((all_lag_joint_fixed(n,d,r,g,z,rho,kappa,mode)
                for rho in range(z+1)
                for kappa in range(max(0,2*z-rho-m),min(z-rho,r)+1)),default=0)

@cache(None)
def common_reduce(n,d,r,g,a,s,joint=False):
    if not 0<=r<=min(d,2*n-d) or (d-r)%2:return 0
    m=(d-r)//2;z=a-s
    if not 0<=s<=min(a,r) or not 0<=z<=m:return 0
    if s==0 and not joint:return all_lag_cap(n,d,r,g,a,a)
    total=0
    for j in range(s+1):
        nn=n-s;dd=d-s;rr=r-s;gg=g+2*j-s
        if 2*nn-dd+gg-1<0:continue
        v=all_lag_joint(nn,dd,rr,gg,z) if joint else all_lag_cap(nn,dd,rr,gg,z,z)
        t=s-j
        total+=G(s,j)*(1<<(t*(n-s)+t*(t+1)//2))*v
    return total

if __name__=='__main__':
    from joint_fast6 import joint_interval,one_sided
    import time
    for p in [(46,77,7,2,13,6),(46,77,7,2,15,7),(46,77,7,2,11,5),(46,79,7,2,15,7),(46,76,16,2,18,3),(45,74,16,2,19,3)]:
        t=time.monotonic();j=joint_interval(*p);v=common_reduce(*p);vv=common_reduce(*p,True)
        print(p,'joint',j.bit_length(),'common',v.bit_length(),'common+joint',vv.bit_length(),'sec',time.monotonic()-t,flush=True)
