"""Finite corroboration, not a premise of the analytic classification."""
import math
import itertools
import networkx as nx

def score(G):
    R=nx.Graph()
    R.add_nodes_from(G)
    R.add_edges_from((x,y) for x,y in G.edges if not (set(G[x])&set(G[y])))
    t=sum(nx.triangles(G).values())//3
    q=G.number_of_edges()-R.number_of_edges()
    o=sum(R.subgraph(c).number_of_edges()%2 for c in nx.connected_components(R))
    return G.number_of_edges()+q-2*t-o

def book(a,b):
    G=nx.complete_bipartite_graph(a,b)
    G.add_edges_from((i,i+1) for i in range(0,a-1,2))
    return G

def choices(n):
    if n%4!=1:
        a=min(range(2,n,2),key=lambda a:abs(2*a-(n+1)))
        return [book(a,n-a)]
    out=[book((n-1)//2,(n+1)//2),
         book((n+3)//2,(n-3)//2),
         book((n+1)//2,(n-1)//2)]
    if n==5:
        for H in (nx.path_graph(4),nx.cycle_graph(4)):
            H.add_edges_from((4,i) for i in range(4))
            out.append(H)
    if n==9:
        out.append(nx.cartesian_product(nx.complete_graph(3),nx.complete_graph(3)))
    return out

def matching_count(a):
    return math.factorial(a)//(2**(a//2)*math.factorial(a//2))

def labelled_graph_count(G):
    # Direct automorphism enumeration at small orders.
    a=sum(1 for _ in nx.algorithms.isomorphism.GraphMatcher(G,G).isomorphisms_iter())
    return math.factorial(len(G))//a

atlas=nx.graph_atlas_g()
for n,expected,expected_labelled in [(3,1,1),(4,1,6),(5,5,130),(6,1,45),(7,1,105)]:
    extremal=[G for G in atlas if len(G)==n and score(G)==2*((n+1)**2//8)]
    C=choices(n)
    assert len(extremal)==len(C)==expected
    assert all(sum(nx.is_isomorphic(G,H) for H in C)==1 for G in extremal)
    total=0
    for G in extremal:
        nontri=sum(not(set(G[x])&set(G[y])) for x,y in G.edges)
        total+=labelled_graph_count(G)*matching_count(nontri)
    assert total==expected_labelled
    print(n,len(extremal),total)
for n in range(3,51):
    assert all(score(G)==2*((n+1)**2//8) for G in choices(n))
print("Explicit constructions through n=50: PASS")
