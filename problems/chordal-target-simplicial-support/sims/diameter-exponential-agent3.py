"""Integer pointwise diagnostics, not the proof. Requires NetworkX 3.x."""
from fractions import Fraction
from itertools import combinations
import random
import networkx as nx

def ri(rng,n,L,span):
    ints=[(a:=rng.randrange(L),min(L,a+rng.randrange(1,span+1))) for _ in range(n)]
    g=nx.Graph()
    g.add_nodes_from(range(n))
    g.add_edges_from((i,j) for i in range(n) for j in range(i)
                     if max(ints[i][0],ints[j][0])<=min(ints[i][1],ints[j][1]))
    return g

def rand_chordal(rng,n):
    g=nx.Graph()
    g.add_node(0)
    for i in range(1,n):
        v=rng.randrange(i)
        ns=list(g[v])
        rng.shuffle(ns)
        q=[v]
        for w in ns:
            if all(g.has_edge(w,u) for u in q) and rng.random()<.7:
                q.append(w)
        g.add_edges_from((i,w) for w in q)
    return g

def check_graph(g):
    if not nx.is_connected(g) or not nx.is_chordal(g):
        return (0,0,0)
    d=dict(nx.all_pairs_shortest_path_length(g))
    h=max(max(row.values()) for row in d.values())
    if h<2:
        return (0,0,0)
    S=[s for s in g if all(g.has_edge(a,b) for a,b in combinations(g[s],2))]
    a,b=next((a,b) for a,b in combinations(S,2) if d[a][b]==h)
    cnts=[1,0,0]
    for x in set(g)-set(S):
        p=max(d[x].values())
        assert p==max(d[x][s] for s in S)
        if p<=h-3:
            assert all(2**d[a][w]+2**d[b][w]>=2*2**d[x][w] for w in g)
            cnts[1]+=1
        if len(S)!=2 or h<4:
            continue
        s,t=sorted(S,key=lambda v:d[x][v],reverse=True)
        q=d[x][t]
        m=2**p
        if q>=3 or p<=h//2:
            alpha=Fraction(1,2)
            c=Fraction(1)
        elif p==h:
            alpha=Fraction(3*m,m*m+3*m-4)
            c=Fraction(m+1,m+4)
        elif p==h-1:
            alpha=Fraction(2*m,(m+4)*(m-2))
            c=Fraction(m+2,m+4)
        elif p==h-2:
            u,v=next((u,v) for u,v in combinations(g[x],2) if not g.has_edge(u,v))
            T=nx.minimum_node_cut(g,u,v)
            assert x in T and all(g.has_edge(a,b) for a,b in combinations(T,2))
            if min(d[t][z] for z in T)==2:
                alpha=Fraction(1,2)
                c=Fraction(1)
            else:
                assert min(d[s][z] for z in T)==p
                alpha=Fraction(m,m*m+m-4)
                c=Fraction(m*m-2,m*m+m-4)
        else:
            raise AssertionError((h,p,q))
        assert c>=Fraction(2**h+4,2**h+8), (h,p,q,alpha,c)
        assert all(alpha*2**d[s][w]+(1-alpha)*2**d[t][w]>=c*2**d[x][w] for w in g)
        cnts[2]+=1
    return tuple(cnts)

def main():
    counts=[0,0,0]
    for g in nx.graph_atlas_g():
        if not len(g):
            continue
        for i,c in enumerate(check_graph(g)):
            counts[i]+=c
    rng=random.Random(301)
    for it in range(3000):
        g=rand_chordal(rng,rng.randrange(9,31)) if it%2 else ri(rng,rng.randrange(10,25),rng.randrange(12,30),rng.randrange(4,10))
        for i,c in enumerate(check_graph(g)):
            counts[i]+=c
    print("graphs, near-center certificates, two-simplicial certificates:",counts,"PASS")
    assert counts==[2725,471,469]
if __name__=="__main__":
    main()
