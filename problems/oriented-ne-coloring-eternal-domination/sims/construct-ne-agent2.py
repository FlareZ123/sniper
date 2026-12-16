#!/usr/bin/env python3
"""Exact construction for every k>=4 with kr+2 guards.
Uses only elementary degree-2 bipartite completion, no search/solver.
"""
from collections import Counter
from itertools import combinations
import sys

def construct(k,r,w):
    assert k>=4 and 0<w<=r and (k-1)*w>=(k-2)*r
    h=(k-1)*w-(k-2)*r
    p=2*(k-2)*r-2*w
    m=r+w+p
    C=lambda i,x:i*m+x
    W=lambda i,x:i*m+r+x
    O=lambda i,x:i*m+r+w+x
    def adjacent(i,j):return (i-j)%k in (1,k-1)
    out=[set() for _ in range(k*m)]
    und=[set() for _ in out]
    def add(u,v):
        assert u//m!=v//m and v not in und[u],(u,v)
        out[u].add(v);und[u].add(v);und[v].add(u)
    cblock={};wblock={}
    for j in range(k):
        a=b=0
        for i in range(k):
            if i==j:continue
            c=r-w if adjacent(i,j) else 2*r
            q=w-h if adjacent(i,j) else 2*w
            cblock[i,j]=[O(j,x) for x in range(a,a+c)];a+=c
            wblock[i,j]=[O(j,x) for x in range(b,b+q)];b+=q
        assert a==b==p
    cyc=[]
    for x in range(r):
        for i in range(k):cyc.append(C(i,x))
    for u,v in zip(cyc,cyc[1:]+cyc[:1]):add(u,v)
    for i in range(k):
        j=(i+1)%k
        for x in range(w):
            add(C(i,x),W(j,x))
            add(W(i,x),C(j,x))
        for x in range(h):add(W(i,x),W(j,x))
    for i in range(k):
        for j in range(k):
            if i==j:continue
            cs=[C(i,x) for x in range(w,r)] if adjacent(i,j) else [C(i,x) for x in range(r) for _ in range(2)]
            ws=[W(i,x) for x in range(h,w)] if adjacent(i,j) else [W(i,x) for x in range(w) for _ in range(2)]
            assert len(cs)==len(cblock[i,j]) and len(ws)==len(wblock[i,j])
            for u,v in zip(cs,cblock[i,j]):add(u,v)
            for u,v in zip(ws,wblock[i,j]):add(v,u)
    for i,j in combinations(range(k),2):
        A=[];B=[]
        for x in range(p):
            u=O(i,x);v=O(j,x)
            A.extend([u]*(2-sum(y//m==j for y in und[u])))
            B.extend([v]*(2-sum(y//m==i for y in und[v])))
        assert len(A)==len(B) and (len(A)==0 or len(A)>=3)
        mult=Counter(zip(A,B))
        while any(n>1 for n in mult.values()):
            (u,v)=next(e for e,n in mult.items() if n>1)
            (a,b)=next(e for e in mult if e[0]!=u and e[1]!=v)
            for e in [(u,v),(a,b)]:
                mult[e]-=1
                if not mult[e]:del mult[e]
            assert (u,b) not in mult and (a,v) not in mult
            mult[u,b]=mult[a,v]=1
        for u,v in mult:add(u,v)
    core=set(cyc);gate={W(i,x) for i in range(k) for x in range(w)}
    ordinary=set(range(k*m))-core-gate
    for u in range(k*m):
        assert Counter(v//m for v in und[u])=={j:2 for j in range(k) if j!=u//m}
    incoming=[set() for _ in out]
    for u in range(k*m):
        for v in out[u]:incoming[v].add(u)
    for u in gate|ordinary:assert incoming[u]&core
    for u in gate:assert out[u]&core
    for u in ordinary:assert out[u]&gate
    return m,cyc,gate,out,incoming

def check_responses(m,cyc,gate,out,incoming):
    core=set(cyc);ext=set(range(len(out)))-core
    n=len(cyc);pos={x:i for i,x in enumerate(cyc)}
    tested=0
    for g,v in combinations(sorted(ext),2):
        if g not in gate and v not in gate:continue
        if g not in gate:g,v=v,g
        start=core|{g,v}
        for u in ext-{g,v}:
            if v not in gate and u in gate and u in out[v]:
                moves={x:x for x in start};moves[v]=u
            else:
                w=v if v in gate else min(out[v]&gate)
                assert w!=u
                r=min(out[g]&core);q=min(incoming[u]&core)
                moves={x:x for x in start};moves[g]=r;moves[v]=w
                i=pos[r]
                while cyc[i]!=q:
                    moves[cyc[i]]=cyc[(i+1)%n];i=(i+1)%n
                moves[q]=u
            end=set(moves.values())
            assert len(end)==len(start) and core<=end and u in end and end&gate
            assert all(x==y or y in out[x] for x,y in moves.items())
            tested+=1
    return tested

if __name__=='__main__':
    for k in range(4,17):
        r,w={4:(9,6),5:(3,3),6:(2,2)}.get(k,(1,1))
        m,cyc,gate,out,inc=construct(k,r,w)
        assert len(cyc)+2<m
        tests=check_responses(m,cyc,gate,out,inc) if '--responses' in sys.argv and k<=5 else 0
        print(k,r,w,len(out),m,len(cyc)+2,tests)
