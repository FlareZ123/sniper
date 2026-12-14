"""Integer-weight regression of fractional block gluing. Distances scaled by 4."""
import itertools
import random
import networkx as nx

def quarter_cuts(B,r):
    ds,paths=nx.single_source_dijkstra(B,r,weight='w')
    tree={frozenset((p[-2],p[-1])) for v,p in paths.items() if v!=r}
    out=[]
    for u,v,dat in B.edges(data=True):
        if frozenset((u,v)) in tree: continue
        L=dat['w']
        q0=2*(L+ds[v]-ds[u])
        t=q0+(1 if q0==0 else -1)
        assert 0<t<4*L
        out.append((u,v,t,4*L-t))
    assert len(out)==B.number_of_edges()-B.number_of_nodes()+1
    return out

def landmarks(G,r):
    ds=nx.single_source_dijkstra_path_length(G,r,weight='w')
    cuts=[]
    for b in nx.biconnected_components(G):
        if len(b)<3: continue
        B=G.subgraph(b)
        a=min(b,key=ds.__getitem__)
        assert sum(ds[v]==ds[a] for v in b)==1
        cuts.extend(quarter_cuts(B,a))
    assert len(cuts)==G.number_of_edges()-G.number_of_nodes()+1
    return cuts

def check(G,roots):
    ds=dict(nx.all_pairs_dijkstra_path_length(G,weight='w'))
    F=nx.Graph(); F.add_nodes_from(G); F.add_edges_from(nx.bridges(G))
    comp={v:i for i,b in enumerate(nx.connected_components(F)) for v in b}
    checks=0
    for r in roots:
        cuts=landmarks(G,r)
        codes={x:(4*ds[x][r],)+tuple(min(4*ds[x][u]+t,4*ds[x][v]+s) for u,v,t,s in cuts) for x in G}
        for x,y in itertools.combinations(G,2):
            if comp[x]!=comp[y]:
                assert codes[x]!=codes[y],(G.edges,r,x,y,cuts)
                checks+=1
    return checks

def main():
    ncases=nchecks=0
    for G in nx.graph_atlas_g():
        if not G or not nx.is_connected(G): continue
        nx.set_edge_attributes(G,1,'w')
        nchecks+=check(G,list(G)); ncases+=len(G)
    print('atlas root cases',ncases,'cross-cyclic pairs',nchecks)
    rnd=random.Random(202612142315)
    nchecks=0
    for _ in range(5000):
        n=rnd.randrange(3,30)
        G=nx.Graph(); G.add_nodes_from(range(n))
        for v in range(1,n): G.add_edge(v,rnd.randrange(v),w=rnd.randint(1,20))
        for _ in range(rnd.randrange(2*n)):
            u,v=rnd.sample(range(n),2)
            if not G.has_edge(u,v): G.add_edge(u,v,w=rnd.randint(1,20))
        nchecks+=check(G,[rnd.randrange(n)])
    print('weighted random root cases',5000,'cross-cyclic pairs',nchecks)

if __name__=='__main__': main()
