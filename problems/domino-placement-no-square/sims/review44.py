#!/usr/bin/env python3
"""Independent integer-lattice simulator. Previous-turn-only completion memory."""
from collections import Counter
from functools import lru_cache
from itertools import product
import argparse

DIR=((1,0),(-1,0),(0,1),(0,-1))
def nbr(x): return tuple((x[0]+a,x[1]+b) for a,b in DIR)
def block(p):
    r,c=p
    return frozenset(((r,c),(r+1,c),(r,c+1),(r+1,c+1)))
def newly(S,x,y):
    T=S|{x,y}
    # Independent full occupied-set definition, not an incident-square rule.
    return frozenset(p for p in T if block(p)<=T and not block(p)<=S)
def horizontal(x,y): return x[0]==y[0]
def moves(S,h,old_hor,P):
    complete=[]; quiet=[]
    for x in nbr(h):
        if x in S: continue
        for y in nbr(x):
            if y in S: continue
            C=newly(S,x,y)
            if P and any(not any(p[0]!=q[0] and p[1]!=q[1] for q in P) for p in C): continue
            if C: complete.append((x,y,C))
            elif horizontal(x,y)!=old_hor: quiet.append((x,y,C))
    return tuple(complete or quiet)

def opening():
    S=frozenset({(0,0),(0,1)})
    h=(0,1); ori=True; P=frozenset()
    for pair in [((1,1),(1,0)),((2,0),(3,0)),((3,1),(2,1))]:
        M=tuple((x,y) for x,y,C in moves(S,h,ori,P) if min(*x,*y)>=0)
        assert M==(pair,), (M,pair)
        x,y=pair; P=newly(S,x,y); S=S|{x,y}; h=y; ori=horizontal(x,y)
    return S,h,ori,P

def strip_table():
    def advance(st,m):
        S,h,o,P=st; x,y=m
        assert any((x,y)==(a,b) for a,b,C in moves(*st))
        return S|{x,y},y,horizontal(x,y),newly(S,x,y)
    R=opening(); U=advance(R,((2,2),(1,2))); L=advance(R,((2,2),(3,2)))
    U2=advance(U,((1,3),(1,4))); U3=advance(U2,((2,4),(2,3)))
    L2=advance(L,((3,3),(3,4))); L3=advance(L2,((2,4),(2,3)))
    LL=advance(L3,((1,3),(1,2))); LR=advance(L3,((1,3),(1,4)))
    expected={
      'R':{((2,2),(1,2)),((2,2),(3,2))},
      'U':{((1,3),(1,4))},
      'U2':{((2,4),(2,3)),((0,4),(0,3))},
      'U3':{((3,3),(3,4)),((3,3),(3,2))},
      'L':{((3,3),(3,4))},
      'L2':{((2,4),(2,3))},
      'L3':{((1,3),(1,2)),((1,3),(1,4))},
      'LL':{((0,2),(0,3))},
      'LR':{((1,5),(0,5))}}
    for name in expected:
        state=locals()[name]
        got={(x,y) for x,y,C in moves(*state) if all(0<=r<4 and c>=0 for r,c in (x,y))}
        assert got==expected[name], (name,got,expected[name])
    # Positive exact rectangle, not using any board filter.
    seq=[((0,0),(1,0)),((1,1),(0,1)),((0,2),(0,3)),((1,3),(1,2))]
    x,y=seq[0]; S=frozenset({x,y}); h=y; o=horizontal(x,y); P=frozenset()
    for x,y in seq[1:]:
        assert any((x,y)==(a,b) for a,b,_ in moves(S,h,o,P))
        P=newly(S,x,y); S=S|{x,y}; h=y; o=horizontal(x,y)
    assert S==frozenset(product(range(2),range(4)))
    print('opening, 9 exact strip rows and positive 2x4 witness PASS')

def residual_ok(Q,S,h):
    R=Q-S
    if not R: return True
    # Suffix starts next to h and includes every R cell. Any residual
    # degree-one vertex must be first or last, and the two ends have opposite colors.
    starts=R.intersection(nbr(h))
    if not starts: return False
    todo=[next(iter(R))]; seen=set(todo)
    while todo:
        for v in nbr(todo.pop()):
            if v in R and v not in seen: seen.add(v); todo.append(v)
    if len(seen)!=len(R): return False
    leaves=[v for v in R if sum(u in R for u in nbr(v))<=1]
    if len(leaves)>2: return False
    for v in leaves:
        # Last vertex has same parity as the current highlight.
        if sum(v)%2 != sum(h)%2 and v not in starts: return False
    if len(leaves)==2 and sum(leaves[0])%2==sum(leaves[1])%2: return False
    return True

def search(Q,prune=False,limit=None):
    Q=frozenset(Q); count=Counter(); failed=set(); longest=0
    def rec(S,h,o,P,path):
        nonlocal longest
        count['nodes']+=1; longest=max(longest,len(S))
        if limit is not None and count['nodes']>limit: raise RuntimeError('node cap')
        if S==Q: return path
        key=(S,h,o,P)
        if key in failed: return
        if prune and not residual_ok(Q,S,h): count['pruned']+=1; failed.add(key); return
        for x,y,C in moves(S,h,o,P):
            if x in Q and y in Q:
                res=rec(S|{x,y},y,horizontal(x,y),C,path+[(x,y)])
                if res: return res
        failed.add(key)
    for x in sorted(Q):
        for y in nbr(x):
            if y in Q:
                out=rec(frozenset({x,y}),y,horizontal(x,y),frozenset(),[(x,y)])
                if out: return out,count,longest
    return None,count,longest

def main():
    p=argparse.ArgumentParser();p.add_argument('--near',type=int,default=0);p.add_argument('--rect',type=int,default=0);p.add_argument('--maxnodes',type=int,default=1000000);a=p.parse_args()
    strip_table()
    for h in range(1,a.rect+1):
        for w in range(h,a.rect+1):
            if h*w%2: continue
            path,nodes,longest=search(set(product(range(h),range(w))),prune=True,limit=a.maxnodes)
            assert bool(path)==((h,w) in {(1,2),(2,2),(2,4)}), (h,w,path)
            print('rect',h,w,nodes,longest, 'YES' if path else 'NO')
    for h in range(3,a.near+1,2):
        for w in range(h,a.near+1,2):
            Q=set(product(range(h),range(w)))-{(0,0)}
            path,nodes,longest=search(Q,prune=True,limit=a.maxnodes)
            print('one corner missing',h,w,nodes,longest,'YES' if path else 'NO',path or '',flush=True)
if __name__=='__main__': main()
