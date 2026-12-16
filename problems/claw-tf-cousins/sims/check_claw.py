"""Finite sanity checks for the analytic claw-cover classification.
Requires networkx. Run: python check_claw.py
"""
import networkx as nx

def claw(n):
    G=nx.Graph()
    G.add_edges_from((i,(i+1)%(6*n)) for i in range(6*n))
    for i in range(n):
        for j in range(3):
            l=6*n+i+j*n
            G.add_edges_from([(l,i+j*n),(l,i+(j+3)*n),(l,9*n+i)])
    return G

def reflect(n,v):
    if v<6*n: return (-v)%(6*n)
    if v<9*n: return 6*n+(-(v-6*n))%(3*n)
    return 9*n+(-(v-9*n))%n

def shift(n,v,k):
    if v<6*n: return (v+k)%(6*n)
    if v<9*n: return 6*n+(v-6*n+k)%(3*n)
    return 9*n+(v-9*n+k)%n

def twist(G,p):
    H=nx.Graph(); H.add_nodes_from(G)
    for a,b in G.edges:
        H.add_edge(a,p(b)); H.add_edge(b,p(a))
    assert nx.number_of_selfloops(H)==0
    assert all(d==3 for _,d in H.degree())
    return H

def cover(G):
    D=nx.Graph(); D.add_nodes_from((v,s) for v in G for s in (0,1))
    for a,b in G.edges:
        D.add_edge((a,0),(b,1)); D.add_edge((a,1),(b,0))
    return D

def six_vertices(D):
    out=set()
    for v in D:
        def rec(path):
            if len(path)==6:
                if D.has_edge(path[-1],v): out.update(path)
                return
            for w in D[path[-1]]:
                if w not in path: rec(path+[w])
        rec([v])
    return out

for n in (3,5,7,9):
    G=claw(n); D=cover(G)
    R=twist(G,lambda v:reflect(n,v))
    A=twist(G,lambda v:shift(n,v,3*n))
    assert nx.is_connected(D)
    assert set(D)-six_vertices(D)=={(i,s) for i in range(9*n,10*n) for s in (0,1)}
    for H,p in [(R,lambda v:reflect(n,v)),(A,lambda v:shift(n,v,3*n))]:
        DH=cover(H)
        mapped={frozenset(((u,0),(p(v),1))) for u,v in G.edges}
        mapped|={frozenset(((v,0),(p(u),1))) for u,v in G.edges}
        assert mapped=={frozenset(e) for e in DH.edges}
    for H in (G,R,A):
        assert nx.is_connected(H) and not nx.is_bipartite(H)
        assert len({frozenset(H[v]) for v in H})==len(H)
    print(n,'cover edge certificates, center recognition and nontriviality passed')
