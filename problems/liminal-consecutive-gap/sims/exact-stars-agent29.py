#!/usr/bin/env python3
"""Exact small-instance minimax for disjoint stars, unburned-only cumulative reveals."""
from functools import lru_cache
from itertools import product

# Local state: center 0=unrevealed, 1=revealed, 2=burned;
# r=revealed unburned leaves, b=burned leaves, u=unrevealed unburned leaves.
def solve(m,L,a):
    start=tuple([(0,0,0,L)]*m)
    @lru_cache(None)
    def dp(states):
        if all(c==2 and b==L for c,r,b,u in states): return 0
        prop=[]
        for c,r,b,u in states:
            if c==2: prop.append((2,0,L,0))
            elif b>0: prop.append((2,r,b,u))
            else: prop.append((c,r,b,u))
        if all(c==2 and b==L for c,r,b,u in prop): return 1
        want=min(a,sum((c==0)+u for c,r,b,u in prop))
        possible=[]
        for c,r,b,u in prop:
            possible.append([(x+y,(c+x,r+y,b,u-y))
                             for x in range((c==0)+1)
                             for y in range(min(u,a)+1) if x+y<=want])
        best=0
        for rev in product(*possible):
            if sum(n for n,_ in rev)!=want: continue
            new=tuple(s for _,s in rev)
            nxt=set()
            for i,(c,r,b,u) in enumerate(new):
                if c==1:
                    nxt.add(tuple(sorted(new[:i]+((2,r,b,u),)+new[i+1:])))
                if r:
                    nxt.add(tuple(sorted(new[:i]+((c,r-1,b+1,u),)+new[i+1:])))
            if not nxt: nxt={tuple(sorted(new))}
            best=max(best,min(dp(s) for s in nxt))
        return 1+best
    ans=dp(start)
    return ans,dp.cache_info().currsize

if __name__=="__main__":
    for k in range(1,5):
        for m in range(1,5 if k<3 else 3):
            for a in [k,k+1]:
                want=(2*m+(k>1)) if a==k else (m+1 if k==1 else m+(m-1)//(3 if k==2 else 2)+2)
                ans,n=solve(m,2*k,a)
                print(k,m,a,ans,want,n,flush=True)
                assert ans==want
