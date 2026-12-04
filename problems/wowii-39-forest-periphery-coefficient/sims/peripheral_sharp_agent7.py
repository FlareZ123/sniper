"""Independent exact regression for the diameter threshold and affine-block construction.
Run with Python 3 and networkx. The general theorems use analytic proofs.
"""
from itertools import combinations
from fractions import Fraction
from math import isqrt
import networkx as nx


def prime(q):
    return q >= 2 and all(q % d for d in range(2, isqrt(q)+1))


def blocks(t):
    q = max(2, isqrt(t))
    while q*q < t or not prime(q):
        q += 1
    pts = [(i//q,i%q) for i in range(t)]
    transforms = (lambda x,y:(x,y), lambda x,y:(x,(y+x*x)%q),
                  lambda x,y:((x+y*y)%q,y))
    B = []
    for tr in transforms:
        d = {}
        for i,(x,y) in enumerate(pts):
            x,y = tr(x,y)
            d.setdefault(('v',x),set()).add(i)
            for m in range(q):
                d.setdefault((m,(y-m*x)%q),set()).add(i)
        B.extend(b for b in d.values() if len(b)>=2)
    return q,B


def check_blocks(t):
    q,B=blocks(t)
    assert all(2<=len(b)<=q for b in B)
    mask=[sum(1<<i for i in b) for b in B]
    for T in range(1,1<<t):
        k=T.bit_count()
        if k>=2:
            assert sum((b&T).bit_count()>=2 for b in mask)>=k-1, (t,T)
    return len(B)


def forest_order(G):
    n=len(G)
    V=list(G)
    for k in range(n,0,-1):
        if any(nx.is_forest(G.subgraph(S)) for S in combinations(V,k)):
            return k
    raise AssertionError


def peripheral(G):
    dist=dict(nx.all_pairs_shortest_path_length(G))
    D=max(max(row.values()) for row in dist.values())
    B=[v for v,row in dist.items() if max(row.values())==D]
    A=Fraction(sum(sum(dist[b].values()) for b in B),len(B)*(len(G)-1))
    return dist,D,B,A


def check_threshold(G):
    dist,D,B,A=peripheral(G)
    if D<4:
        return False
    f=forest_order(G)
    if f>D+3:
        return False
    H=nx.Graph(); H.add_nodes_from(B)
    H.add_edges_from((u,v) for u,v in combinations(B,2) if dist[u][v]==D)
    h=dict(H.degree()); p=len(B); n=len(G)
    L={v:sum(max(0,D-1-dist[v][w]) for w in G if w!=v) for v in B}
    for u in B:
        X=list(H[u]); k=len(X)
        K=nx.Graph(); K.add_nodes_from(X)
        K.add_edges_from((v,w) for v,w in combinations(X,2) if dist[v][w]>=D-1)
        for v in X:
            F=list(K[v])
            if len(F)>=3:
                assert all(G.has_edge(a,b) for a,b in combinations(F,2))
        assert sum(L[v] for v in X)>=k*(k+(D-1)*(D-2)//2-3)
    assert sum(h[v]*L[v] for v in B)>=sum(v*v for v in h.values())
    assert A<=D-1+Fraction(p-1,4*(n-1))
    assert A<=D-Fraction(3,4)
    return True


def check_examples():
    count=0
    for G in nx.graph_atlas_g():
        if len(G)>1 and nx.is_connected(G):
            count+=check_threshold(G)
    # Add clique paths with 0,1,2 additional pendants; diametral length D=4..6.
    extra=0
    for D in (4,5,6):
        for a,b in ((2,2),(2,3),(3,2)):
            sizes=[a]+[1]*(D-2)+[b,1]
            layers=[];v=0;G=nx.Graph()
            for s in sizes:
                layer=list(range(v,v+s));v+=s;layers.append(layer)
                G.add_nodes_from(layer);G.add_edges_from(combinations(layer,2))
            for A,B in zip(layers,layers[1:]):G.add_edges_from((x,y) for x in A for y in B)
            for r in range(3):
                if r: G.add_edge(v,layers[-2][0]);v+=1
                extra+=check_threshold(G)
    return count,extra


if __name__=='__main__':
    print('block certificate counts:', [(t,check_blocks(t)) for t in range(2,15)])
    print('threshold cases atlas, layered:',check_examples())
