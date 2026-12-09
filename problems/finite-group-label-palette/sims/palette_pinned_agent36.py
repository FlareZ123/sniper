"""Agent 36: exact signed pinning certificate. Requires networkx."""
import networkx as nx
from collections import Counter
from itertools import combinations

def edge(u, v):
    return tuple(sorted((u, v)))

def example():
    G = nx.Graph()
    G.add_nodes_from(range(34))
    rows = [[0,4,5,7],[1,2,6],[6,7],[2,3,4,5],[0,6],[1,3],[2,3,4,6]]
    for i, js in enumerate(rows):
        G.add_edges_from((2*i+k,16+2*j+l) for j in js for k in range(2) for l in range(2))
        G.add_edges_from((2*i+k,32+i%2) for k in range(2))
    for j in range(8):
        G.add_edges_from((14+j%2,16+2*j+k) for k in range(2))
    G.add_edges_from([(14,32),(15,33)])
    return G

SUPPORT = {(6,20),(7,20),(10,18),(11,18),(12,21),(13,23),(15,22)}
RED = {
 (0,16),(0,17),(0,24),(0,25),(0,30),(1,24),(1,25),(1,31),
 (2,18),(2,20),(2,28),(2,33),(3,18),(3,21),(3,29),(3,33),
 (4,30),(5,32),(6,20),(6,21),(6,22),(6,23),(6,33),
 (7,20),(7,21),(7,26),(7,27),(7,33),(8,16),(9,17),(9,29),(9,32),
 (10,18),(10,19),(10,22),(11,18),(11,19),(11,33),
 (12,21),(12,22),(12,25),(12,28),(12,32),(13,21),(13,23),(13,24),(13,28),(13,29),
 (14,28),(14,29),(14,32),(15,22),(15,23),(15,26),(15,27),(15,31)}

def factor(B, g, f):
    """Exact (g,f)-parity factor using a perfect matching gadget."""
    T = nx.Graph()
    for u,v in B.edges():
        T.add_edge(("i",u,v),("i",v,u))
    for v in B:
        inc = [("i",v,u) for u in B[v]]
        mandatory = [("m",v,i) for i in range(B.degree(v)-f[v])]
        optional = [("o",v,i) for i in range(f[v]-g[v])]
        T.add_nodes_from(mandatory+optional)
        T.add_edges_from((a,b) for a in inc for b in mandatory+optional)
        T.add_edges_from(combinations(optional,2))
    M = nx.max_weight_matching(T, maxcardinality=True)
    if 2*len(M)!=len(T):
        return None
    red = {edge(a[1],b[1]) for a,b in M if a[0]==b[0]=="i"}
    for v in B:
        r=sum(v in e for e in red)
        assert g[v]<=r<=f[v] and (r-g[v])%2==0
    return red

def verify(G,red):
    assert red <= {edge(*e) for e in G.edges()}
    W={v:(G.degree(v)+2*sum(v in e for e in red))%8 for v in G}
    assert all(W[u]!=W[v] for u,v in G.edges())
    return W

def main():
    G=example()
    assert len(G)==34 and G.number_of_edges()==116
    assert Counter(dict(G.degree()).values())=={5:14,7:9,9:11}
    assert all(G.degree(v)%2 for v in G)
    assert all(u<16<=v for u,v in G.edges())
    assert sum(G.degree(v)//2 for v in G)==99
    J=nx.Graph()
    J.add_nodes_from(G)
    J.add_edges_from((u,v) for u,v in G.edges() if G.degree(u)%4==G.degree(v)%4)
    assert sorted(map(len,nx.connected_components(J)))==[1,1,1,1,5,25]
    assert set(J[22])==set()
    N={v:set(G[v]) for v in G}
    assert all(any(w!=v and N[w]<=N[v] for w in G) for v in G)
    for v in G:
        remainder=set(G)-{v}-N[v]
        assert len(remainder)>1 and not nx.is_connected(G.subgraph(remainder))
    C=G.copy()
    C.remove_edges_from([(14,32),(15,33)])
    assert nx.is_connected(C)
    c={v:int(v<16) for v in G}
    assert sum(c.values())%2==0
    c[22]^=1
    D=[(u,v) for u,v in G.edges() if c[u]==c[v]]
    P={v for e in D for v in e}
    assert P=={6,7,10,11,12,13,15,22} and len(D)==7
    assert all((G.degree(u)-G.degree(v))%4==2 for u,v in D)
    assert all(c[v]==1 and sum(v in e for e in SUPPORT)==1 for v in P)
    assert SUPPORT<=RED
    B=G.copy()
    B.remove_edges_from(SUPPORT)
    assert nx.edge_connectivity(G)==5 and nx.edge_connectivity(B)==3
    assert nx.is_connected(B) and not list(nx.bridges(B))
    g={}; f={}
    for v in B:
        b=B.degree(v)
        q=(c[v]-G.degree(v)//2-sum(v in e for e in SUPPORT))%2
        if v in P:
            assert b%2==0 and b//2%2==q
            g[v]=f[v]=b//2
        else:
            opts=[r for r in range(b+1) if r%2==q]
            g[v]=max(r for r in opts if 2*r<=b)
            f[v]=min(r for r in opts if 2*r>=b)
    red=factor(B,g,f)
    assert red is not None
    verify(G,red|SUPPORT)
    verify(G,RED)
    assert all((G.degree(v)+2*sum(v in e for e in RED))==2*G.degree(v)+1 for v in P)
    print("PASS: 34 vertices, 116 edges, 7 support edges, residual edge connectivity 3; literal and constructed witnesses")

if __name__=="__main__":
    main()
