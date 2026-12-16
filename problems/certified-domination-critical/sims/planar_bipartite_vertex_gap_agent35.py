"""Direct MILP corroboration for the planar bipartite V-stable family."""
from extremal_stable_gap_agent35 import base,optimum
import networkx as nx

def family(m,k=None):
    if k is None:k=2*m
    G=base(k)
    for j in range(m):
        x=('x',j)
        for i in range(2):
            u,v,p,q=[(z,j,i) for z in ('u','v','p','q')]
            G.add_edges_from([(x,u),(x,v),(p,u),(p,v),(q,v),('a',p),('b',q)])
    return G,k+m+2,k+3*m

if __name__=='__main__':
    total=0
    for m in range(2,6):
        for k in (2*m,2*m+1):
            G,g,c=family(m,k)
            assert nx.is_connected(G) and nx.is_bipartite(G) and nx.check_planarity(G)[0]
            assert optimum(G,False)==g and optimum(G)==c,(m,k,g,c)
            for v in G:
                H=G.copy();H.remove_node(v)
                actual=optimum(H)
                assert actual==c,(m,k,v,c,actual)
                total+=1
            print(m,k,len(G),g,c,'PASS',flush=True)
    print('8 graphs;',total,'vertex deletions PASS')
