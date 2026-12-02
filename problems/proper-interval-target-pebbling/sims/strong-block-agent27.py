#!/usr/bin/env python3
"""Exact fractional signed-gain dual closure and integral rounding bracket."""
from fractions import Fraction
from itertools import product
from random import Random
import networkx as nx
import runpy
from pathlib import Path

def fraction_gain(G,s,r,q=2):
    n=len(G);L=n-1;scale=q**L
    H=nx.DiGraph();source=('source',);sink=('sink',);H.add_nodes_from([source,sink]);weights={}
    for v in G:
        for j in range(-L,L+1):
            w=-s[v]*(q**(j+L)-(q**(j+L-1) if j>-L else 0))
            weights[v,j]=w
    M=1+sum(abs(w) for w in weights.values())
    for (v,j),w in weights.items():
        H.add_node((v,j))
        if w>0:H.add_edge(source,(v,j),capacity=w)
        elif w<0:H.add_edge((v,j),sink,capacity=-w)
        if j>-L:H.add_edge((v,j),(v,j-1),capacity=M)
    for u,v in G.edges():
        for j in range(-L,L+1):
            H.add_edge((u,j),(v,max(-L,j-1)),capacity=M)
            H.add_edge((v,j),(u,max(-L,j-1)),capacity=M)
    # Sum parallel capacities if root-anchor arc coincides with weight edge.
    def add(u,v):H.add_edge(u,v,capacity=M+H.get_edge_data(u,v,{}).get('capacity',0))
    add(source,(r,0))
    for j in range(1,L+1):add((r,j),sink)
    cut,(A,B)=nx.minimum_cut(H,source,sink,capacity='capacity',flow_func=nx.algorithms.flow.edmonds_karp)
    assert cut<M
    y={v:Fraction(q**(max(j for j in range(-L,L+1) if (v,j) in A)+L),scale) for v in G}
    assert y[r]==1 and all(y[u]<=q*y[v] and y[v]<=q*y[u] for u,v in G.edges())
    f=Fraction(cut-sum(max(0,w) for w in weights.values()),scale)
    assert f==sum(s[v]*y[v] for v in G)
    R=sum(G.degree(v)*q**nx.shortest_path_length(G,r,v) for v in G)
    return f,R

def exhaustive(G,s,r,q):
    L=len(G)-1;vs=[v for v in G if v!=r];best=None
    for a in product(range(-L,L+1),repeat=len(vs)):
        j={r:0,**dict(zip(vs,a))}
        if any(abs(j[u]-j[v])>1 for u,v in G.edges()):continue
        f=sum(s[v]*Fraction(q)**j[v] for v in G)
        if best is None or f<best:best=f
    return best

def tree_gain(G,s,r,q):
    def dfs(v,p):
        b=s[v]
        for w in G[v]:
            if w==p:continue
            z=dfs(w,v);b+=z//q if z>=0 else q*z
        return b
    return dfs(r,None)

def check():
    rng=Random(271631);count=0
    for G in nx.graph_atlas_g():
        if len(G)<1 or len(G)>4 or not nx.is_connected(G):continue
        for _ in range(30):
            s=[rng.randrange(-5,6) for v in G];r=rng.choice(list(G));q=rng.randrange(2,5)
            f,R=fraction_gain(G,s,r,q);assert f==exhaustive(G,s,r,q)
            count+=1
    print('exact closure vs label enumeration',count,'PASS')
    cm=runpy.run_path(str(Path(__file__).with_name('cycle-gain-agent27.py')))
    for n in range(3,10):
        for _ in range(30):
            s=[rng.randrange(-20,21) for v in range(n)];q=rng.randrange(2,6)
            G=nx.cycle_graph(n);f,R=fraction_gain(G,s,0,q);g=cm['gain'](s,q)[0];assert f-R<=g<=f,(G,s,q,f,R,g)
            G=nx.path_graph(n);f,R=fraction_gain(G,s,0,q);g=tree_gain(G,s,0,q);assert f-R<=g<=f
    print('420 exact cycle/tree gain bracket comparisons PASS')
if __name__=='__main__':check()
