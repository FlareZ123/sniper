import networkx as nx
import random
from itertools import combinations
from collections import defaultdict
rng=random.Random(1412)

def cut(G):
    M={v for v in G if rng.randrange(2)}
    while True:
        bad=[v for v in G if 2*sum((v in M)!=(w in M) for w in G[v])<G.degree[v]]
        if not bad: break
        v=rng.choice(bad); M.symmetric_difference_update({v})
    return M if len(M)<=len(G)-len(M) else set(G)-M

def girth(G):
    return nx.girth(G)

def subdiv(G,length):
    H=nx.Graph(); H.add_nodes_from(G); typ={}
    for k,(u,v) in enumerate(G.edges):
        L=length[(u,v)]; p=[u]+[(k,i) for i in range(1,L)]+[v]
        nx.add_path(H,p)
        for i,x in enumerate(p[1:-1],1): typ[x]=(u,v,i,L)
    return H,typ

def test(G,M,L,g):
    H,typ=subdiv(G,{e:L for e in G.edges}); D=[nx.single_source_shortest_path_length(H,r) for r in sorted(M)]
    classes=defaultdict(list)
    for v in H:
        ds=tuple(d[v] for d in D); z=min(ds); classes[tuple(x-z for x in ds)].append(v)
    collisions=[vs for vs in classes.values() if len(vs)>1]
    for vs in collisions:
        assert g==5 and L%2==0 and 2<=len(vs)<=3, (g,L,vs)
        for x in vs:
            u,v,i,l=typ[x]; assert u not in M and v not in M and i*2==l
    assert len(M)+1<=G.number_of_edges()-len(G)+1
    return len(H),sum(len(v)-1 for v in collisions)

# Tutte-Coxeter incidence graph: duads and synthemes of six points.
duads=list(combinations(range(6),2))
synthemes=[p for p in combinations(duads,3) if len({x for e in p for x in e})==6]
TC=nx.Graph(); TC.add_edges_from((('d',e),('s',p)) for p in synthemes for e in p)
TC=nx.convert_node_labels_to_integers(TC)
assert nx.girth(TC)==8
Gs=[TC,nx.petersen_graph(),nx.heawood_graph(),nx.desargues_graph(),nx.dodecahedral_graph(),nx.moebius_kantor_graph(),nx.tutte_cage_graph() if hasattr(nx,'tutte_cage_graph') else nx.pappus_graph()]
for _ in range(400):
    n=rng.randrange(10,36)*2; G=nx.random_regular_graph(3,n,seed=rng.randrange(2**32))
    if nx.is_connected(G) and girth(G)>=5: Gs.append(G)
count=verts=coll=0
for G in Gs:
    g=girth(G)
    assert g>=5 and min(dict(G.degree()).values())>=3
    for _ in range(8):
        M=cut(G)
        for L in range(1,7):
            v,c=test(G,M,L,g); count+=1;verts+=v;coll+=c
print('cores',len(Gs),'uniform cases',count,'vertex codes',verts,'midpoint repairs',coll)
# Nonuniform high-girth case: positive lengths with g*lmin>6*lmax.
weighted=0
for G in [TC,nx.desargues_graph(),nx.heawood_graph(),nx.pappus_graph()]:
    # g=6 gives no strict ratio, so only check qualifying instances.
    if girth(G)<=6: continue
    for _ in range(10):
        M=cut(G); H,_=subdiv(G,{e:rng.randint(10,11) for e in G.edges}); ds=[nx.single_source_shortest_path_length(H,r) for r in M]
        codes=[tuple(d[v]-min(e[v] for e in ds) for d in ds) for v in H]; assert len(codes)==len(set(codes)); weighted+=1
print("weighted cases",weighted)
