"""Exact diagnostics for WOWII 271 and 310 (Python 3, networkx >=3.0)."""
import itertools
from pathlib import Path
import sys
import networkx as nx
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/"wowii-348-total-domination-boundary"/"sims"))
from sharp_total_domination import total_domination as gamma_t

def exact_gamma(G):
    n=len(G)
    assert n>=2 and all(G.degree(v)>0 for v in G)
    nodes=list(G); idx={v:i for i,v in enumerate(nodes)}
    masks=[sum(1<<idx[w] for w in G.neighbors(v)) for v in nodes]
    full=(1<<n)-1
    for s in range(2,n+1):
        for J in itertools.combinations(range(n),s):
            cover=0
            for j in J: cover |= masks[j]
            if cover==full:return s
    raise AssertionError("no total dominating set")

def max_pair_dist(G):
    deg=dict(G.degree()); Delta=max(deg.values())
    M=[v for v in G if deg[v]==Delta]
    return max(nx.shortest_path_length(G,u,v) for u in M for v in M)

def distance_bound(s):
    assert s>=2
    return 2 if s==2 else s+2*(s//2)-1

def max_distance_witness(s):
    if s==2: return nx.cycle_graph(4), {0,1}
    c=s//2
    P=[]; D=set(); G=nx.Graph()
    def add(selected=False):
        v=len(P);P.append(v);G.add_node(v)
        if v:G.add_edge(v-1,v)
        if selected:D.add(v)
    add()
    for i in range(c):
        if i:
            add();add()
        for j in range(2+int(i==0 and s%2==1)):add(True)
    add()
    a,b=1,2
    x,y=P[-2],P[-3]
    coord={v:v for v in P}
    for u,near,far in [(0,a,b),(P[-1],x,y)]:
        for d in [near,near,far]:
            w=len(G);G.add_edges_from([(u,w),(w,d)]);coord[w]=near
    assert len(D)==s and all(set(G[v]) & D for v in G)
    assert all(abs(coord[u]-coord[v])<=1 for u,v in G.edges())
    assert max(dict(G.degree()).values())==4
    assert G.degree(0)==G.degree(P[-1])==4
    assert nx.shortest_path_length(G,0,P[-1])==distance_bound(s)
    assert P[-1]>(s-1)+2*((s-1)//2)-1
    return G,D

def rooted_distance_bound(n,s):
    return n-1 if s==2 else max(3*(s-1),n+s-2)

def transmission_witness(n,s):
    assert s>=3 and n >= (3*s+1)//2
    b=max(0,2*s-1-n)
    a=s-1-2*b
    assert a>=1
    extra=max(0,n-(2*s-1))
    G=nx.Graph();G.add_node(0)
    for L in [2]*a+[3]*b+[1]*extra:
        u=0
        for _ in range(L):
            v=len(G);G.add_edge(u,v);u=v
    assert len(G)==n
    return G

def main():
    count=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<2 or not nx.is_connected(G):continue
        s=exact_gamma(G)
        d=max_pair_dist(G)
        T=min(sum(ds.values()) for _,ds in nx.all_pairs_shortest_path_length(G))
        assert d<=distance_bound(s),(G,d,s)
        assert T>=rooted_distance_bound(n,s),(G,T,s)
        count+=1
    print("atlas connected graphs, order >=2:",count)
    for s in range(2,101):
        G,D=max_distance_witness(s)
        assert max_pair_dist(G)==distance_bound(s)
        if s<=5:assert exact_gamma(G)==s
    print("distance witnesses: s=2..100; 99 cases")
    count=0
    for s in range(3,81):
        for n in range((3*s+1)//2,2*s+6):
            G=transmission_witness(n,s)
            assert gamma_t(G)==s,(n,s,gamma_t(G))
            assert sum(nx.single_source_shortest_path_length(G,0).values())==rooted_distance_bound(n,s)
            count+=1
    print("transmission witnesses:",count)

if __name__=="__main__":main()
