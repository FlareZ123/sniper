#!/usr/bin/env python3
"""Whole-set independent finite remainder for the previous-turn domino variant.
All starts of the required odd parity; no geometric symmetry or residual-graph
pruning. The only geometric assumption is the perimeter interval lemma, checked
between the cells of each pair. Forced choices are computed on the full lattice.
"""
from functools import lru_cache
from time import perf_counter

D = ((1,0),(-1,0),(0,1),(0,-1))
def nbr(x):
    return tuple((x[0]+a,x[1]+b) for a,b in D)

def squares(S):
    return frozenset((r,c) for r,c in S if
        (r+1,c) in S and (r,c+1) in S and (r+1,c+1) in S)

def legal(S,h,hor,P):
    old=squares(S)
    yes=[]; quiet=[]
    for x in nbr(h):
        if x in S: continue
        for y in nbr(x):
            if y in S: continue
            C=squares(S|{x,y})-old
            if P and any(not any(r!=u and c!=v for u,v in P) for r,c in C):
                continue
            if C: yes.append((x,y,C))
            elif (x[0]==y[0]) != hor: quiet.append((x,y,C))
    return yes or quiet

def run(H,W):
    Q=frozenset((r,c) for r in range(H) for c in range(W))
    B=frozenset((r,c) for r,c in Q if r in (0,H-1) or c in (0,W-1))
    starts=0; nodes=0
    def keep(S,x):
        return x not in B or not S&B or any(y in S&B for y in nbr(x))
    @lru_cache(None)
    def dfs(S,h,hor,P):
        nonlocal nodes
        nodes+=1
        if B<=S: return True
        for x,y,C in legal(S,h,hor,P):
            if x not in Q or y not in Q: continue
            if not keep(S,x) or not keep(S|{x},y): continue
            if dfs(S|{x,y},y,x[0]==y[0],C): return True
        return False
    for x in sorted(Q):
        if (x[0]+x[1])%2 != 1: continue
        for y in nbr(x):
            if y not in Q: continue
            starts+=1
            if dfs(frozenset((x,y)),y,x[0]==y[0],frozenset()):
                return (True,starts,nodes)
    return (False,starts,nodes)

if __name__=='__main__':
    import sys
    cases=[(5,w) for w in range(5,16,2)]+[(7,7),(7,9)]
    if len(sys.argv)==3: cases=[tuple(map(int,sys.argv[1:]))]
    for H,W in cases:
        t=perf_counter(); hit,starts,nodes=run(H,W)
        print(f'{H}x{W} starts={starts} states={nodes} found={int(hit)} seconds={perf_counter()-t:.3f}',flush=True)
        assert not hit
