#!/usr/bin/env python3
"""New finite-frontier diagnostic: bidirectional repair, star restoration, exact residual spectra."""
import sys
import residual_witness_agent23 as E
import intersection_spectrum_agent23 as U
import stratified_frontier_agent1 as B
import star_anchor_agent23 as S
from colored_domination_frontier import global_pair_lower,global_degree_lower,global_reference,dense_anchor,greedy_anchor

def globals(n,b,A,s,t):
    gaps=[]
    if t<3:return None
    for l in range(max(s,t-2),n-1):
        if B.paircase(n,0,0,l,A):break
        d0=global_degree_lower(n,b,A,l,t)
        if d0==n:continue
        if U.interleave(n,b,(d0,l),A,t) is not None or t>=4 and U.monochrome(n,b,t,l,(d0,l),A):continue
        for d in range(d0,n):
            if B.dense(n,0,0,d,A) or B.low(n,0,0,d,l,A) or B.hybrid(n,0,d,l,A) or global_reference(n,b,l,d,A,t):continue
            if E.spectrum(n,b,t,A,(d,l)):continue
            # Which exact third intersections survive?
            hs=[h for h in range(max(1,t-3),l) if not E.spectrum(n,b,t,A,(d,l,h))] if t>=4 else []
            gaps.append((d,l,hs))
    return gaps

def residual(n,b,A,s,t,star=False):
    M=n-t;g=b-t;q=max(1,g-2);gap=[]
    if g<3:return None
    ss=max(s,t-2);d0=E.improved_degree(n,b,A,ss,t)
    if d0==n:return []
    c=max(0,d0-t+1)
    for l in range(q,M-1):
        if B.ginterleave(M,g,g,l,A-t) is not None or B.paircase(M,t,0,l,A):break
        if g>=4 and (B.disjoint(M,t,l,A) or q>=3 and B.pair_repair2(M,t,0,q,l,A)):continue
        dd=max(l+1,d0-(t-1))
        if U.interleave(M,g,(dd,l),A-t,g) is not None or g>=4 and U.monochrome(M,g,g,l,(dd,l),A-t):continue
        for d in range(dd,M):
            if B.dense(M,t,0,d,A) or B.low(M,t,0,d,l,A) or B.hybrid(M,t,d,l,A):continue
            if 2<=t<=4 and (dense_anchor(M,t,g,c,ss,d,A) or greedy_anchor(M,t,g,c,ss,d,l,A)):continue
            if E.spectrum(M,g,g,A-t,(d,l)) or t>=2 and (E.ext_spectrum(M,b,t,A,(d,l),(d0,ss)) or E.small_union(M,b,t,A,(d,l),(d0,ss))):continue
            if star and S.star_spectrum(M,b,A,(d,l),(d0,ss)):continue
            gap.append((d,l))
        E.clear()
    return (d0,ss,gap)

def test(n,b,A):
    if E.test(n,b,A):
        print('PASS inherited',n,b,A,flush=True);return True
    E.clear()
    # Counterexample would have r(G)>=A+1 and r(H)>=b; exchange orientations.
    if E.test(n,A+1,b-1):
        print('PASS reverse',n,b,A,flush=True);return True
    E.clear()
    s=global_pair_lower(n,b,A);print('UNRESOLVED base',n,b,A,'global pair lower',s,flush=True)
    gaps=[]
    for t in range(1,b+1):
        if B.gb3(n,0,t,b,A) or B.gb3(n-t,t,b-t,b-t,A):continue
        if U.interleave(n,b,(max(s+1 if s else 0,t-1),max(s,t-2)),A,t) is not None:continue
        if E.global_spec(n,b,A,s,t) or E.residual_spec(n,b,A,s,t):continue
        # A structured t=4 star exists if every residual global spectrum has lambda3=1.
        gg=globals(n,b,A,s,t)
        star=t==4 and b-t>=3 and s>=3 and gg and all(hs==[1] for _,_,hs in gg)
        rr=residual(n,b,A,s,t,star)
        if rr is not None and not rr[-1]:
            print('PASS residual extension',n,b,A,'t',t,'star',bool(star),flush=True);continue
        print('GAP',n,b,A,'t',t,'global',gg,'star',bool(star),'residual',rr,flush=True)
        gaps.append(t)
        E.clear()
    print('FINAL',n,b,A,'gaps',gaps,flush=True)
    return not gaps

if __name__=='__main__':
    n,b=map(int,sys.argv[1:]);A=max(b-1,3*(n-1)//b)
    assert test(n,b,A),(n,b,A)
