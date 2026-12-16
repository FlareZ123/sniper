#!/usr/bin/env python3
"""Sink-mass-budget strengthening of the A75 exact necessary-profile census.

Analytic inputs: A32 base valuations, A75 isolated residue valuation and
all-leaf face bounds, A57 maximal-component residue extension. This program
optimizes a relaxed face-count problem, not an enumeration of actual trees.
It makes no floating-point or probabilistic decisions.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product, combinations
from math import gcd,lcm
from forest_leaf_mass75 import (
    parametric_profiles, first_multiple, ceilq, base_profiles,
    factor, divs, primitive_part, order, vp, expand, internal_need,
)
import argparse

@lru_cache(None)
def parts_excess(E,maxpart):
    """Nondecreasing partitions of the outdegree excess."""
    if E==0:return ((),)
    if maxpart==0:return ()
    ans=[]
    for k in range(E//maxpart+1):
        for p in parts_excess(E-k*maxpart,maxpart-1):
            ans.append(p+(maxpart,)*k)
    return tuple(ans)

@lru_cache(None)
def face_count_cap(U,C,r,L,sinks,sig):
    """Exact maximum of the relaxed positive-block count.
    Each zero component and each marked positive block consumes an original
    sink. All positive sink blocks are marked. The unmarked minimum mass
    is at most U*(1-sig). Marking the largest minimum masses is optimal.
    """
    assert U>0 and C>r and 2*C>r*(L-1) and 0<sig<1 and sinks>=L>=3
    a0=C-r
    costs={d:F(r*(d-1)) % C or C for d in range(2,L+1)}
    best=0
    budget=U*(1-sig)
    for s in range(sinks):
        for g0 in range(sinks-s):
            E=g0+s
            extra=sinks-1-E
            for part in parts_excess(E,min(L-1,E)):
                branch=sorted((costs[k+1] for k in part),reverse=True)
                bmass=sum(branch,F(0))
                mass0=g0*a0+bmass
                # A nonempty zero part remains, so the positive mass is < U.
                nmax=ceilq((U-mass0)/C)-1
                if nmax<0:continue
                if bmass<=budget:
                    nmax=min(nmax,extra+int((budget-bmass)//C))
                else:
                    nmax=min(nmax,extra-1)
                    while nmax>=0 and sum(branch[max(extra-nmax,0):],F(0))>budget:
                        nmax-=1
                if nmax<0:continue
                best=max(best,g0+len(part)+nmax)
    return best

@lru_cache(None)
def valuation_cap(ell,u,C,r,L,sinks,sig):
    return sum(F(face_count_cap(ell**j,C,r,L,sinks,sig)-1,
                 ell**j if j<u else (ell-1)*ell**(u-1))
               for j in range(1,u+1))

def tail_need(ell,V,b,C,r,L,sinks,sig):
    partial=sum(F(face_count_cap(ell**j,C,r,L,sinks,sig)-1,ell**j)
                for j in range(1,b+1))
    return 1+ceilq((ell-1)*ell**b*(V-partial))

def strengthened(rows,N):
    ans=[]
    for _,p,f,n,g,L,sig,t,v,D,need,witness,Ireq in rows:
        C=F(t,g*v);r=n-1
        D1=D; I1=Ireq; details=[]
        for ell,V in witness:
            u0=r*V+1
            base=D1//ell**vp(D1,ell)
            # Valuation cap is monotone in u, since the face cap is
            # monotone in U. Thus first passing u is necessary.
            while base*ell**u0<=N and valuation_cap(ell,u0,C,r,L,L,sig)<V:
                u0+=1
            D1=lcm(D1,ell**u0)
            if D1>N:break
            I1=max(I1,*(tail_need(ell,V,b,C,r,L,L,sig) for b in range(u0)))
            details.append((ell,V,u0,valuation_cap(ell,u0,C,r,L,L,sig)))
        if D1>N:continue
        need1=max(need,ceilq(I1/(1-sig)))
        M0=first_multiple(D1,need1,f,g,N)
        if M0 is not None:
            ans.append((M0,p,f,n,g,L,sig,t,v,D1,need1,tuple(details),I1))
    return sorted(ans)

def profiles(N,nmin=2,nmax=None,minL=4,maxL=None):
    b,old=parametric_profiles(N,nmin,nmax,minL,maxL)
    return b,len(old),strengthened(old,N)

def expand_strengthened(rows,N):
    ans=set()
    for M0,p,f,n,g,L,sig,t,v,D,need,witness,Ireq in rows:
        for M in range(M0,N+1,D):
            if gcd(M,f)!=g: continue
            S=sig*M
            assert S.denominator==1
            ans.add((p,f,n,M,L,int(S),t,v))
    return ans

def direct(N):
    """Direct M,L,S loop over necessary base profiles.
    Compute each isolated order directly, and apply the exact scale sum.
    The same lower exponent and tail budget as the parametric inversion
    are recomputed from actual prime powers of M.
    """
    ans=set(); loops=0
    for p,f,n,g,D,base_need in base_profiles(N):
        r=n-1; Q=p**(f//g)
        for M in range(D,N+1,D):
            if M<base_need or gcd(M,f)!=g:continue
            fm=dict(factor(M)); elig=[ell for ell,u in fm.items() if u>=n]
            if not elig:continue
            top=max(elig); m=M//g
            for L in range(4,M):
                B=r*(L-1)-1
                if 2*B>=top-1:break
                for S in range(L,M):
                    loops+=1
                    K=B*M+S; h=gcd(K,m); t=K//h; v=m//h
                    if t>=top or t<=2*B:continue
                    pp=primitive_part(Q,t)
                    if pp==1:continue
                    need=1
                    C=F(K,M);sig=F(S,M)
                    for ell in elig:
                        if pp%ell:continue
                        V=vp(pp,ell); pp//=ell**V
                        u=fm[ell]
                        if u<r*V+1 or S%(ell**u) or valuation_cap(ell,u,C,r,L,L,sig)<V:
                            pp=-1;break
                        u0=next(a for a in range(r*V+1,u+1)
                                if valuation_cap(ell,a,C,r,L,L,sig)>=V)
                        need=max(need,internal_need(r,ell,V),
                                 *(tail_need(ell,V,b,C,r,L,L,sig) for b in range(u0)))
                    if pp==1 and M-S>=need:
                        ans.add((p,f,n,M,L,S,t,v))
    return ans,loops

def support_in(z,M):
    while True:
        d=gcd(z,M)
        if d==1:return z==1
        z//=d

def joint_binary(N,rows=None,max_order=4096,base=9):
    """Require a second larger admissible isolated maximal weight.
    For the second weight use its own C but the actual all-leaf mass sig.
    The support test is relaxed for t>max_order, only enlarging survivors.
    """
    if rows is None:rows=profiles(N,2,2)[2]
    all_leaf=sorted((M,L,S,t,v) for p,f,n,M,L,S,t,v in expand_strengthened(rows,N)
                    if p==2 and f==1 and n==2 and M%base==0)
    kept=[]
    for M,L,S,_,_ in all_leaf:
        B=L-2; sig=F(S,M); fac=dict(factor(M)); by_t={}
        for ell,u in fac.items():
            if ell>2*B+1:
                t=order(2,ell)
                if t>2*B:by_t.setdefault(t,[]).append(ell)
        spectrum=[]
        for t,ps in by_t.items():
            if t<=max_order and not support_in(primitive_part(2,t),M):continue
            vs=[]
            for ell in ps:
                u=fac[ell]
                # Exact valuation as long as it could possibly pass u>=V+1.
                if u<2 or pow(2,t,ell**u)==1:break
                V=next(j for j in range(1,u) if pow(2,t,ell**(j+1))!=1)
                vs.append((ell,u,V))
            if len(vs)!=len(ps):continue
            for v in divs(M):
                if B*v>=t:break
                if t>=(B+1)*v or gcd(t,v)!=1:continue
                W=(M//v)*t-B*M
                C=F(t,v)
                if W<=S:continue
                if any(valuation_cap(ell,u,C,1,L,L,sig)<V for ell,u,V in vs):continue
                spectrum.append((W,t,v,tuple(vs)))
        if spectrum:kept.append((M,L,S,sorted(spectrum)))
    return len(all_leaf),kept

def brute_cap(U,C,r,L,sinks,sig):
    """Independent tiny enumeration: enumerate multiplicities of degrees,
    g1 and every maximal marking subset rather than excess partitions or
    the greedy g1 formula. Used only for small diagnostics.
    """
    costs=[C-r,C]+[F(r*(d-1))%C or C for d in range(2,L+1)]
    best=0
    for gs in product(*(range((sinks-1)//(d-1)+1) for d in range(2,L+1))):
        E=sum((d-1)*a for d,a in enumerate(gs,2))
        if E>=sinks:continue
        branch=[costs[d] for d in range(2,L+1) for _ in range(gs[d-2])]
        for g0 in range(E+1):
            Z=E-g0+1
            if Z+g0>sinks:continue
            for g1 in range(ceilq(F(U)/C)):
                ds=[C]*g1+branch
                if g0*costs[0]+sum(ds)>=U:continue
                k=min(len(ds),sinks-Z-g0)
                if any(sum(ds)-sum(ds[i] for i in mark)<=U*(1-sig)
                       for mark in combinations(range(len(ds)),k)):
                    best=max(best,g0+len(ds))
    return best

def diagnostics():
    from random import Random
    rng=Random(572026)
    cases=0
    for _ in range(600):
        L=rng.randrange(3,6); r=rng.randrange(1,4)
        c=rng.randrange(3,L+1);B=r*(c-1)-1
        if 2*B<r*(L-1):continue
        C=B+F(rng.randrange(1,5),5)
        U=rng.randrange(2,24);sinks=L+rng.randrange(2)
        sig=F(rng.randrange(1,10),10)
        a=face_count_cap(U,C,r,L,sinks,sig)
        assert a==brute_cap(U,C,r,L,sinks,sig),(U,C,r,L,sinks,sig,a)
        assert a<=face_count_cap(U+1,C,r,L,sinks,sig)
        cases+=1
    print("DEGREE CAP/INDEPENDENT MARKING PASS",cases)
    for ell,u,C,r,L,sig,expected in [
        (13,2,F(12,5),1,4,F(2,5),F(5,6)),
        (11,3,F(10,3),1,5,F(1,3),F(51,55)),
        (17,3,F(8,3),1,4,F(2,3),F(5,8)),
        (41,2,F(20,9),1,4,F(2,9),F(4,5)),
    ]:
        assert valuation_cap(ell,u,C,r,L,L,sig)==expected
    print("FOUR EXACT PROFILE VALUATIONS PASS")
    N=3000
    b,old,rows=profiles(N)
    a,loops=direct(N)
    assert a==expand_strengthened(rows,N)
    print("DIRECT MASS LOOP PASS",loops,len(a))

def show(N,nmin=2,nmax=None,minL=4,maxL=None):
    b,num,rows=profiles(N,nmin,nmax,minL,maxL)
    print("BOUND",N,"rank",nmin,nmax,"leaves",minL,maxL,
          "base families",b,"old families",num,"new families",len(rows),flush=True)
    for row in rows[:20]:print(row,flush=True)
    return rows

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("N",type=int,nargs="?",default=1000000)
    p.add_argument("--min-rank",type=int,default=2)
    p.add_argument("--max-rank",type=int)
    p.add_argument("--min-leaves",type=int,default=4)
    p.add_argument("--max-leaves",type=int)
    p.add_argument("--diagnostics",action="store_true")
    p.add_argument("--joint-binary",action="store_true")
    p.add_argument("--max-order",type=int,default=4096)
    args=p.parse_args()
    if args.diagnostics:diagnostics()
    rows=show(args.N,args.min_rank,args.max_rank,args.min_leaves,args.max_leaves)
    if args.joint_binary:
        assert args.min_rank==2 and args.max_rank in (None,2) and args.min_leaves==4 and args.max_leaves is None
        for base in (9,27):
            count,kept=joint_binary(args.N,rows,args.max_order,base)
            print("JOINT BINARY",base,"all-leaf profiles",count,"joint survivors",len(kept))
            for row in kept[:10]:print(row)
