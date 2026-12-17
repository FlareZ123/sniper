#!/usr/bin/env python3
"""Exact 2-lift regression for the two-disjoint-C4 deletion bound."""
from collections import deque
from itertools import combinations

POINTS=[f"p{i}" for i in range(7)]
LINES=[f"l{i}" for i in range(7)]
CORE=["a","c","b","d"]
BASE=POINTS+LINES+CORE
PART=({v:0 for v in POINTS}|{v:1 for v in LINES}|{"a":0,"b":0,"c":1,"d":1})
V1={("l0","p0"),("l1","p4"),("l3","p4"),("l3","p3"),("l3","p6"),
    ("l4","p5"),("l4","p4"),("l5","p5"),("l5","p6"),("l5","p1"),
    ("l6","p2"),("a","l6"),("d","p1")}
WEIGHT={0:12,1:8,2:5,3:4}

def add(A,u,v):
    assert u!=v and v not in A[u]
    A[u].add(v); A[v].add(u)

def base_graph():
    A={v:set() for v in BASE}
    for i in range(7):
        for p in {f"p{i}",f"p{(i+1)%7}",f"p{(i+3)%7}"}: add(A,p,f"l{i}")
    for u,v in [("p0","l6"),("p1","l1")]:
        A[u].remove(v); A[v].remove(u)
    for u,v in [("a","c"),("c","b"),("b","d"),("d","a"),
                ("a","l6"),("b","l1"),("c","p0"),("d","p1")]: add(A,u,v)
    return A

def lift_graph(B):
    A={(v,s):set() for v in B for s in (0,1)}
    for u in B:
        for v in B[u]:
            if u>=v: continue
            e=tuple(sorted((u,v))); z=int(e in V1)
            for s in (0,1): add(A,(u,s),(v,s^z))
    return A

def cycles4(A,side):
    out=[]
    for u,v in combinations(side,2):
        for x,y in combinations(sorted(A[u]&A[v],key=repr),2):
            out.append(frozenset((u,x,v,y)))
    return out

def order4(A,C):
    for s in C:
        ns=[x for x in A[s] if x in C]
        if len(ns)!=2: continue
        o=[s,ns[0]]
        while len(o)<4:
            p,c=o[-2:]; o.append(next(x for x in A[c] if x in C and x!=p))
        if len(set(o))==4 and o[-1] in A[o[0]]: return o
    raise AssertionError("not C4")

def dist(A,L,R):
    R=set(R); q=deque((v,0) for v in L); seen=set(L)
    while q:
        v,d=q.popleft()
        if v in R:return d
        for w in A[v]:
            if w not in seen:seen.add(w);q.append((w,d+1))
    return None

def main():
    B=base_graph()
    assert len(B)==18 and all(len(B[v])==3 for v in B)
    assert len(cycles4(B,[v for v in B if PART[v]==0]))==1
    A=lift_graph(B); side=[(v,s) for v in B if PART[v]==0 for s in (0,1)]
    assert len(A)==36 and all(len(A[v])==3 for v in A)
    assert all((u in side)!=(v in side) for u in A for v in A[u])
    Q=cycles4(A,side); assert len(Q)==2
    q1,q2=map(set,Q); assert q1.isdisjoint(q2) and dist(A,q1,q2)==7
    O=[order4(A,q) for q in (q1,q2)]
    H={v:set(A[v])-(q1|q2) for v in A if v not in q1|q2}
    terminals={"p0","p1","l1","l6"}
    assert all(len(H[v])==(2 if v[0] in terminals else 3) for v in H)
    assert len(cycles4(H,[v for v in H if PART[v[0]]==0]))==0
    weights=[]
    for i in range(4):
        for j in range(4):
            P=[]
            for o,k in zip(O,(i,j)):
                tms=[next(x for x in A[v] if x not in set(o)) for v in o]
                t=tms[(k+2)%4]; P.append({tms[k],t}|H[t])
            U=P[0]|P[1]
            F={v:H[v]-U for v in H if v not in U}
            weights.append(sum(WEIGHT[len(F[v])] for v in F))
    assert weights==[92]*16,weights
    assert 92<=4*(len(H)-4)==96
    print("PASS: 36-vertex cubic bipartite graph; exactly two disjoint C4s")
    print("PASS: cycle distance 7; exterior C4-free with eight degree-two terminals")
    print("PASS: all 16 mixed-state pairs have weight 92 <= 96")

if __name__=="__main__":main()
