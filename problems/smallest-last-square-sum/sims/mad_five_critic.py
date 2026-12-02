from fractions import Fraction as Q
from random import Random
import networkx as nx

def exact(G):
    n=len(G); G=nx.convert_node_labels_to_integers(G)
    adj=[sum(1<<j for j in G[i]) for i in range(n)]
    m=1<<n; edges=[0]*m; opt=[0]*m; worst=[0]*m
    for s in range(1,m):
        low=s&-s; i=low.bit_length()-1
        edges[s]=edges[s^low]+(adj[i]&s).bit_count()
        if 2*edges[s]>5*s.bit_count(): return None
        vs=[(i,(adj[i]&s).bit_count()) for i in range(n) if s>>i&1]
        d=min(k for i,k in vs)
        opt[s]=min(k*k+opt[s^(1<<i)] for i,k in vs)
        worst[s]=max(k*k+worst[s^(1<<i)] for i,k in vs if k==d)
    return worst[-1],opt[-1]

def main():
    assert Q(73,32)+Q(9,2)>=Q(27,4)
    assert 2*Q(73,32)+2*Q(83,32)==Q(39,4)
    assert 8+3*Q(43,12)==Q(75,4)
    assert Q(3,5)>Q(9,16) and Q(16,5)>1
    assert Q(51,8)-Q(31,5)==Q(7,40)<Q(3,10)
    rng=Random(261202)
    atlas=[G for G in nx.graph_atlas_g() if not any(nx.triangles(G).values())]
    randoms=[nx.bipartite.random_graph(a,b,p,seed=rng.randrange(2**32)) for a,b in [(4,7),(5,7),(6,6),(3,9)] for p in [.25,.5,.75,.9] for _ in range(12)]
    regular=[nx.complete_bipartite_graph(5,5)]
    for t in (6,7):
        for _ in range(8):
            G=nx.Graph(); G.add_nodes_from(range(2*t))
            perm=list(range(t)); rng.shuffle(perm)
            shifts=rng.sample(range(t),5)
            G.add_edges_from((i,t+perm[(i+s)%t]) for i in range(t) for s in shifts)
            regular.append(G)
    specials=[nx.complete_bipartite_graph(a,b) for a,b in [(2,9),(3,6),(3,7),(3,10),(4,6),(4,7)]]
    checked=high=reg=skipped=0
    for G in atlas+randoms+regular+specials:
        out=exact(G)
        if out is None: skipped+=1; continue
        D,O=out; assert 3*D<=4*O,(G.edges(),D,O)
        checked+=1; high+=max(dict(G.degree()).values(),default=0)>5
        if len(G) and all(d==5 for _,d in G.degree()):
            assert 6*D<=51*len(G); reg+=1
    print(f'PASS: {checked} eligible graphs, {high} with maximum degree >5, {reg} five-regular; {skipped} excluded by exact density test')
if __name__=='__main__': main()
