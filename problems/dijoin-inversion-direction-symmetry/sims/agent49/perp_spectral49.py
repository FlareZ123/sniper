#!/usr/bin/env python3
"""Exact external-perpendicular witness count with radical Schur deduction.

Proof: joint-spectral-descent-agent49.md, section 7.
All counts integer. Q is any certified upper bound for quotient graphs;
default full count minimizes A6 interval and simultaneous spectral caps.
"""
from functools import lru_cache as cache
from joint_kernel6 import G,I,SG,elementary_graph_bound

def possible_types(dim):
    if dim<0:return ()
    return ((True,) if not dim else (False,) if dim%2 else (True,False))

@cache(None)
def group_order(dim,alt):
    from math import prod
    def sp(m):
        return 2**(m*m)*prod(2**(2*i)-1 for i in range(1,m+1))
    assert alt in possible_types(dim)
    if alt:return sp(dim//2)
    if dim%2:return sp((dim-1)//2)
    return 2**(dim-1)*sp((dim-2)//2)

@cache(None)
def nondeg(dim,alt,b):
    if alt not in possible_types(dim) or not 0<=b<=dim:return 0
    ans=0
    for t1 in possible_types(b):
        for t2 in possible_types(dim-b):
            if (t1 and t2)!=alt:continue
            den=group_order(b,t1)*group_order(dim-b,t2)
            num=group_order(dim,alt)
            assert num%den==0
            ans+=num//den
    return ans

@cache(None)
def iso_types(dim,alt,p):
    if alt not in possible_types(dim) or not 0<=2*p<=dim:return ()
    if alt:return ((True,I(dim//2,p)),)
    if dim%2:return ((False,I((dim-1)//2,p)),)
    m=(dim-2)//2
    return tuple((typ,cnt) for typ,cnt in
                 ((True,I(m,p-1)),(False,2**p*I(m,p))) if cnt)

@cache(None)
def sym_rank_count(dim,alt,v,b):
    """v-subspaces with restriction rank b in a nonsingular symmetric space."""
    if not 0<=b<=v<=dim:return 0
    p=v-b
    return sum(cnt*nondeg(dim-2*p,tau,b)
               for tau,cnt in iso_types(dim,alt,p))

@cache(None)
def radical_cells(r,s,rho,alt,j):
    """(common-kernel intersection i, symmetric restriction rank b, count)."""
    if not (0<=s<=r-rho<=r and alt in possible_types(rho) and 0<=j<=r):return ()
    B=r-rho;out={}
    for i in range(min(s,j)+1):
        for e in range(max(i,j-rho),min(B,j)+1):
            if not 0<=e-i<=B-s:continue
            v=j-e
            fac=G(s,i)*G(B-s,e-i)*2**((e-i)*(s-i)+v*(B-e))
            if not fac:continue
            for b in range(v+1):
                cnt=fac*sym_rank_count(rho,alt,v,b)
                if cnt:out[i,b]=out.get((i,b),0)+cnt
    assert sum(out.values())==G(r,j),(r,s,rho,alt,j,out)
    return tuple((i,b,cnt) for (i,b),cnt in sorted(out.items()))

@cache(None)
def witness_cells(c,r,s,rho,alt,z):
    """(j,i,b,count) for isotropic z-spaces in W-perp."""
    if not (0<=r<=c and (c-r)%2==0 and z>=0):return ()
    m=(c-r)//2;out=[]
    for j in range(max(0,z-m),min(r,z)+1):
        lift=I(m,z-j)*2**((z-j)*(r-j))
        if lift:
            out.extend((j,i,b,cnt*lift) for i,b,cnt in radical_cells(r,s,rho,alt,j))
    return tuple(out)

@cache(None)
def elementary(n,d,r,g,lo,hi,K):
    if not (0<=r<=min(d,2*n-d) and (d-r)%2==0 and max(lo,0)<=min(hi,(d+r)//2,n)):return 0
    if 2*n-d+g-1<0:return 0
    return elementary_graph_bound(n,d,r,g)

@cache(None)
def combined(n,d,r,g,lo,hi,K):
    from joint_fast6 import interval_cap
    from spectral_full49 import signed_bound
    v=interval_cap(n,d,r,g,lo,hi)
    c=2*n-d+g-1
    if v and 0<=c<min(n,20) and n<=35:
        v=min(v,signed_bound(n,d,g,max(0,lo),min(hi,(d+r)//2,n),K))
    return min(SG(n),v)

def selected(kappa):
    return sorted(set((0,1,kappa//2,max(0,kappa-1),kappa)))

def bound_fixed(n,d,r,g,a,s,rho,alt,K,cap=combined,sizes=selected):
    """Upper bound for a single exact radical rank/type and common kernel profile."""
    if not (0<=r<=min(d,2*n-d) and (d-r)%2==0 and
            0<=s<=min(a,r-rho) and 0<=a-s<=(d-r)//2 and alt in possible_types(rho)):return 0
    c=2*n-d;kappa=max(0,(c-g+2)//2)
    if kappa>min(n,(c+r)//2):return 0
    best=min(SG(n),cap(n,d,r,g,a,a,K))
    for z in sizes(kappa):
        if not 0<z<=kappa:continue
        den=G(kappa,z);num=0
        for j,i,b,cnt in witness_cells(c,r,s,rho,alt,z):
            nn=n-z;dd=d-j;rr=r-j;gg=g+j-b
            lo=max(0,a-j+b);hi=min(a+j-b-2*i,(dd+rr)//2,nn)
            if lo>hi or not 0<=rr<=min(dd,2*nn-dd) or (dd-rr)%2:continue
            if 2*nn-dd+gg-1<0:continue
            val=min(SG(nn),cap(nn,dd,rr,gg,lo,hi,max(0,K+2*(z-i)-b)))
            num+=cnt*val
        best=min(best,num//den)
    return best

def bound_range(n,d,r,g,lo,hi,slo,shi,K,cap=combined,sizes=selected):
    """Conservative maximum over all unknown exact profiles."""
    if not (0<=r<=min(d,2*n-d) and (d-r)%2==0):return 0
    m=(d-r)//2
    return max((bound_fixed(n,d,r,g,a,s,rho,alt,K,cap,sizes)
                for a in range(max(0,lo),min(hi,m+r)+1)
                for s in range(max(0,slo,a-m),min(a,r,shi)+1)
                for rho in range(r-s+1)
                for alt in possible_types(rho)),default=0)

if __name__=='__main__':
    import time
    for n,d,r,g,a,s,rho,K in [(45,76,14,2,17,2,6,2),(45,78,8,2,15,2,4,1),
                                (44,76,12,1,16,2,6,2)]:
        start=time.monotonic();base=combined(n,d,r,g,a,a,K)
        new=bound_fixed(n,d,r,g,a,s,rho,True,K)
        print((n,d,r,g,a,s,rho,K),'base/new bits',base.bit_length(),new.bit_length(),
              'seconds',time.monotonic()-start,flush=True)
