#!/usr/bin/env python3
"""Exact replay of constructive long-core cycle edge-attachment elimination."""
from itertools import combinations
import random


def subsets(X, k):
    return (frozenset(c) for c in combinations(sorted(X), k))


def replay(m, k, groups, inside_edges=()):
    t=sum(map(len,groups)); n=m+t; r=n-k
    assert k>=2 and m>=2*k-1 and r>=2 and t>=k-2
    V=frozenset(range(n)); E=frozenset(range(m,n)); core=V-E
    adj=[set() for _ in V]
    def edge(a,b):
        adj[a].add(b); adj[b].add(a)
    for i, g in enumerate(groups):
        edge(i,(i+1)%m)
        for a in g:
            edge(i,a); edge((i+1)%m,a)
    for a,b in inside_edges: edge(a,b)
    def connected(S):
        if not S:return False
        seen={next(iter(S))}; todo=list(seen)
        while todo:
            for b in adj[todo.pop()] & S - seen:
                seen.add(b); todo.append(b)
        return seen==S
    good=set(F for F in subsets(V,k) if connected(V-F))
    # Index good faces by all subsets up to k, to check exact free intersections.
    covered=set()
    def add(F):
        good.add(F)
        for i in range(k+1): covered.update(subsets(F,i))
    for F in list(good):add(F)
    initial=len(good); steps=0; multi=0
    def step(U):
        nonlocal steps,multi
        B=[F for F in subsets(U,k) if F not in good]
        if not B:return
        A=frozenset.intersection(*B)
        assert A not in covered, (m,k,groups,U,B,A)
        steps+=1; multi+=len(B)>1
        for F in B:add(F)
    def lexfill(base,W,p, order=None):
        if order is None:order=sorted(W)
        assert p>=0
        for T in combinations(order,p+1):step(base|frozenset(T))
    j=k-2
    for d in range(1,m//2+1):
        for a,b in combinations(range(m),2):
            if min(b-a,m-b+a)!=d:continue
            ends=frozenset((a,b))
            arcs=[]
            if b-a==d:arcs.append(tuple((a+i)%m for i in range(d+1)))
            if m-b+a==d:arcs.append(tuple((b+i)%m for i in range(d+1)))
            for arc in arcs:
                W=E|frozenset(arc[1:-1])
                if d>=k:
                    lexfill(ends,W,j,sorted(E)+sorted(W-E))
                    continue
                M=frozenset(arc[1:-1])|frozenset(x for v in arc[:-1] for x in groups[v])
                Oset=W-M
                for l in range(1,len(M)+1):
                    p=len(M)-l; o=j-p
                    if not 0<=o<=len(Oset):continue
                    for O in subsets(Oset,o):lexfill(ends|O,M,p)
                assert all(ends|J in good for J in subsets(W,j))
    def short(I):
        return any(I<=frozenset((a+i)%m for i in range(m//2+1)) for a in range(m))
    for s in range(3,k+1):
        for I in subsets(core,s):
            if not short(I):lexfill(I,E,k-s)
    from math import comb
    assert len(good)==comb(n,k),(m,k,t,len(good),comb(n,k))
    return initial,steps,multi


def main():
    rng=random.Random(20261204)
    totals=[0,0,0,0]
    for k in range(2,6):
        for m in range(2*k-1,2*k+3):
            for t in range(k-2,k+2):
                for rep in range(3):
                    if m+t-k<2:continue
                    groups=[[] for _ in range(m)]
                    for v in range(m,m+t):groups[rng.randrange(m)].append(v)
                    edges=[(a,b) for g in groups for a,b in combinations(g,2) if rng.random()<.5]
                    initial,steps,multi=replay(m,k,groups,edges)
                    totals[0]+=1;totals[1]+=initial;totals[2]+=steps;totals[3]+=multi
        print('k',k,'cumulative',totals,flush=True)
    for m in (11,12,13):
        k=6;t=4
        groups=[[] for _ in range(m)]
        for i in range(t):groups[2*i%m].append(m+i)
        initial,steps,multi=replay(m,k,groups)
        print(m,k,t, (initial,steps,multi),flush=True)
        totals[0]+=1;totals[1]+=initial;totals[2]+=steps;totals[3]+=multi
    print('PASS instances/initial_good/steps/multi_steps:', *totals)
    assert totals == [192,15624,147938,47327]
if __name__=='__main__':main()
