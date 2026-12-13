#!/usr/bin/env python3
"""Independent literal previous-turn-only replay; no symmetry/pruning in square census."""
from itertools import product
from collections import Counter
D=((1,0),(-1,0),(0,1),(0,-1))
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def neighbors(a): return tuple(add(a,d) for d in D)
def blocks(S):
    return frozenset((r,c) for r,c in S if {(r,c),(r+1,c),(r,c+1),(r+1,c+1)} <= S)
def hor(x,y): return x[0]==y[0]
def nexts(S,h,old,P):
    B=blocks(S)
    opts=[]
    for x in neighbors(h):
        if x in S: continue
        for y in neighbors(x):
            if y in S: continue
            C=blocks(S|{x,y})-B
            if P and any(not any(r!=s and c!=t for s,t in P) for r,c in C): continue
            if not C and hor(x,y)==old: continue
            opts.append((x,y,C))
    return [q for q in opts if q[2]] if any(q[2] for q in opts) else opts

def move(S,h,old,P,x,y):
    C=next(C for a,b,C in nexts(S,h,old,P) if (a,b)==(x,y))
    return (S|{x,y},y,hor(x,y),C)

def census(H,W):
    Q=frozenset(product(range(H),range(W)))
    levels=Counter()
    def dfs(S,h,old,P):
        levels[len(S)//2]+=1
        for x,y,C in nexts(S,h,old,P):
            if x in Q and y in Q: dfs(S|{x,y},y,hor(x,y),C)
    for x in Q:
        for y in neighbors(x):
            if y in Q: dfs(frozenset((x,y)),y,hor(x,y),frozenset())
    return dict(sorted(levels.items()))

def norm_replay():
    state=(frozenset(((0,0),(0,1))),(0,1),True,frozenset())
    Q=frozenset(product(range(4),repeat=2))
    for a,b in [((1,1),(1,0)),((2,0),(3,0)),((3,1),(2,1))]:
        opts=nexts(*state)
        inbox=[(x,y) for x,y,_ in opts if x in Q and y in Q]
        assert inbox==[(a,b)],(state,inbox)
        state=move(*state,a,b)
    opts=[(x,y) for x,y,_ in nexts(*state) if x in Q and y in Q]
    assert set(opts)=={((2,2),(1,2)),((2,2),(3,2))}
    for x,y in opts:
        assert not [(a,b) for a,b,_ in nexts(*move(*state,x,y)) if a in Q and b in Q]
    return opts

if __name__=='__main__':
    levels=census(4,4)
    assert 8 not in levels
    print('all-start 4x4 counts',levels,'total',sum(levels.values()))
    print('normalized opening and both branches:',norm_replay(),'PASS')
    # all width-4 table and positive witness, optional stronger companion diagnostics.
    root=(frozenset(((0,0),(0,1))),(0,1),True,frozenset())
    for a,b in [((1,1),(1,0)),((2,0),(3,0)),((3,1),(2,1))]: root=move(*root,a,b)
    T=lambda x: 0<=x[0]<4 and x[1]>=0
    rows={
      'R':[(((2,2),(1,2)),'U'),(((2,2),(3,2)),'L')],
      'U':[(((1,3),(1,4)),'U2')],
      'U2':[(((2,4),(2,3)),'U3'),(((0,4),(0,3)),None)],
      'U3':[(((3,3),(3,4)),None),(((3,3),(3,2)),None)],
      'L':[(((3,3),(3,4)),'L2')],
      'L2':[(((2,4),(2,3)),'L3')],
      'L3':[(((1,3),(1,2)),'LL'),(((1,3),(1,4)),'LR')],
      'LL':[(((0,2),(0,3)),None)],
      'LR':[(((1,5),(0,5)),None)]}
    states={'R':root}
    for label,row in rows.items():
        state=states[label]
        assert {(x,y) for x,y,_ in nexts(*state) if T(x) and T(y)}=={pair for pair,_ in row},label
        for (x,y),succ in row:
            if succ is not None: states[succ]=move(*state,x,y)
    print('all nine half-strip table rows PASS')
    S=(frozenset(((0,0),(1,0))),(1,0),False,frozenset())
    for x,y in [((1,1),(0,1)),((0,2),(0,3)),((1,3),(1,2))]:S=move(*S,x,y)
    assert S[0]==frozenset(product(range(2),range(4)))
    print('2x4 witness PASS')
