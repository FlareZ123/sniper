#!/usr/bin/env python3
"""Deterministic exact construction of a 30-rim, ten-colour wheel strategy.

Each block of six consecutive rim vertices serves nine adjacent pairs of hub
colours along a Hamilton path. A two-guess Z/8 difference gadget is transported
between consecutive missing pairs; per-view one-guess rules are found by exact
DP on the ten hub vertices. No SAT solver or heuristic is needed.
"""
from itertools import product, combinations
import json,sys
Q=10; K=8; M=6
STATES=({2,3,4,5,6},{2,3,5,6},{2,4,6},{1,4,7},{1,7})
LABELS=(0,4,1,5,2,6,3,7) # template labels of hubs 2,...,9 on base edge {0,1}
first=[0]*K
for h,x in enumerate(LABELS,2):first[x]=h
DEC=[tuple(first)]
for e in range(8):
    DEC.append(tuple(e if c==e+2 else c for c in DEC[-1]))
ENC=[{c:x for x,c in enumerate(row)} for row in DEC]
assert all(set(row)==set(range(Q))-{e,e+1} and len(row)==K for e,row in enumerate(DEC))

def target(i,a,b,x):
    """a is left, b is right; the unused endpoint input is ignored."""
    if i==0:return x!=b and (x-b)%K not in STATES[0]
    if i==5:return x!=a and (a-x)%K in STATES[4]
    return x!=a and x!=b and (a-x)%K in STATES[i-1] and (x-b)%K not in STATES[i]

def view(i,a,b):return {b} if i==0 else {a} if i==5 else {a,b}
def demand(i,e,a,b):
    V=view(i,a,b)
    if e in V or e+1 in V:return frozenset()
    v=ENC[e]; A=0 if i==0 else v[a]; B=0 if i==5 else v[b]
    return frozenset(c for c in DEC[e] if target(i,A,B,v[c]))

def solve_view(i,a,b):
    V=view(i,a,b)
    demands=[demand(i,e,a,b) for e in range(9)]
    assert all(len(s)<=2 for s in demands)
    dom=[(0,) if h in V else tuple(x for x in range(Q) if x not in V and x!=h) for h in range(Q)]
    dp=[{} for _ in range(Q)]
    dp[-1]={x:(x,) for x in dom[-1]}
    for h in range(Q-2,-1,-1):
        for x in dom[h]:
            for y,tail in sorted(dp[h+1].items()):
                if demands[h]<={x,y}:
                    dp[h][x]=(x,)+tail; break
    assert dp[0],(i,a,b,demands)
    return dp[0][min(dp[0])]

# Table row for i=0 indexed by right b, i=5 by left a, otherwise by 10a+b.
TABLE=[]
for i in range(M):
    views=[(0,b) for b in range(Q)] if i==0 else [(a,0) for a in range(Q)] if i==5 else product(range(Q),repeat=2)
    TABLE.append(tuple(solve_view(i,a,b) for a,b in views))

def guess(i,h,a,b):return TABLE[i][b if i==0 else a if i==5 else Q*a+b][h]

def validate():
    checked=0; target_count=0; legal=0
    for i,a,b in product(range(M),range(Q),range(Q)):
        V=view(i,a,b)
        for h in range(Q):
            if h not in V:
                assert guess(i,h,a,b) not in V|{h};legal+=1
        for e in range(9):
            if {e,e+1}&V:continue
            D=demand(i,e,a,b)
            assert len(D)<=2 and D<={guess(i,e,a,b),guess(i,e+1,a,b)}
            checked+=1;target_count+=len(D)
    print('local coverage views',checked,'target requirements',target_count,'legal outputs',legal)
    # Independent literal path-world verification, no use of target membership or DP in test.
    worlds=0
    for e in range(9):
        pal=[x for x in range(Q) if x not in (e,e+1)]
        for w in product(pal,repeat=M):
            if any(w[i]==w[i+1] for i in range(M-1)):continue
            worlds+=1
            assert any(guess(i,h,w[i-1] if i else 0,w[i+1] if i+1<M else 0)==w[i]
                       for i in range(M) for h in (e,e+1)),(e,w)
    assert worlds==9*8*7**5
    paths=[tuple((t+x)%Q for x in (0,-1,1,-2,2,-3,3,-4,4,-5)) for t in range(5)]
    pairs=[tuple(sorted((p[j],p[j+1]))) for p in paths for j in range(9)]
    assert all(len(set(p))==Q for p in paths)
    assert sorted(pairs)==list(combinations(range(Q),2))
    print('literal paired path worlds',worlds,'covered hub pairs',len(pairs))
    print('Hamilton paths',paths)
    return paths

if __name__=='__main__':
    paths=validate()
    data={'states':[sorted(x) for x in STATES],'labels':LABELS,'decode':DEC,'table':TABLE,'hamilton_paths':paths}
    if len(sys.argv)>1:
        with open(sys.argv[1],'w') as f:json.dump(data,f,separators=(',',':'))
    print('table digits',sum(len(row)*Q for row in TABLE))
