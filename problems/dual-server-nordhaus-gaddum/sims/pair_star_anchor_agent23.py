#!/usr/bin/env python3
"""Structured singleton-pair anchor bound for b>=6, t=3.
Exact tests; no numerical solver.
"""
from functools import lru_cache as cache
from fractions import Fraction as Q
import residual_witness_agent23 as E
import intersection_spectrum_agent23 as U
import stratified_frontier_agent1 as B
from colored_domination_frontier import global_pair_lower,global_degree_lower,dense_anchor,greedy_anchor
H=E.H

@cache(None)
def sample_cover(M,b,A,L,Lglob,cover):
    # All three anchors blue; lower bound cover on their R-neighborhood union.
    t=3;g=b-t
    if cover>M:return True
    if t+E.cost(M,b,g,L,t,Lglob,0,t,0,0,M,M-cover)<=A:return True
    if E.union_mono(M,b,t,A,L,Lglob,cover):return True
    for k in range(1,len(L)):
        T=L[k-1];h=L[k];ref=k;N=M-T-ref
        for r in range(min(T,A-t)+1):
            for s in range(min(T-r,A-t-r)+1):
                z=r+s
                if not z:continue
                V=M-z
                X=N*H(T,r,h)+ref*(r==0)
                if T>z:X+=(T-z)*H(T-1,r,h)
                groups=[(N,H(T,s,h)),(ref,Q(s==0))]
                if T:groups.append((T,Q(T-z,T)*H(T-1,s,h) if T>z else Q(0)))
                Y=Q(0);rem=M-cover
                for N0,f in sorted(groups,key=lambda a:a[1],reverse=True):
                    n0=min(rem,N0);Y+=n0*f;rem-=n0
                assert rem==0
                cap_sum=V-(ref if r and s else 0) if z==T else 2*V-(ref*2 if r and s else ref)
                capx=V-ref if r else V
                capy=min(M-cover,V-ref if s else V)
                f=E.failfront(M,b,g,L,t,Lglob,0,t,r,s,A-t-z,cap_sum,capx,capy)
                if any(a*X+bb*Y<1 for a,bb in U.lin2(f)):return True
    return False

@cache(None)
def structured_spectrum(M,b,A,L,Lglob,cover):
    g=b-3;k=len(L)
    if E.ext_spectrum(M,b,3,A,L,Lglob) or E.small_union(M,b,3,A,L,Lglob):return True
    if sample_cover(M,b,A,L,Lglob,cover):return True
    if k>=g-1:return False
    return all(structured_spectrum(M,b,A,L+(h,),Lglob,cover) for h in range(max(1,g-(k+1)),L[-1]))

def diagnostic(n=33,b=7):
    A=3*(n-1)//b;t=3;M=n-t;g=b-t
    s=global_pair_lower(n,b,A)
    assert s>=1
    print("GLOBAL pair>=2",E.global_spec(n,b,A,2,t),flush=True)
    d0=E.improved_degree(n,b,A,max(s,t-2),t);c=max(0,d0-t+1)
    cover=max(A-4,E.mincover(M,b,t,(d0,s)))
    print("PARAMETERS",n,b,A,d0,s,"cover",cover,flush=True)
    bad=[]
    for l in range(max(1,g-2),M-1):
        if B.ginterleave(M,g,g,l,A-t) is not None or B.paircase(M,t,0,l,A):break
        if g>=4 and (B.disjoint(M,t,l,A) or g-2>=3 and B.pair_repair2(M,t,0,g-2,l,A)):continue
        dd=max(l+1,d0-(t-1))
        if U.interleave(M,g,(dd,l),A-t,g) is not None or g>=4 and U.monochrome(M,g,g,l,(dd,l),A-t):continue
        for d in range(dd,M):
            if B.dense(M,t,0,d,A) or B.low(M,t,0,d,l,A) or B.hybrid(M,t,d,l,A):continue
            if dense_anchor(M,t,g,c,s,d,A) or greedy_anchor(M,t,g,c,s,d,l,A):continue
            if E.spectrum(M,g,g,A-t,(d,l)) or E.ext_spectrum(M,b,t,A,(d,l),(d0,s)) or E.small_union(M,b,t,A,(d,l),(d0,s)):continue
            ok=structured_spectrum(M,b,A,(d,l),(d0,s),cover)
            print("STRUCTURED ROW",d,l,"PASS" if ok else "GAP",flush=True)
            if not ok:bad.append((d,l))
        E.clear()
        sample_cover.cache_clear();structured_spectrum.cache_clear()
    print("STRUCTURED FINAL",n,b,"gaps",bad,flush=True)
    return bad
if __name__=="__main__":
    import sys
    diagnostic(*(map(int,sys.argv[1:])))
