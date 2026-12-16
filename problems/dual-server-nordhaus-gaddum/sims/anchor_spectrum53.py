#!/usr/bin/env python3
"""Exact rational common-neighborhood/anchor-restoration sufficient tests.

A residual graph K on m vertices has a fixed T such that every t-subset
has a common neighbor in T. We seek a valid coloring cost <=A selecting T.
Returned paths are only unexcluded numerical possibilities, not graphs.
"""
from fractions import Fraction as F
from math import comb
from functools import lru_cache
from isolated_spectrum53 import cones, miss, joint, C, pair_common_white, global_test, ordinary_half

def restricted_pair_white(m,d):
    x=m-d;values=[];p=d//2;q=d-p
    for i in range(x+1):
        y=x-i
        if y==1:continue
        if y==0:values.append(i);continue
        for nu in range(1,y//2+1):
            hi=max(0,y-3*nu) if nu<=d-2 else 0
            gain=(2*p*q*hi+d*(d-1)-1)//(d*(d-1))
            values.append(max((y+1)//2,i+nu+gain))
    return min(values)

def ceil(x):return -((-x.numerator)//x.denominator) if isinstance(x,F) else x

@lru_cache(None)
def bichrom(L,r,d):
    if d<2:return F(0)
    return 1-joint(L,d,r,L-r)

@lru_cache(None)
def both_bichrom(L,r,d):
    # Worst joint success probability for two traces of size d in L.
    # A trace of greater size only helps. A trace fails iff all red or all blue.
    if d<2:return F(0)
    vals=[]
    for i in range(max(0,2*d-L),d+1):
        u=2*d-i
        # Both red, both blue, or opposite monochromatic only if disjoint.
        inter=C(L-u,r-u)+C(L-u,r)
        if i==0:inter+=2*C(L-u,r-d)
        vals.append(1-2*joint(L,d,r,L-r)+F(inter,C(L,r)))
    return min(vals)

@lru_cache(None)
def matching_test(m,A,d,k,L,M):
    if L<2 or M<1 or L+k>m or M>=L:return True
    x=m-k-L
    for r in range(1,L//2+1):
        p=bichrom(L,r,M);p2=both_bichrom(L,r,M)
        pi=bichrom(L,r,max(M,d-k)) if d-k<=L else F(1)
        # If d-k>L, isolates are impossible. Omit such i.
        vals=[]
        for i in range(x+1):
            if i and d-k>L:continue
            y=x-i
            if y==1:continue
            if y==0:vals.append(k+ceil(i*pi));continue
            for nu in range(1,y//2+1):
                hi=max(0,y-3*nu)
                hh=min(L,max(M,d-k-nu))
                if d-k-nu>L and hi:continue # impossible high vertex
                gain=(y-2*nu-hi)*p+hi*bichrom(L,r,hh)
                vals.append(k+ceil(i*pi+nu*(1+p2)+gain))
        if not vals or min(vals)>=m-A:return True
    return False

@lru_cache(None)
def capacities(t,d,k,L,M,r,s,B):
    # If no common neighbor is guaranteed, select one deficient vertex.
    def low(h):
        if h==1:return d
        v=max(0,t-h+1)
        if h<=k:v=max(v,L+k-h)
        if h<=k+1:v=max(v,M+k+1-h)
        return v
    def cap(o):return max([1]+[h for h in range(1,t+1) if low(h)>o])
    def pareto(vals):
        out=[];ym=-1
        for x,y in sorted(set(vals),reverse=True):
            if y>ym:out.append((x,y));ym=y
        return tuple(out)
    @lru_cache(None)
    def step(p,q):
        if p+q==B:return ((0,0),)
        return pareto([(x+cap(s+q),y) for x,y in step(p+1,q)]+[(x,y+cap(r+p)) for x,y in step(p,q+1)])
    return step(0,0)

@lru_cache(None)
def dual_weights(caps,N,S):
    # All actual deficit pairs have 0<=X,Y<=N and X+Y<=S.
    # Repair possible if dominated coordinatewise by any capacity pair.
    # Minimal failing pairs define constraints alpha*x+beta*y>=1.
    fail=[];last=N+1
    for x in range(N+1):
        y=max([-1]+[b for a,b in caps if a>=x])+1
        if y<=N and x+y<=S and y<last:fail.append((x,y));last=y
    if not fail:return ()
    if (0,0) in fail:raise ValueError((caps,N,S))
    ans=[]
    if all(x>0 for x,y in fail):ans.append((max(F(1,x) for x,y in fail),F(0)))
    if all(y>0 for x,y in fail):ans.append((F(0),max(F(1,y) for x,y in fail)))
    for i,(x,y) in enumerate(fail):
        for u,v in fail[i+1:]:
            det=x*v-y*u
            if det==0:continue
            a,b=F(v-y,det),F(x-u,det)
            if a>=0 and b>=0 and all(a*xx+b*yy>=1 for xx,yy in fail):ans.append((a,b))
    assert ans
    return tuple(ans)

@lru_cache(None)
def local_test(m,t,A,d,k,L,M,s0=None):
    if L<2 or M<1 or L+k>m or M>=L:return True
    if matching_test(m,A,d,k,L,M):return True
    def expmiss(q,z):
        return (m-L-k)*miss(L,M,q)+((L-z)*miss(L-1,M,q) if L>z else 0)
    def expunion(r,s):
        z=r+s
        return (m-L-k)*joint(L,M,r,s)+((L-z)*joint(L-1,M,r,s) if L>z else 0)
    for z in range(2,min(L,A)+1):
        for r in range(1,z//2+1):
            s=z-r
            if z+expunion(r,s)<A+1:return True
            B=A-z
            if B<=0:continue
            X,Y=expmiss(r,z),expmiss(s,z)
            caps=capacities(t,d,k,L,M,r,s,B)
            N=m-z-k;S=N if z>L-M else 2*N
            # Intersection of attainable caps with a finite two-moment LP.
            weights=dual_weights(caps,N,S)
            if not weights:return True
            if any(a*X+b*Y<1 for a,b in weights):return True
    # U totally dominates. Monochromatic U then blue repair in K-U.
    x=m-L
    if L<A and x:
        dr=max(0,d-L)
        if dr>=1 and L+x//2<=A:return True
        for s in range(1,min(x,A-L)+1):
            if s==x:return True
            cap=max([1]+[h for h in range(1,t+1) if max(d if h==1 else 0,t-h+1,L+k-h if h<=k else 0,M+k+1-h if h<=k+1 else 0)>L])
            if (x-s)*miss(x-1,dr,s)<(A-L-s)*cap+1:return True
        # If U subset T, sample blue only from T-U, using min T-degree d.
        if s0 is not None and s0>L:
            y=s0-L
            for s in range(1,min(y,A-L)+1):
                # For a vertex in T-U, conditioning on being white leaves y-1 choices.
                if dr>y or (y>s and dr>y-1):continue
                E=(m-s0)*miss(y,dr,s)+((y-s)*miss(y-1,dr,s) if y>s else 0)
                if E<(A-L-s)*cap+1:return True
    return False

@lru_cache(None)
def exterior_test(D,B,t,d,k,L,M,both=False):
    # X is already selected bichromatically (not in T). All R and T see
    # both colors. Only D=|K-T| exterior vertices can be deficient.
    if B<0:return False
    if not both and B>=D:return True
    for z in range(2 if both else 0,min(L,B)+1):
        for r in range(1 if both else 0,z//2+1):
            s=z-r
            if z+D*joint(L,M,r,s)<B+1:return True
            X,Y=D*miss(L,M,r),D*miss(L,M,s)
            caps=capacities(t,d,k,L,M,r,s,B-z)
            weights=dual_weights(caps,D,D if z>L-M else 2*D)
            if not weights or any(a*X+b*Y<1 for a,b in weights):return True
    return False

@lru_cache(None)
def restricted_residual(m,t,A,dmin=0,smin=0,smax=None,exterior_budget=None,partial_budget=None):
    # dmin is a lower bound on minimum TOTAL degree, not on T-degree.
    # We can use max(d,dmin) in matching, but spectrum repair must use d.
    if t<1 or m<2:return ((0,),)
    if A>=m or ordinary_half(m,t,A):return ()
    if t>=m:return () # no graph has a common neighbor of all m vertices
    bad=[]
    for s in range(max(t+1,smin),min(m,smax if smax is not None else m)+1):
        for d in range(t,s):
            if exterior_budget is not None and exterior_test(m-s,exterior_budget,t,d,0,s,d):continue
            if partial_budget is not None and exterior_test(m-s,partial_budget,t,d,0,s,d,True):continue
            if local_test(m,t,A,d,0,s,d,s):continue
            if t>=2 and restricted_pair_white(m,d)>=m-A:continue
            # At least one T seed: global optimum plus one selected T vertex.
            if A>=3 and global_test(m,A-1,max(d,dmin)):continue
            @lru_cache(None)
            def path(k,L):
                if k==t:return (L,)
                for M in range(t-k,L):
                    if exterior_budget is not None and exterior_test(m-s,exterior_budget,t,d,k,L,M):continue
                    if partial_budget is not None and exterior_test(m-s,partial_budget,t,d,k,L,M,True):continue
                    if local_test(m,t,A,d,k,L,M,s):continue
                    if dmin>d and matching_test(m,A,dmin,k,L,M):continue
                    q=path(k+1,M)
                    if q is not None:return (L,)+q
                return None
            q=path(1,d)
            if q is not None:bad.append((s,)+q)
    return tuple(bad)

@lru_cache(None)
def unrestricted_residual(m,t,A,dmin=0):
    if t<1 or m<2:return ((0,),)
    if A>=m or ordinary_half(m,t,A):return ()
    bad=[]
    for d in range(max(t,dmin),m):
        if global_test(m,A,d) or (t>=2 and pair_common_white(m,d)>=m-A):continue
        @lru_cache(None)
        def path(k,L):
            if k==t:return (L,)
            for M in range(t-k,L):
                if local_test(m,t,A,d,k,L,M,m):continue
                q=path(k+1,M)
                if q is not None:return (L,)+q
            return None
        q=path(1,d)
        if q is not None:bad.append(q)
    return tuple(bad)

def degree_residual(n,a,b,c):
    m=n-c-1;t=b-c-2
    return restricted_residual(m,t,a-2,0,0,m-1,a-1-c if c>=2 else None,a-3 if c>=2 else None)

if __name__=='__main__':
 import sys,time
 lo=int(sys.argv[1]) if len(sys.argv)>1 else 17;hi=int(sys.argv[2]) if len(sys.argv)>2 else lo
 c=int(sys.argv[3]) if len(sys.argv)>3 else 1
 for n in range(lo,hi+1):
    bad=[];count=0
    for a,b in cones(n,3*(n-1)):
        if min(a,b)<6:continue
        count+=1
        r=degree_residual(n,a,b,c)
        if r:bad.append(((a,b),[(s,d) for s,d,*_ in r] if r!=((0,),) else 't<1'))
    print(n,c,count,bad,flush=True)
