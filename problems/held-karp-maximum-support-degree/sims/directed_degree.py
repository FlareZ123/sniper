#!/usr/bin/env python3
"""Exact sharp directed Held-Karp support-degree constructions."""
from math import gcd
from pathlib import Path
import sys
import networkx as nx
sys.path.insert(0,str(Path(__file__).resolve().parents[2] / "pritchard-directed-fibonacci-denominators" / "sims"))
from orient_fiber import rank, cut_rows

def asymmetric(n):
    assert n>=4
    k=n-2; E={}; r=0; B=1; u=list(range(2,n))
    def add(a,b,c):
        assert a!=b and (a,b) not in E and c>0
        E[a,b]=c
    for a,b in zip([B]+u,u+[r]): add(a,b,k-1)
    add(B,r,1)
    for a in u: add(r,a,1); add(a,B,1)
    T=[set(range(1,i+1)) for i in range(2,n)]
    return n,E,k,T,(k,2)

def symmetric(n):
    assert n>=4
    k=n//2; E={}; r=0; D=k
    sizes=([2]*(k-1)+[1]) if n%2==0 else [2]*k
    C=[]; v=1
    for s in sizes: C.append(list(range(v,v+s)));v+=s
    assert v==n
    def add(a,b,c):
        assert a!=b and (a,b) not in E and c>0
        E[a,b]=c
    for i,c in enumerate(C):
        for a,b in zip(c,c[1:]): add(a,b,D-1);add(b,a,1)
        add(c[-1],C[(i+1)%k][0],D-1)
        add(r,c[-1],1);add(c[0],r,1)
    T=[set(c[:j]) for c in C for j in range(2,len(c)+1)]+[set(range(1,n))]
    return n,E,D,T,(k,k)

def verify(n,E,D,T,degs,exhaustive=False):
    H=nx.Graph(); H.add_nodes_from(range(n))
    for (a,b),c in E.items(): H.add_edge(a,b,weight=c+H.get_edge_data(a,b,{}).get('weight',0))
    G=nx.DiGraph(); G.add_nodes_from(range(n)); G.add_weighted_edges_from((a,b,c) for (a,b),c in E.items())
    assert all(G.in_degree(v,weight='weight')==G.out_degree(v,weight='weight')==D for v in G)
    assert (G.out_degree(0),G.in_degree(0))==degs
    assert nx.stoer_wagner(H,weight='weight')[0]==2*D
    assert max(E.values())<D and gcd(D,*E.values())==1
    rows=[[int(a==v) for a,b in E] for v in G]+[[int(b==v) for a,b in E] for v in G]
    rows += [[int(a in S and b not in S) for a,b in E] for S in T]
    assert all(sum(a*b for a,b in zip(row,E.values()))==D for row in rows)
    assert rank(rows)==len(E)
    if exhaustive:
        C=cut_rows(n,list(E)); vals=[sum(a*b for a,b in zip(row,E.values())) for row in C]
        assert min(vals)==D and rank(row for row,s in zip(C,vals) if s==D)==len(E)
    return n,len(E),D,degs

if __name__=='__main__':
    for n in range(4,61):
        print('asym',*verify(*asymmetric(n),n<=12),flush=True)
        print('sym ',*verify(*symmetric(n),n<=12),flush=True)
    print('PASS 114 exact directed sharp constructions; exhaustive cuts through n=12')
