#!/usr/bin/env python3
"""Exact verification of the extremal odd/even Held-Karp support-degree families."""
from math import gcd
from pathlib import Path
import sys
import networkx as nx
sys.path.insert(0,str(Path(__file__).resolve().parents[2] / "pritchard-directed-fibonacci-denominators" / "sims"))
from orient_fiber import fib_graph, rank

def odd_graph(t):
    assert t >= 3
    D=t-1; n=2*t+1; E={}
    def a(i): return 2*i-1
    def b(i): return 2*i
    def add(u,v,c):
        e=tuple(sorted((u,v)))
        assert u!=v and c>0 and e not in E
        E[e]=c
    for i in range(1,t+1):
        add(a(i),b(i),D); add(0,a(i),1)
    add(0,b(t),D-1)
    add(b(1),b(2),1); add(a(1),a(2),D-1)
    add(b(1),a(3),D-1); add(b(2),b(3),1)
    for i in range(4,t+1):
        add(b(i-1),a(i),D-1); add(b(2),b(i),1)
    assert len(E)==4*t-1
    T=[{i} for i in range(1,n)] + [{a(i),b(i)} for i in range(1,t+1)] + [set(range(1,2*i+1)) for i in range(2,t+1)]
    assert len(T)==len(E)
    return n,E,D,T

def verify(n,E,D,T,exhaustive=False):
    G=nx.Graph(); G.add_nodes_from(range(n)); G.add_weighted_edges_from((u,v,c) for (u,v),c in E.items())
    assert G.degree(0)==(n+1)//2
    assert max(dict(G.degree()).values())==(n+1)//2
    assert all(G.degree(v,weight='weight')==2*D for v in G)
    assert nx.stoer_wagner(G,weight='weight')[0]==2*D
    rows=[[int((u in S)!=(v in S)) for u,v in E] for S in T]
    assert all(sum(a*b for a,b in zip(row,E.values()))==2*D for row in rows)
    assert rank(rows)==len(E)
    assert all(c<=D for c in E.values())
    assert gcd(D,*E.values())==1
    if exhaustive:
        assert min(sum(c for (u,v),c in E.items() if bool((2*mask)>>u&1)!=bool((2*mask)>>v&1))
                   for mask in range(1,1<<(n-1))) == 2*D
    return n,len(E),D,G.degree(0)

if __name__=='__main__':
    for t in range(3,41):
        n,E,D=fib_graph(t)
        T=[{i} for i in range(n)]+[{2*i,2*i+1} for i in range(t)]+[set(range(2*i)) for i in range(2,t-1)]
        print('even',*verify(n,E,D,T,t<=8),flush=True)
        print('odd ',*verify(*odd_graph(t),t<=8),flush=True)
    print('PASS 76 exact extremal constructions, exhaustive cuts through n=17')
