#!/usr/bin/env python3
"""Locate remaining b>=7 finite frontier; exact arithmetic, not a proof of gaps."""
import sys
import residual_witness_agent23 as E
import intersection_spectrum_agent23 as U
import stratified_frontier_agent1 as B
import star_anchor_agent23 as S
from colored_domination_frontier import global_pair_lower

def gaps(n,b,A):
    if B.sequential(n,b,0)<=A or B.interleave(n,b,0,A) is not None:return []
    s=global_pair_lower(n,b,A)
    if s==n:return []
    if U.interleave(n,b,(s+1 if s else 0,s),A,0) is not None:return []
    ans=[]
    for t in range(1,b+1):
        if B.gb3(n,0,t,b,A) or B.gb3(n-t,t,b-t,b-t,A):continue
        if U.interleave(n,b,(max(s+1 if s else 0,t-1),max(s,t-2)),A,t) is not None:continue
        if E.global_spec(n,b,A,s,t) or E.residual_spec(n,b,A,s,t):continue
        ans.append((t,s))
    return ans

def scan(n):
    gaps_all=[]
    for b in range(7,(n+2)//2+1):
        A=max(b-1,3*(n-1)//b)
        g=gaps(n,b,A)
        if g and n in (34,35) and b==9:
            try:
                S.verify_order(n);g=[]
            except AssertionError as ex:
                print("star-anchor gap",n,ex,flush=True)
        if g:gaps_all.append((b,A,g))
        print("branch",n,b,A,g,flush=True)
        E.clear()
        if not g and A==b-1:break
    return gaps_all

if __name__=="__main__":
    lo=int(sys.argv[1]);hi=int(sys.argv[2]) if len(sys.argv)>2 else lo
    ans=[(n,scan(n)) for n in range(hi,lo-1,-1)]
    print("UNRESOLVED",ans,flush=True)
    sys.exit(int(any(g for n,g in ans)))
