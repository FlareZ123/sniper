#!/usr/bin/env python3
"""Exact rational regression for the C4-free random-priority theorem."""
from fractions import Fraction as F
from itertools import permutations, combinations
from random import Random
from math import factorial


def probability(rivals):
    # integrate 1-product(1-x**r) on [0,1]
    poly = [1]
    for r in rivals:
        out = poly + [0]*r
        for i,c in enumerate(poly):
            out[i+r] -= c
        poly = out
    return 1-sum((F(c,i+1) for i,c in enumerate(poly)),F(0))


def potential(adj, remaining, dominated, kept):
    return kept + sum((probability([len(adj[u])-1 for u in adj[v]-dominated])
                       for v in remaining), F(0))


def count_order(adj, order):
    dominated = set(); kept = 0
    for v in order:
        if adj[v]-dominated:
            kept += 1
            dominated |= adj[v]
    return kept


def greedy(adj):
    remaining=set(range(len(adj))); dominated=set(); kept=0; order=[]
    bound=potential(adj,remaining,dominated,kept)
    while remaining:
        val,v=max((potential(adj,remaining-{v},dominated|adj[v],
                             kept+bool(adj[v]-dominated)),v) for v in remaining)
        assert val >= bound
        bound=val
        remaining.remove(v); kept+=bool(adj[v]-dominated); dominated|=adj[v]; order.append(v)
    assert kept==count_order(adj,order)==bound
    return kept


def graph(n, edges):
    adj=[set() for _ in range(n)]
    for u,v in edges: adj[u].add(v); adj[v].add(u)
    return adj


def c4free(adj):
    return all(len(adj[u]&adj[v])<=1 for u,v in combinations(range(len(adj)),2))


def check(adj, exhaustive):
    n=len(adj); exp=potential(adj,set(range(n)),set(),0)
    assert greedy(adj)>=exp
    if exhaustive:
        assert F(sum(count_order(adj,p) for p in permutations(range(n))),factorial(n))==exp
    if len(set(map(len,adj)))==1:
        d=len(adj[0]); prod=F(1)
        if d>=2:
            a=F(1,d-1)
            for j in range(1,d+1): prod*=F(j)/(j+a)
            assert exp==n*(1-prod)


def main():
    exact=0; other=0; rng=Random(20261201)
    for n in range(1,6):
        edges=list(combinations(range(n),2))
        for mask in range(1<<len(edges)):
            adj=graph(n,[e for j,e in enumerate(edges) if mask>>j&1])
            if c4free(adj): check(adj,True); exact+=1
    for n in (6,7,8,12,16,24):
        for rep in range(35):
            adj=graph(n,[]); edges=list(combinations(range(n),2)); rng.shuffle(edges)
            for u,v in edges:
                if rng.randrange(3)==0:
                    adj[u].add(v); adj[v].add(u)
                    if not c4free(adj): adj[u].remove(v); adj[v].remove(u)
            check(adj,n<=7); exact+=n<=7; other+=n>7
    # Regular examples, including degree 1, all cycles through length 20 and Heawood.
    for n in range(3,21):
        if n==4: continue
        check(graph(n,[(i,(i+1)%n) for i in range(n)]),n<=7)
        exact+=n<=7;other+=n>7
    heawood=graph(14,[(i,7+(i+j)%7) for i in range(7) for j in (0,1,3)])
    assert c4free(heawood);check(heawood,False);other+=1
    print(f'{exact} exact all-permutation expectation checks; {other} additional exact conditional-expectation checks; all pass')

if __name__=='__main__': main()
