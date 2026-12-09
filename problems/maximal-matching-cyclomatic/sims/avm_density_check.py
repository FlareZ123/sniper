import networkx as nx
from avm_tricyclic import counts
from itertools import combinations
import random

def check(G):
    n=len(G);m=G.number_of_edges()
    if n==0:return
    a=tuple(sum(1<<j for j in G[i]) for i in range(n));C=counts(a)
    Q=sum(C.values());S=sum(k*v for k,v in C.items())
    d=n if n%2 else n-1
    assert S*d>=m*Q,(n,list(G.edges()),S,Q)
    if n%2:expected=m==0 or m==n*(n-1)//2
    else:
        F=nx.complement(G);pairwise=all(set(e)&set(f) for e,f in combinations(F.edges(),2))
        expected=m==0 or pairwise or (m==n-1 and max(dict(G.degree()).values())==n-1)
    assert (S*d==m*Q)==expected,(n,list(G.edges()),S,Q,expected)

if __name__=='__main__':
    atlas=[G for G in nx.graph_atlas_g() if len(G)]
    for G in atlas:check(G)
    print('atlas',len(atlas))
    rng=random.Random(243104)
    for i in range(5000):
        n=rng.randrange(2,13);G=nx.gnp_random_graph(n,rng.random(),seed=rng.randrange(2**32));check(G)
    print('random',5000)
