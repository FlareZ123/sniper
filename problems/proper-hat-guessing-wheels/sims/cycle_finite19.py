#!/usr/bin/env python3
"""Finite proper 5-colour cycle exclusion, with a normalized balanced edge."""
from itertools import product,combinations
from cycle_interior19 import CNF,Q,EDGES,PAIRS,cross,groups,flags,terminal,initial
import argparse
class Cyclic(CNF):
    def X(self,i,a,c,b):return super().X(i%self.N,a,c,b)

def closed(C,m,rot=0):
    # Reachability implications through every rule, from every starting pair.
    for a,b in EDGES:
        start={(b,a):C.AND([])}
        prev=start
        for i in range(m):
            nxt=C.rel()
            for (z,u),v in prev.items():
                for c in Q:
                    if c!=z:C.add(-v,C.G(i+rot,1,u,c,z),nxt[c,z])
            prev=nxt
        C.add(-prev[b,a])

def balanced(C,m,A,B):
    # Edge 0,1. A safe colors at 1's next vertex; B safe colors at 0's previous.
    inds=list(range(2,m-1));R={i:C.rel() for i in inds};S={i:C.rel() for i in inds};yes=C.AND([])
    for (c,u),v in R[2].items():
        if u not in A:C.add(-v)
        else:C.eq(v,-C.G(2,1,1,c,u))
    for (c,u),v in S[m-2].items():
        if u not in B:C.add(-v)
        else:C.eq(v,-C.G(m-1,-1,0,c,u))
    C.add(C.special(2,1,1,A));C.add(C.special(m-1,-1,0,B))
    KR={i:C.balanced(R[i],yes) for i in inds[1:]};KS={i:C.balanced(S[i],yes) for i in inds[:-1]}
    for i in inds:
        for c,u in EDGES:C.add(-R[i][c,u],-S[i][u,c])
        if i in KR and i in KS:
            for E in PAIRS:C.eq(KR[i][E],KS[i][E])
    C.add(KS[2][tuple(sorted(set(Q)-A))]);C.add(KR[m-2][tuple(sorted(set(Q)-B))])
    for i in inds[1:]:C.advance(i,1,R[i-1],R[i]);C.advance(i,-1,S[i],S[i-1])
    for i in inds[1:-1]:C.pet(KR[i],KR[i+1]);C.pet(KS[i-1],KS[i])
    for i in range(4,m-2):C.add(cross(C,i))
    for c in B:
        for u in Q:
            if u!=c:C.add(-R[m-2][c,u],C.G(m-1,1,u,0,c))
    for c in A:
        for u in Q:
            if u!=c:C.add(-S[2][c,u],C.G(2,-1,u,1,c))

def build(m,path,norm,K=3,hit=True,repeat=True,depth=3,rots=1):
    assert 8<=m and 2<=K<=m-3
    C=Cyclic(m)
    for i,a,c in product(range(m),Q,Q):
        L=[C.X(i,a,c,b) for b in Q if b not in (a,c)];C.add(*L);C.amo(L)
    if hit:
        for i,b in product(range(m),Q):C.atleast([C.X(i,a,c,b) for a,c in product(Q,repeat=2) if b not in (a,c)],4)
    for i,a,b in product(range(m),Q,Q):
        if a==b:continue
        L=C.col(i,1,b,a);V=C.row(i+1,1,a,b);C.atleast(L+V,2)
        if repeat:C.add(-C.X(i,b,b,a),-C.X(i+1,a,a,b),C.threshold(L,2),C.threshold(V,2))
        for c in Q:
            if c==b:continue
            L=C.col(i-1,1,b,a);V=C.row(i+1,1,b,c);H=C.X(i,a,c,b)
            C.atleast(L+V,2,(H,));C.add(H,C.threshold(L,1),C.threshold(V,2));C.add(H,C.threshold(L,2),C.threshold(V,1))
    x,y={'b0':(1,0),'b1':(1,2),'b2':(2,2),'b3':(2,3)}[norm]
    for a in Q:
        if a!=0:
            v=C.X(0,a,1,0);C.add(v if a==x else -v)
        if a!=1:
            v=C.X(1,0,a,1);C.add(v if a==y else -v)
    balanced(C,m,set(Q)-{1,y},set(Q)-{0,x})
    for j,d,b in product(range(m),(-1,1),Q):
        F=flags(C,j,d,b,groups(C,j,d,b,K))
        if depth:initial(C,j,d,b,F,depth,m)
        terminal(C,j,d,b,F,K)
    for rot in range(rots):closed(C,m,rot)
    C.write(path)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('m',type=int);p.add_argument('out');p.add_argument('norm',choices=['b0','b1','b2','b3']);p.add_argument('--K',type=int,default=3);p.add_argument('--no-hit',action='store_true');p.add_argument('--no-repeat',action='store_true');p.add_argument('--depth',type=int,default=3);p.add_argument('--rots',type=int,default=1);a=p.parse_args();build(a.m,a.out,a.norm,a.K,not a.no_hit,not a.no_repeat,a.depth,a.rots)
