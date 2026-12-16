#!/usr/bin/env python3
"""Exact standalone finite checks for Agent 37's 5x8 intermediate result."""
from itertools import combinations, combinations_with_replacement, permutations
from collections import Counter

ROWS = list(combinations(range(5), 2))
COLS = list(combinations(range(8), 2))
REPS = [
 (6,7,26,11,12,17,20,13),
 (18,13,10,3,21,14,25,20),
 (14,13,22,18,3,11,21,24),
 (24,19,14,5,9,21,11,22),
 (14,5,24,25,3,13,22,20),
 (25,10,7,18,20,9,19,12),
 (26,10,13,20,28,19,7,17),
 (9,28,13,19,21,6,6,26),
 (21,14,9,20,26,7,18,3),
 (19,12,25,10,26,7,9,20),
 (10,6,28,7,20,9,19,25),
 (13,6,3,20,26,19,14,24),
 (20,18,21,14,25,9,3,7),
 (24,11,22,10,19,21,12,5),
 (20,11,12,18,21,7,10,25),
 (9,6,26,17,14,28,5,19),
 (17,26,10,12,22,13,7,17),
 (5,28,18,9,14,26,17,7),
 (7,17,25,3,13,20,26,10),
 (19,22,12,24,3,25,5,14),
 (3,22,18,24,25,12,5,11),
]
ORBIT_TABLE = [
 ((3,3,12,12,21,22,25,26),30),
 ((3,3,12,13,20,22,25,26),120),
 ((3,3,12,13,21,22,25,26),120),
 ((3,5,9,14,17,22,26,28),5),
 ((3,5,9,14,18,20,25,26),240),
 ((3,5,9,14,18,21,25,28),60),
 ((3,5,9,14,18,21,26,28),120),
 ((3,5,10,12,19,22,25,28),30),
 ((3,5,10,13,14,19,20,24),120),
 ((3,5,10,13,14,19,20,25),240),
 ((3,5,10,13,19,22,24,28),120),
]

def footprint(layer):
    return {(i,j,a,b,c) for i,j in ROWS for a,b in COLS for c in (0,1)
            if all((layer[t] >> r) & 1 == c for r in (i,j) for t in (a,b))}

def check_witness():
    layers = REPS + [tuple(m ^ 31 for m in l) for l in REPS]
    assert len(layers) == len(set(layers)) == 42
    fps = [footprint(l) for l in layers]
    assert all(len(f) == 12 for f in fps)
    used = set().union(*fps)
    assert sum(map(len,fps)) == len(used) == 504
    print("42 layers; 504 distinct colored slots: PASS")
    allm = set(range(32))
    compat = {}
    for j,k in COLS:
        occupied = [(a,b,c) for a,b,jj,kk,c in used if jj==j and kk==k]
        for m in allm:
            compat[j,k,m] = {n for n in allm if all(
                not ((m>>a&1)==(m>>b&1)==(n>>a&1)==(n>>b&1)==c)
                for a,b,c in occupied)}
        for n in allm:
            compat[k,j,n] = {m for m in allm if n in compat[j,k,m]}
    nodes=0
    completions=0
    def dfs(assign,dom):
        nonlocal nodes,completions
        nodes+=1
        if len(assign)==8:
            completions+=1
            return
        j=min(dom,key=lambda j:len(dom[j]))
        for m in sorted(dom[j]):
            nd={k:d&compat[j,k,m] for k,d in dom.items() if k!=j}
            if all(nd.values()):
                dfs({**assign,j:m},nd)
    dfs({}, {j:allm for j in range(8)})
    assert completions==0 and nodes==935, (completions,nodes)
    print("All-mask extension: 935 nodes, zero completions: PASS")

def check_classification():
    masks=[m for m in range(32) if m.bit_count() in (2,3)]
    inc={m:tuple(2*i+c for i,(a,b) in enumerate(ROWS) for c in (0,1)
                 if (m>>a&1)==(m>>b&1)==c) for m in masks}
    patterns=[]
    cnt=[0]*20
    def rec(p,start):
        if len(p)==8:
            if min(cnt)>=1:
                patterns.append(p)
            return
        for k in range(start,len(masks)):
            m=masks[k]
            js=inc[m]
            if any(cnt[j]==2 for j in js):
                continue
            for j in js: cnt[j]+=1
            rec(p+(m,),k)
            for j in js: cnt[j]-=1
    rec((),0)
    assert len(patterns)==len(set(patterns))==1205
    ps=set(patterns)
    maps=[{m:sum(1<<p[i] for i in range(5) if m>>i&1) for m in masks}
          for p in permutations(range(5))]
    unseen=ps.copy()
    orbits=[]
    while unseen:
        a=min(unseen)
        orb={tuple(sorted(t[m]^c for m in a)) for t in maps for c in (0,31)}
        assert orb<=unseen
        unseen-=orb
        orbits.append((a,len(orb)))
    assert orbits==ORBIT_TABLE
    print("1205 minimum multisets; 11 exact orbits: PASS")

def check_t():
    actual={}
    for t in combinations_with_replacement(range(-2,3),5):
        h=sum(abs(a+b) for a,b in combinations(t,2))
        if h<=8:
            actual[min(t,tuple(-a for a in reversed(t)))]=h
    expected={
      (0,0,0,0,0):0,(-1,0,0,0,0):4,(-1,0,0,0,1):6,
      (-2,0,0,0,0):8,(-1,-1,-1,1,1):8,(-1,-1,0,0,0):8,
      (-1,-1,0,0,1):8,(-1,-1,0,1,1):8
    }
    assert actual==expected,(actual,expected)
    print("Height-46 aggregate imbalance census: PASS")

if __name__=="__main__":
    check_witness()
    check_classification()
    check_t()
