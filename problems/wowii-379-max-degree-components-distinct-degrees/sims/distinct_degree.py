"""Exact WOWII 379 envelope and sharp construction."""
import sys,math,networkx as nx
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[2] / "wowii-348-total-domination-boundary" / "sims"))
from sharp_total_domination import total_domination

def qmax(k):
    assert k>=1
    return 0 if k==1 else (1+math.isqrt(8*k-15))//2

def envelope(k):return k+2+qmax(k)

def parameters(g):
    deg=dict(g.degree());maxd=max(deg.values());m=nx.number_connected_components(g.subgraph([v for v in g if deg[v]==maxd]));s=total_domination(g)
    return s-m,len(set(deg.values()))

def extremal(k):
    q=qmax(k)
    if k==1:return nx.Graph([(0,1),(0,2),(0,3),(1,4)])
    if k==2:g=nx.path_graph(2)
    else:
        seq=list(range(2,q+1));L=2+sum(j-2 for j in seq)
        seq+= [1]*L
        g=nx.from_prufer_sequence([i for i,d in enumerate(seq) for _ in range(d-1)])
        while len(g)<k:
            u,v=next(iter(g.edges));w=len(g);g.remove_edge(u,v);g.add_edges_from([(u,w),(w,v)])
    assert len(g)==k and set(dict(g.degree()).values())==set(range(1,q+1))
    def new(parent):
        v=len(g);g.add_edge(parent,v);return v
    Delta=q+k+2
    for i in range(k):
        w=new(i);m=new(w);target=q+2+i
        for _ in range(target-2):new(w)
        for _ in range(Delta-1):new(m)
    return g

if __name__=='__main__':
    N=int(sys.argv[1]) if len(sys.argv)>1 else 17
    count=0
    for n in range(3,N+1):
        for g in nx.nonisomorphic_trees(n):
            k,d=parameters(g);assert d<=envelope(k),(n,k,d);count+=1
    for k in range(1,151):
        g=extremal(k);assert nx.is_tree(g) and parameters(g)==(k,envelope(k)),(k,parameters(g))
    print(count,'trees and 150 sharp families PASS')
