"""Exact small-graph checks for A129's threshold-three extension. Python 3 + networkx."""
import itertools as it
import networkx as nx
from math import comb


def counts(g):
    p = sum(nx.bipartite.color(g).values())
    q = len(g)-p
    independent = sum(all(not (s >> u & 1 and s >> v & 1) for u, v in g.edges)
                      for s in range(1 << len(g)))
    w = 2*independent-(1 << p)-(1 << q)
    edges = list(nx.bfs_edges(g, 0))
    N = C = 0
    for signs in it.product((-1, 1), repeat=len(edges)):
        h = [0]*len(g)
        for (u,v), s in zip(edges, signs):
            h[v] = h[u]+s
        if all(abs(h[u]-h[v]) == 1 for u,v in g.edges):
            N += 1
            C += max(h)-min(h) <= 3
    assert C == w
    return C,N


def block_class(g):
    for vs in nx.biconnected_components(g):
        b=g.subgraph(vs)
        if len(vs)==2 or all(d==2 for _,d in b.degree()):
            continue
        co=nx.bipartite.color(b)
        p=sum(co.values());q=len(b)-p
        if any(b.degree(u)==(q if co[u] else p) and b.degree(v)==(q if co[v] else p) for u,v in b.edges):
            continue
        if b.number_of_edges()-len(b)+1==2:
            continue
        return False
    return True


def main():
    graphs=edges=covered=0
    for g in nx.graph_atlas_g():
        if len(g)<2 or not nx.is_connected(g) or not nx.is_bipartite(g): continue
        graphs+=1
        c,n=counts(g)
        pc,pn=counts(nx.path_graph(len(g)))
        if block_class(g):
            assert c*pn>=pc*n
            covered+=1
        co=nx.bipartite.color(g)
        for u,v in it.combinations(g,2):
            if co[u]!=co[v] and not g.has_edge(u,v):
                h=g.copy();h.add_edge(u,v)
                c1,n1=counts(h)
                assert 4*c1>=3*c
                edges+=1
    for ell in range(3,201):
        assert 8*comb(ell,ell//2)<=3*2**ell
    print(f'{graphs} connected bipartite atlas graphs; {edges} single-edge checks; {covered} covered graphs; ear bounds through 200')


if __name__=='__main__':main()
