#!/usr/bin/env python3
"""Adaptive split-cover incidence for simultaneous kernel witnesses.
Each interval of boundary intersection splits is covered using its own
witness sizes. Integer dynamic programming minimizes the union bound.
"""
from joint_kernel6 import G,SG,cache,pair_core
from joint_fast6 import interval_cap,joint_interval_fixed,joint_interval

@cache(None)
def split_cells(z,rho,kappa,x,y):
    from collections import defaultdict
    C=defaultdict(int)
    for eta,alpha,beta,chi,count in pair_core(z,rho,kappa,0,x,y):
        assert chi==0
        lim=min(x-alpha-eta,y-beta-eta,z-rho-kappa)
        C[eta,alpha+beta,lim]+=count
    return tuple((*key,c) for key,c in C.items())

@cache(None)
def num_witness(n,d,r,g,a,s,rho,kappa,j0,x,y):
    w=x+y;ell=j0+w;nn=n-ell
    if nn<0:return 0
    v=0
    for eta,ab,lim,count in split_cells(a-s,rho,kappa,x,y):
        j=j0+eta;hi=a-j-ab;lo=max(a-ell,hi-lim)
        v+=count*interval_cap(nn,d-2*ell+j,r-j,g+j,lo,hi)
    return v*G(s,j0)*(1<<(w*(s-j0)))

@cache(None)
def split_fixed(n,d,r,g,a,s,rho,kappa,mode=0):
    z=a-s;total=0
    for j0 in range(s+1):
        H=max(0,a-g+1-2*j0)
        if H>2*z:continue
        low=max(0,H-z);high=min(z,H)
        # Every K has a boundary split dominated by its actual (u',v').
        # For an interval [l,h], one of those splits is sufficient.
        dp={low-1:0}
        for h in range(low,high+1):
            best=G(s,j0)*SG(n-j0)
            for l in range(low,h+1):
                bmax=H-h
                xs=range(l+1) if mode else sorted(set((0,l//2,l)))
                ys=range(bmax+1) if mode else sorted(set((0,bmax//2,bmax)))
                cost=G(s,j0)*SG(n-j0)
                for x in xs:
                    for y in ys:
                        if j0+x+y>n:continue
                        den=min(G(l,x)*G(H-l,y),G(h,x)*G(H-h,y))
                        assert den>0
                        val=num_witness(n,d,r,g,a,s,rho,kappa,j0,x,y)//den
                        cost=min(cost,val)
                best=min(best,dp[l-1]+cost)
            dp[h]=best
        total+=dp[high]
    return min(total,SG(n),joint_interval_fixed(n,d,r,g,a,s,rho,kappa))

@cache(None)
def split_range(n,d,r,g,a,s,mode=0):
    if not 0<=r<=min(d,2*n-d) or (d-r)%2:return 0
    m=(d-r)//2;z=a-s
    if not 0<=s<=min(a,r) or not 0<=z<=m:return 0
    return max((split_fixed(n,d,r,g,a,s,rho,kappa,mode)
                for rho in range(z+1)
                for kappa in range(max(0,2*z-rho-m),min(z-rho,r-s)+1)),default=0)

if __name__=='__main__':
    import time
    for p in [(46,77,7,2,13,6),(44,49,39,2,39,34),(44,51,37,2,39,33),(45,49,41,2,39,35),(45,51,39,2,39,33),(46,76,16,2,18,3),(44,70,18,2,20,5)]:
        t=time.monotonic();j=joint_interval(*p);v=split_range(*p)
        print(p,'joint',j.bit_length(),'split',v.bit_length(),'ratio',v/j if j else 0,'sec',time.monotonic()-t,flush=True)
