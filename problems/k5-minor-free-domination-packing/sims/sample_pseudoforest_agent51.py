"""Exact small-instance regression for the sharp Bernoulli pseudoforest bound.
Run: python3 sample_pseudoforest.py (requires networkx).
"""
from fractions import Fraction as F
import random
import networkx as nx


def alpha_table(g):
    n=len(g); adj=[0]*n
    for u,v in g.edges:
        adj[u]|=1<<v; adj[v]|=1<<u
    ans=[0]*(1<<n)
    for mask in range(1,1<<n):
        x=mask&-mask; i=x.bit_length()-1
        ans[mask]=max(ans[mask^x],1+ans[(mask^x)&~adj[i]])
    return ans


def check(g, probs):
    g=nx.convert_node_labels_to_integers(g)
    assert nx.number_of_selfloops(g)==0 and not any(nx.triangles(g).values())
    assert all(g.subgraph(c).number_of_edges()<=len(c) for c in nx.connected_components(g))
    n=len(g); tab=alpha_table(g)
    by_size=[0]*(n+1)
    for m,a in enumerate(tab):by_size[m.bit_count()]+=a
    for p in probs:
        q=1-p
        expectation=sum(v*p**k*q**(n-k) for k,v in enumerate(by_size))
        f=p/(1+p)-p**5*(1/(1+p)-F(2,5))
        assert expectation>=n*f,(g.edges,p,expectation,n*f)
        if n and all(len(c)==5 and all(g.degree(x)==2 for x in c) for c in nx.connected_components(g)):
            assert expectation==n*f
        if nx.is_bipartite(g):assert expectation>=n*p/(1+p)
    return len(probs)


def main():
    probs=[F(1,10),F(3,50),F(1,4),F(1,2),F(3,4),F(1)]
    a=b=0
    for g in nx.graph_atlas_g():
        if not len(g) or any(nx.triangles(g).values()):continue
        if any(g.subgraph(c).number_of_edges()>len(c) for c in nx.connected_components(g)):continue
        a+=check(g,probs)
    rng=random.Random(511163)
    for _ in range(250):
        n=rng.randrange(5,13); l=rng.randrange(4,n+1)
        g=nx.cycle_graph(l)
        for v in range(l,n):g.add_edge(v,rng.randrange(v))
        b+=check(g,probs)
    for l in range(4,13):b+=check(nx.cycle_graph(l),probs)
    print(f'PASS: {a} exact atlas graph/probability cases, {b} attached/pure-cycle graph/probability cases')

if __name__=='__main__':main()
