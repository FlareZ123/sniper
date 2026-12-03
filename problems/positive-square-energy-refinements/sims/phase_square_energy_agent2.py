#!/usr/bin/env python3
"""Numerical diagnostics for cut-vertex/odd-cycle phase envelopes; not proof."""
import math
import random
from itertools import combinations
import numpy as np
import networkx as nx

T = np.logspace(-3, 3, 100)
TOL = 1e-8

def spectrum(G):
    return np.linalg.eigvalsh(nx.to_numpy_array(G))

def phase(lams):
    return np.arctan(lams[:,None]/T).sum(axis=0)

def cycle_phase(k):
    return phase(2*np.cos(2*np.pi*np.arange(k)/k))

C = {k: cycle_phase(k) for k in range(3, 40)}

def check(G, bad, good, multipartite=False):
    lams = spectrum(G)
    ph = phase(lams)
    up = sum((C[k] for k in bad), np.zeros_like(T))
    lo = sum((C[k] for k in good), np.zeros_like(T))
    assert np.max(ph-up) <= TOL, (G.edges(),bad,good,np.max(ph-up))
    if not multipartite:
        assert np.min(ph-lo) >= -TOL
    d = G.number_of_edges() - np.dot(lams[lams>0],lams[lams>0])
    assert d <= sum(1/math.cos(math.pi/k)-1 for k in bad)+TOL
    if not multipartite:
        assert d >= -sum(1/math.cos(math.pi/k)-1 for k in good)-TOL
    return d

def add_path(G, u, v, length):
    w = u
    for _ in range(length-1):
        x = len(G)
        G.add_edge(w,x)
        w=x
    G.add_edge(w,v)

def add_theta(G, u, lengths):
    v = len(G)
    G.add_node(v)
    for k in lengths:
        add_path(G,u,v,k)
    return [a+b for a,b in combinations(lengths,2) if (a+b)%2]

def add_cycle(G, u, k):
    # First endpoint u, k-1 new vertices.
    v = len(G)
    G.add_edge(u,v)
    add_path(G,v,u,k-1)
    return [k] if k%2 else []

def add_multipartite(G,u,rng):
    sizes = [rng.randrange(1,5) for _ in range(rng.randrange(2,5))]
    parts = [[u] + list(range(len(G),len(G)+sizes[0]-1))]
    G.add_nodes_from(parts[0])
    for k in sizes[1:]:
        p = list(range(len(G),len(G)+k))
        G.add_nodes_from(p)
        parts.append(p)
    for P,Q in combinations(parts,2):
        G.add_edges_from((x,y) for x in P for y in Q)

def check_theta():
    count=0
    for a in range(1,16):
        for b in range(max(a,2),16):
            for c in range(b,16):
                G=nx.Graph();G.add_node(0)
                cycles=add_theta(G,0,(a,b,c))
                check(G,[k for k in cycles if k%4==1],[k for k in cycles if k%4==3])
                count+=1
    print('theta triples',count,'PASS')

def check_random():
    rng=random.Random(20261203)
    for j in range(2000):
        G=nx.Graph();G.add_node(0);C=[];mp=False
        for _ in range(rng.randrange(1,6)):
            u=rng.randrange(len(G));kind=rng.randrange(4)
            if kind==0:
                C+=add_cycle(G,u,rng.randrange(3,14))
            elif kind==1:
                lens=[rng.randrange(1,11),rng.randrange(2,11),rng.randrange(2,11)]
                C+=add_theta(G,u,lens)
            elif kind==2:
                add_multipartite(G,u,rng);mp=True
            else:
                G.add_edge(u,len(G))
            for _ in range(rng.randrange(4)):
                G.add_edge(rng.randrange(len(G)),len(G))
        check(G,[k for k in C if k%4==1],[k for k in C if k%4==3],mp)
    print('mixed block graphs 2000 PASS')

def check_sharp():
    for r in (2,3,5):
        for k in (0,10,100,1000):
            # k leaves have quotient-equivalent weighted edge sqrt(k).
            G=nx.Graph();G.add_node(0)
            for _ in range(r):
                v=len(G);G.add_edge(0,v);add_cycle(G,v,5)
            A=nx.to_numpy_array(G)
            if k:
                A=np.pad(A,((0,1),(0,1)));A[0,-1]=A[-1,0]=math.sqrt(k)
            l=np.linalg.eigvalsh(A)
            d=G.number_of_edges()+k-np.dot(l[l>0],l[l>0])
            print('r=',r,'k=',k,'m-s+=',round(d,10),'bound=',round(r*(math.sqrt(5)-2),10))

if __name__=='__main__':
    check_theta();check_random();check_sharp()
