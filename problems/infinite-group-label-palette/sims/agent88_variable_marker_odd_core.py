#!/usr/bin/env python3
"""Diagnostic for Agent88's common-marker obstruction and odd core lift.
The unbounded claims follow from the analytic proof, not sampling.
"""
from collections import Counter, deque
from itertools import product
from math import gcd
from random import Random

def primitive(p,q):
    return gcd(*(abs(a-b) for a,b in zip(p,q)))==1

def construct(adj, marker, degree):
    n=len(adj)
    selected={}
    roots=set()
    unseen=set(range(n))
    # BFS spanning forest; for cyclic components find any non-tree edge,
    # reconstruct its fundamental cycle, then BFS outward from the cycle.
    while unseen:
        u=min(unseen)
        parent={u:-1}; todo=deque([u]); non_tree=None
        while todo:
            v=todo.popleft()
            for w in adj[v]:
                if w not in parent:
                    parent[w]=v; todo.append(w)
                elif parent[v]!=w and parent[w]!=v:
                    non_tree=(v,w)
        unseen.difference_update(parent)
        if non_tree is None:
            roots.add(u)
            for v,w in parent.items():
                if w!=-1: selected[tuple(sorted((v,w)))]=v
            continue
        v,w=non_tree
        a=[]; t=v
        while t!=-1: a.append(t); t=parent[t]
        b=[]; t=w
        while t not in a: b.append(t); t=parent[t]
        cycle=a[:a.index(t)+1]+b[::-1]
        assert len(cycle)>=3
        for v,w in zip(cycle,cycle[1:]+cycle[:1]):
            selected[tuple(sorted((v,w)))]=v
        seen=set(cycle); todo=deque(cycle)
        while todo:
            v=todo.popleft()
            for w in adj[v]:
                if w not in seen:
                    seen.add(w); todo.append(w)
                    selected[tuple(sorted((v,w)))]=w
    edges={}
    for v in range(n):
        for w in adj[v]:
            if v<w:
                assert marker[v]!=marker[w]
                key=(v,w)
                edges[key]=marker[selected[key]] if key in selected else 3-marker[v]-marker[w]
    target=[]; counts=[[0,0,0] for _ in range(n)]
    for (v,w),c in edges.items():
        counts[v][c]+=1; counts[w][c]+=1
    nv=n
    for v in range(n):
        d=degree[v]; m=marker[v]
        assert d%2==1 and d>=2*len(adj[v])+5
        z=(4 if d%4==1 else -2) if v not in roots else (-2 if d%4==1 else 4)
        p=[0,0,0]; p[m]=1; p[(m+1)%3]=(d-1+z)//2; p[(m-1)%3]=(d-1-z)//2
        target.append(p)
        for c in range(3):
            assert p[c]>=counts[v][c]
            for _ in range(p[c]-counts[v][c]):
                edges[(v,nv)]=c; nv+=1
    actual=[[0,0,0] for _ in range(nv)]
    for (v,w),c in edges.items():
        actual[v][c]+=1; actual[w][c]+=1
    assert actual[:n]==target
    assert all(primitive(actual[v],actual[w]) for v,w in edges)
    return len(edges)

def main():
    # Exhaustively check the elementary local obstruction for these ranges.
    checks=0
    for B,Z,r in product(range(5),range(5),range(5)):
        for d in range(1,45,2):
            if d<=B+Z+2*r: continue
            for a in range(min(B,d)+1):
                for b in range(d-a+1):
                    c=d-a-b
                    if abs(b-c)>Z: continue
                    assert min(b,c)>r
                    if a%2==0:
                        assert (a%2,b%2,c%2) in [(0,1,0),(0,0,1)]
                    else:
                        assert (a%2,b%2,c%2) in [(1,0,0),(1,1,1)]
                    checks+=1
    rng=Random(8821); graphs=edges=0
    for n in range(1,81):
        for rep in range(20):
            marker=[rng.randrange(3) for _ in range(n)]
            adj=[set() for _ in range(n)]
            prob=rng.choice([.03,.1,.3,.8])
            for v in range(n):
                for w in range(v):
                    if marker[v]!=marker[w] and rng.random()<prob:
                        adj[v].add(w); adj[w].add(v)
            deg=[2*len(a)+5+2*rng.randrange(9) for a in adj]
            edges+=construct(adj,marker,deg); graphs+=1
    print(f"PASS obstruction={checks} graphs={graphs} literal_edges={edges}")
if __name__=="__main__": main()
