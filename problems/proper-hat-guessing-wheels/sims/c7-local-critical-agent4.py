#!/usr/bin/env python3
from itertools import product,combinations
from functools import lru_cache
Q=range(5); ALL=31; E=list(combinations(Q,2))
def overlap(cols):return sum(1<<j for j,(a,b) in enumerate(E) if cols[a]&cols[b])
EDGE=[sum(1<<j for j,(a,b) in enumerate(E) if s>>a&1 and s>>b&1) for s in range(32)]
@lru_cache(None)
def successors(g):
    domains=[]
    for z in Q:
        V=ALL^(1<<z)
        cand=[s for s in range(32) if not s&~V and not EDGE[s]&g]
        domains.append([V^s for s in cand if not any((s|t)==t and s!=t for t in cand)])
    return sorted({overlap(c) for c in product(*domains)})
K=[[sum(1<<h for h in range(1024) if not g&h) for g in range(1024)]]
for j in range(2):
    K.append([__import__('functools').reduce(int.__or__,(K[-1][h] for h in successors(g)),0) for g in range(1024)])
@lru_cache(None)
def initial(A,e):
    return [(f,overlap([sum(1<<u for u in A if u not in (z,f[z])) for z in Q])) for f in product(*[[u for u in Q if u not in (e,z)] for z in Q])]
A=tuple(range(3)); e=3
all_initial=[(B,d,initial(B,d)) for B in combinations(Q,3) for d in Q if d not in B]
for j in (1,2):
    ok=[]
    for f,g in initial(A,e):
        if any(K[j][g]>>h&1 for B,d,fs in all_initial for _,h in fs):ok.append(f)
    expected=[f for f,g in initial(A,e) if set(f)==set(A) and len({f[z] for z in A})==3 and f[3]!=f[4]]
    print(j,len(ok),len(expected),set(ok)==set(expected),set(ok)-set(expected))
    assert set(ok)==set(expected)
    for B,d,fs in all_initial:
        possible=any(K[j][g]>>h&1 for _,g in initial(A,e) for _,h in fs)
        if (j==1 and len(set(A)&set(B))==1) or (j==2 and A==B):assert not possible,(j,B,d)
# sparse all-same initial or later subrelation has duplicate indices triple H.
# Directly check no independent four-set after any of remaining 0,1,2,3 steps.
g=overlap([0,0,1,1,1]); goal={g for g in range(1024) if any(not EDGE[s]&g for s in range(32) if s.bit_count()==4)}
for i in range(4):
    print('all-same remaining steps',i,'feasible',g in goal)
    assert g not in goal
    goal={g for g in range(1024) if any(h in goal for h in successors(g))}
print('ALL LOCAL CHECKS PASS')
