"""Reproduce rooted seed and attachment checks (requires networkx)."""
import itertools as it
import networkx as nx

def width3(G):
    if not G:
        return []
    for v in G:
        if G.degree(v) <= 3:
            H=G.copy()
            H.add_edges_from(it.combinations(H[v],2))
            H.remove_node(v)
            order=width3(H)
            if order is not None:
                return [v]+order
    return None

def subdiv(edges):
    G=nx.Graph()
    j=0
    for u,v,w in edges:
        p=u
        for _ in range(w-1):
            z=('s',j)
            j+=1
            G.add_edge(p,z)
            p=z
        G.add_edge(p,v)
    return G

def attach(T,j):
    p,b,c=T
    u,a,d,v,w=[('H',j,x) for x in 'uadvw']
    return [(u,p),(u,a),(u,d),(a,c),(a,v),(v,b),(d,b),(d,w),(w,c)]

def girth_at_least5(G):
    # A cycle of length 3 or 4 is detected by adjacent common neighbors,
    # or by two common neighbors of a distinct pair.
    for a,b in it.combinations(G,2):
        c=len(set(G[a]) & set(G[b]))
        if c>=2 or (G.has_edge(a,b) and c):
            return False
    return True

seeds=[]
G=nx.star_graph(3)
seeds.append((G,[1,2,3]))
G=subdiv([(0,1,w) for w in (2,3,3)])
seeds.append((G,list(G[0])))
G=subdiv([(a,b,1 if (a,b) in [(0,1),(2,3)] else 2) for a,b in it.combinations(range(4),2)])
seeds.append((G,list(G[0])))
G=subdiv([(a,b,2 if b-3==a else 1) for a in range(3) for b in range(3,6)]+[(0,1,3)])
seeds.append((G,[0,1,2]))
H=nx.Graph(attach([0,1,2],0))
assert all(nx.shortest_path_length(H,a,b)==3 for a,b in it.combinations([0,1,2],2))
H.add_edges_from(it.combinations([0,1,2],2))
assert width3(H) is not None
for G,T in seeds:
    n0,m0=len(G),G.number_of_edges()
    Q=G.copy()
    Q.add_edges_from(it.combinations(T,2))
    assert width3(Q) is not None
    for j in range(10):
        n,m=len(G),G.number_of_edges()
        assert (n,m)==(n0+5*j,m0+9*j)
        assert m==(9*n-21)//5
        assert girth_at_least5(G)
        assert all(not G.has_edge(a,b) for a,b in it.combinations(T,2))
        G.add_edges_from(attach(T,j))
    print(n0,m0,"10 generations pass")
