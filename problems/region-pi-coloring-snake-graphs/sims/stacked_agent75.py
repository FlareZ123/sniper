#!/usr/bin/env python3
"""Exact d=3,4,5 constructions, uniform approximation and finite-state exact test.
See stacked-agent75.md; relies on NetworkX for small diagnostics and edge pairing.
"""
from collections import defaultdict
from itertools import combinations
from math import comb
import networkx as nx
from check_region_pi_agent75 import pair_edges_even as pair_edges, debruijn, valid
from tree_approx_agent75 import ceil_root


def k_endpoint(n):
    k=2
    while comb(k,2)<2*n:k+=1
    return k


def small_exact(n,d):
    assert n>=1 and d in (3,4,5)
    if d==3 and n==1:return [(1,2,3)]
    if d==4 and n==1:return [(1,2,3,4)]
    if d==3:
        k=max(4,ceil_root(4*n,2));G=nx.complete_graph(range(1,k+1))
        matching=[(i,i+1) for i in range(1,k,2)]
        G.remove_edges_from(matching)
        words=[(a,0,c) for a,c in matching]
        words.extend((a,b,c) for a,b,c in pair_edges(G))
        assert len(words)==k*k//4
        return words[:n]
    k=k_endpoint(n)
    if d==5 and n==1:return [(2,1,2,3,2)]
    if d==5 and n==2:return [(1,3,1,4,1),(2,3,2,4,2)]
    G=nx.complete_graph(range(1,k+1))
    if G.number_of_edges()%2:G.remove_edge(1,2)
    triples=pair_edges(G)
    if d==4:return [(a,b,c,b) for a,b,c in triples[:n]]
    groups={}
    for i,(a,b,c) in enumerate(triples):groups.setdefault(b,i)
    assert len(groups)>=3
    take=list(groups.values())[:3]
    take.extend(i for i in range(len(triples)) if i not in take)
    return [(b,a,b,c,b) for i in take[:n] for a,b,c in [triples[i]]]


def uniform(n,d):
    assert n>=1 and d>=6
    r=d-4;q=max(2,ceil_root(n,2),ceil_root(n*r,3))
    w=debruijn(q);segments=[tuple(('X',i%4,w[i]) for i in range(j*r,(j+1)*r)) for j in range(n)]
    def assign(end):
        groups=defaultdict(list)
        for i,s in enumerate(segments):groups[s[:2] if end=='left' else s[-2:]].append(i)
        inner=[None]*n;outer=[None]*n;offset=0;counts=[0]*q
        for members in groups.values():
            assert len(members)<=q
            for i in members:
                x=offset%q;offset+=1
                inner[i]=(end,'inner',x);outer[i]=(end,'outer',counts[x]);counts[x]+=1
        assert max(counts)<=q
        return outer,inner
    A,B=assign('left');D,C=assign('right')
    return [(A[i],B[i],*segments[i],C[i],D[i]) for i in range(n)],q


def graph_color(words):
    G=nx.Graph();G.add_node(0);c={0:0}
    for word in words:
        seq=list(range(len(G),len(G)+len(word)));G.add_edges_from(zip([0]+seq,seq+[0]));c.update(zip(seq,word))
    return G,c


def exact_feasible(n,d,k):
    """Boolean transfer-matrix semiring, direct sparse iteration for small budgets.
    State (used signature mask, endpoints mask). This is exponential in k,
    polynomial in n,d for fixed k; the proof also gives binary matrix powering.
    """
    sigs={s:i for i,s in enumerate(frozenset(s) for j in (2,3) for s in combinations(range(k+1),j))}
    if n*d>len(sigs):return False
    st={(0,a,0,1<<(a-1)) for a in range(1,k+1)}
    for step in range(d):
        nxt=set()
        for a,b,S,E in st:
            cs=(0,) if step==d-1 else range(k+1)
            if step==d-1 and b==0:continue
            for c in cs:
                if c==b:continue
                bit=1<<sigs[frozenset((a,b,c))]
                if S&bit:continue
                nxt.add((b,c,S|bit,E|(1<<(b-1) if step==d-1 else 0)))
        st=nxt
        if not st:return False
    pets={(S,E) for a,b,S,E in st};states={(0,0)}
    for _ in range(n):
        states={(S|T,E|F) for S,E in states for T,F in pets if not S&T}
        if not states:return False
    for S,E in states:
        hub=frozenset([0]+[a for a in range(1,k+1) if E>>(a-1)&1])
        if hub not in sigs or not (S>>sigs[hub]&1):return True
    return False


def check():
    cases=0
    for d in (3,4,5):
        for n in range(1,501):
            words=small_exact(n,d);G,c=graph_color(words);assert valid(G,c),(n,d,words)
            h=(4 if n==1 else 1+max(4,ceil_root(4*n,2))) if d==3 else (5 if d==4 and n==1 else k_endpoint(n)+1)
            assert len(set(c.values()))<=h;cases+=1
    print('exact formula constructions:',cases)
    cases=0
    for n in (1,2,3,5,10,31,100,300):
        for d in (6,7,8,10,17,50,100):
            words,q=uniform(n,d);G,c=graph_color(words);assert valid(G,c),(n,d);assert len(set(c.values()))<=8*q+1;cases+=1
    print('uniform palette constructions:',cases)
    cases=0
    for d in range(3,9):
        for n in (1,2):
            for k in (2,3,4):
                b=exact_feasible(n,d,k)
                if d in (3,4,5):
                    h=(4 if n==1 else 1+max(4,ceil_root(4*n,2))) if d==3 else (5 if d==4 and n==1 else k_endpoint(n)+1)
                    assert b==(k+1>=h),(n,d,k,b,h)
                cases+=1
    print('small transfer-state diagnostics:',cases)
if __name__=='__main__':check()
