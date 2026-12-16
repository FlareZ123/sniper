#!/usr/bin/env python3
"""Exact Delta for Leamer monoids with all nontrivial atoms on vertical rays.
Independent of target heights. Finite x cutoff proved by longest-start residue paths.
"""
from heapq import heappush,heappop
from math import inf,gcd
from functools import reduce


def profile(gens,s):
    """Return (conductor, positive-start generators, nontrivial rays), or None
    if there is a finite-column nontrivial atom. s must be a positive gap."""
    gens=tuple(sorted(set(gens)));a=gens[0]
    assert reduce(gcd,gens)==1 and s>0
    w=[inf]*a;w[0]=0;heap=[(0,0)]
    while heap:
        x,r=heappop(heap)
        if w[r]!=x:continue
        for g in gens:
            y=x+g;t=y%a
            if y<w[t]:w[t]=y;heappush(heap,(y,t))
    assert s<w[s%a], 'step is not a gap'
    c=max(w)-a+1
    # For p>=c infinite. Below c, compute height backwards along step.
    hs=[0]*c
    for p in range(c-1,0,-1):
        if p<w[p%a] or p+s<w[(p+s)%a]:continue
        if p+s>=c:hs[p]=inf
        else:hs[p]=1+hs[p+s]
    H=lambda p:0 if p<=0 else inf if p>=c else hs[p]
    m=next(p for p in range(1,c+1) if H(p)>0)
    E=[];V={}
    for p in range(m,c+m):
        h=H(p)
        if h==0:continue
        D=1
        for u in range(m,p//2+1):
            v=p-u;hu,hv=H(u),H(v)
            if hu and hv:
                D=max(D,hu+hv)
                if D==inf:break
        if D==1:E.append(p)
        if h>D:
            if h!=inf:return None
            V[p]=D+1
    assert E and V and E[0]==m
    return c,E,V


def delta_exact(E,V,details=False):
    """E: generators of a cofinite positive start monoid; V: start->ray base.
    Every height-one atom has a positive start; all other atoms are these rays.
    Returns full Delta, optional exact gap-interval data for finite representatives.
    """
    E=sorted(set(E));m=E[0]
    assert reduce(gcd,E)==1 and all(b>=2 for b in V.values())
    # Lexicographic (excess, number of exceptional starts) shortest paths.
    best=[(inf,inf)]*m;best[0]=(0,0);heap=[(0,0,0)]
    while heap:
        e,t,r=heappop(heap)
        if best[r]!=(e,t):continue
        for p in E[1:]:
            d=p-m;rr=(r+d)%m;z=e+d,t+1
            if z<best[rr]:best[rr]=z;heappush(heap,(*z,rr))
    N=max(e+m*t for e,t in best)
    X=max(N+max(V),max(e for e,t in best)+m*(min(V.values())+1))
    # All starts x>=X have identical gap intervals in each residue mod m.
    bound=X+m-1
    ell=[-1]*(bound+1);ell[0]=0
    gaps={1};witnesses={};rows=[]
    for x in range(1,bound+1):
        ell[x]=max((ell[x-p]+1 for p in E if p<=x and ell[x-p]>=0),default=-1)
        if ell[x]<3:continue
        valid=[(p,b,ell[x-p]) for p,b in V.items() if p<x and ell[x-p]>=1]
        if not valid:continue
        bmin=min(b for p,b,z in valid)
        if ell[x]<bmin+1:continue
        lo=bmin-1
        hi=min(max(ell[x]-1-z,b-1) for p,b,z in valid)
        assert lo<=hi
        for d in range(lo,hi+1):
            if d not in gaps:
                # Monotone 0/1 hinge walk hits every value; locate first n.
                left,right=bmin+1,ell[x]
                while left<right:
                    mid=(left+right)//2
                    v=min(max(mid-1-z,b-1) for p,b,z in valid)
                    if v>=d:right=mid
                    else:left=mid+1
                assert min(max(left-1-z,b-1) for p,b,z in valid)==d
                witnesses[d]=(x,left,left-d,left)
                gaps.add(d)
        if details and hi>1:rows.append((x,ell[x],lo,hi))
    return gaps,witnesses,(N,X,bound),rows

if __name__=='__main__':
    cases=[((49,51,52,53,54,56,57,61,97),48,{1,3}),
           ((19,26,28,30,36),17,{1,2,3}),
           ((33,35,40,54,56,61),21,{1,2,4}),
           ((3,5),1,{1,2})]
    for gs,s,expected in cases:
        p=profile(gs,s)
        if p is None:print('finite higher atoms',gs,s);continue
        c,E,V=p
        gaps,witnesses,bounds,rows=delta_exact(E,V,True)
        print(gs,s,'c',c,'E',E,'V',V,'Delta',gaps,'witnesses',witnesses,'bounds',bounds,'nonunit start intervals',rows[:8],flush=True)
        # Third and fourth are exploratory; exact expected values checked if specified.
        assert gaps==expected,(gs,s,gaps,expected)
