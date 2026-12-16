"""Independent graph and forcing checks; all-order proof in review manuscript."""
import networkx as nx

def graph(L):
    n=2*L
    G=nx.Graph(); G.add_nodes_from(range(n+12))
    G.add_edges_from((j,(j+d)%n) for j in range(n) for d in (1,2))
    for i,t in enumerate((0,L)):
        o=n+6*i
        G.remove_edge(t,t+1)
        G.add_edges_from((o+x,o+y) for x in range(6) for y in range(x+1,6) if x//2!=y//2 and (x,y)!=(0,2))
        G.add_edges_from(((t,o),(t+1,o+2)))
    return G

def check_trace(G,B,steps):
    B=set(B)
    for u,v in steps:
        assert u in B and set(G[u])-B=={v}, (u,v,B)
        B.add(v)
    assert len(B)==len(G)

def data(L):
    n=2*L; G=graph(L)
    seed9=[0,1,2,3,n+3,n+4,n+6,n+9,n+10]
    tr9=[(j-2,j) for j in range(4,L+2)]+[(n+6,n+11),(n+9,n+7),(n+7,n+8)]+[(j-2,j) for j in range(L+2,n)]+[(0,n),(1,n+2),(n,n+5),(n+3,n+1)]
    check_trace(G,seed9,tr9)
    assert all(set(G[u])&set(seed9) for u in seed9)
    if L%2==0:
        B=list(range(0,L+1,2))+[n,n+3,n+4,n+6,n+9,n+10]
        tr=[(n,n+5),(n+3,n+1),(n+1,n+2),(n+2,1)]
        inner=[(j-1,j) for j in range(3,L,2)]
    else:
        B=list(range(1,L+1,2))+[2,n+2,n+1,n+4,n+6,n+9,n+10]
        tr=[(n+2,n+5),(n+1,n+3),(n+3,n),(n,0)]
        inner=[(j-1,j) for j in range(4,L,2)]
        C=set(range(1,L+1,2))|{0,L+1}|set(range(n,n+12))
        assert C!=set(G) and all(len(set(G[u])-C)!=1 for u in C)
    tr+= [(n+6,n+11),(n+9,n+7),(n+7,n+8),(n+8,L+1)]+inner+[(1,n-1),(0,n-2)]+[(j+2,j) for j in range(n-3,L+1,-1)]
    assert len(B)==len(set(B))==L//2+7+L%2 and nx.is_connected(G.subgraph(B))
    check_trace(G,B,tr)
    for o in (n,n+6):
        for F in ({o+4,o+5},{o+1,o+3,o+4},{o+1,o+3,o+5}):
            assert all(len(set(G[u])&F)!=1 for u in set(G)-F)
    assert all(d==4 for _,d in G.degree())
    assert nx.check_planarity(G)[0] and nx.is_biconnected(G)
    assert all(len(c)<=3 for c in nx.find_cliques(G))
    return len(B)
if __name__=='__main__':
    for L in range(4,201): data(L)
    print('PASS L=4..200: graph class, forts, odd stalled superset, nine-seed and connected witnesses')
