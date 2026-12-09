"""Explicit counterexample and sharpness families; networkx >=3."""
import sys
from pathlib import Path
import networkx as nx
sys.path.insert(0,str(Path(__file__).resolve().parents[2] / "wowii-348-total-domination-boundary" / "sims"))
from sharp_total_domination import total_domination

def new(g,parent=None):
    v=len(g);g.add_node(v)
    if parent is not None:g.add_edge(parent,v)
    return v

def motif351(g,r,D):
    s=new(g,r);D.add(s);new(g,s);v=new(g,s);t=new(g,v)
    for _ in range(2):
        a=new(g,t);D.add(a);new(g,a);z=new(g,a);D.add(z)
        for _ in range(2):
            p=new(g,z);D.add(p);new(g,p)

def example351(m,extra=False):
    assert m>=3 or m==2 and extra
    g=nx.Graph();r=new(g);D={r}
    for _ in range(m):motif351(g,r,D)
    if extra:
        s=new(g,r);D.add(s);new(g,s);new(g,s)
    return g,D

def motif354(g,r,D):
    t=new(g,r)
    for _ in range(2):
        v=new(g,t);s=new(g,v);D.add(s);new(g,s)
        p=new(g,s);D.add(p);new(g,p)

def example354(m1,m2):
    assert m1>=1 and m2>=1
    g=nx.Graph();r=new(g);q=new(g,r);D={r,q}
    for m,h in ((m1,r),(m2,q)):
        for _ in range(m):motif354(g,h,D)
        if m==1:new(g,h)
    return g,D

def counts(g,D):
    assert nx.is_tree(g) and all(set(g[v])&D for v in g)
    d=dict(g.degree());L={v for v in g if d[v]==1};S={u for v in L for u in g[v]}
    Q={v for v in g if d[v]==2};H={u for v in Q for u in g[v]}
    nc=lambda x:nx.number_connected_components(g.subgraph(x))
    return len(g),total_domination(g),nc(S|L),nc(H|Q),nc(H),len(nx.center(g))

if __name__=='__main__':
    assert counts(*example351(2,True))==(40,20,15,6,16,1)
    assert counts(*example354(1,2))==(36,14,7,3,15,2)
    for m in range(3,30):
        n,s,a,b,h,c=counts(*example351(m));assert (n,s,a,b)==(18*m+1,9*m+1,7*m,3*m)
    for m in range(2,30):
        n,s,a,b,h,c=counts(*example354(m,m));assert (n,s,h,c)==(22*m+2,8*m+2,10*m,2)
    print('both minimal witnesses and 55 repeating families PASS')
