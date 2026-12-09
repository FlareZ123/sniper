"""Independent checks of bipartite diameter-four structure and OV reduction."""
import itertools as it
import random
import networkx as nx


def support(g):
    ds = dict(nx.all_pairs_shortest_path_length(g))
    e = {u: max(row.values()) for u, row in ds.items()}
    h = nx.Graph(); h.add_nodes_from(g)
    h.add_edges_from((u,v) for u,v in it.combinations(g,2)
                     if ds[u][v] == min(e[u],e[v]))
    return e,h


def predicted_connected(g):
    if len(g)==1: return True
    l,r = (set(s) for s in nx.bipartite.sets(g))
    if min(len(l),len(r))==1: return True
    if g.number_of_edges() == len(l)*len(r): return False
    if any(len(g[u])==len(r) for u in l) or any(len(g[u])==len(l) for u in r):
        return True
    l4 = {u for u in l if any(not (g[u].keys() & g[v].keys()) for v in l-{u})}
    r4 = {u for u in r if any(not (g[u].keys() & g[v].keys()) for v in r-{u})}
    l3,r3=l-l4,r-r4
    if not l4 and not r4:
        h=nx.Graph();h.add_nodes_from(g)
        h.add_edges_from((u,v) for u in l for v in r if not g.has_edge(u,v))
        return nx.is_connected(h)
    if not l4 or not r4: return True
    return bool(l3 and r3 and any(not g.has_edge(u,v) for u in l3 for v in r3))


def ov_graph(a,b,d):
    g=nx.Graph()
    A=[('a',i) for i in range(len(a))]; B=[('b',i) for i in range(len(b))]
    z0,z1=('z',0),('z',1)
    g.add_nodes_from(A+B+[z0,z1])
    def star(name,ns):
        u=('L',name);g.add_node(u);g.add_edges_from((u,v) for v in ns)
    for i,z in enumerate([z0,z1]):
        star(('A',i),A+[z]); star(('B',i),B+[z]);star(('d',i),[z])
    star('h',[z0,z1])
    used=0
    for j in range(d):
        na=[u for u,x in zip(A,a) if (x>>j)&1]
        nb=[v for v,y in zip(B,b) if (y>>j)&1]
        if na and nb:star(('c',j),na+nb);used+=1
    # Shared-coordinate-free instances immediately have an orthogonal pair.
    if not used:return None
    return g,A,B,[z0,z1]


def blowup(g,t):
    h=nx.Graph();h.add_nodes_from((v,i) for v in g for i in range(t))
    h.add_edges_from(((u,i),(v,j)) for u,v in g.edges for i in range(t) for j in range(t))
    return h


def check_instance(a,b,d,clone=0):
    obj=ov_graph(a,b,d)
    ov=any((x&y)==0 for x in a for y in b)
    if obj is None:
        assert ov; return False
    g,A,B,z=obj
    e,h=support(g)
    assert nx.is_connected(g) and nx.is_bipartite(g) and max(e.values())==4
    assert all(e[u]==4 for u in g if u[0]=='L')
    assert all(e[u]==3+(any((x&y)==0 for y in b)) for u,x in zip(A,a))
    assert all(e[v]==3+(any((x&y)==0 for x in a)) for v,y in zip(B,b))
    assert all(e[u]==3 for u in z)
    assert nx.is_connected(h) == (not ov) == predicted_connected(g)
    if clone:
        gg=blowup(g,clone); ee,hh=support(gg)
        assert nx.node_connectivity(gg)>=clone
        assert all(ee[v,i]==e[v] for v,i in gg)
        assert nx.is_connected(hh)==(not ov)
    return True


def run():
    atlas=[g for g in nx.graph_atlas_g() if len(g)>0 and nx.is_connected(g) and nx.is_bipartite(g) and nx.diameter(g)<=4]
    for g in atlas:
        assert predicted_connected(g)==nx.is_connected(support(g)[1]),g.edges()
    rng=random.Random(4712); random_count=0
    for _ in range(2500):
        p,q=rng.randint(2,10),rng.randint(2,10)
        g=nx.bipartite.random_graph(p,q,rng.random(),seed=rng.randrange(2**32))
        if nx.is_connected(g) and nx.diameter(g)<=4:
            assert predicted_connected(g)==nx.is_connected(support(g)[1]);random_count+=1
    ov_count=0; trivial=0
    for d in (1,2):
        subsets=[tuple(x for x in range(1<<d) if (mask>>x)&1) for mask in range(1,1<<(1<<d))]
        for a,b in it.product(subsets,repeat=2):
            if check_instance(a,b,d):ov_count+=1
            else:trivial+=1
    for j in range(1000):
        d=rng.randint(2,12)
        a=[rng.randrange(1<<d) for _ in range(rng.randint(1,8))]
        b=[rng.randrange(1<<d) for _ in range(rng.randint(1,8))]
        if check_instance(a,b,d,2 if j<30 else 0):ov_count+=1
        else:trivial+=1
    print(f'atlas={len(atlas)} random_diameter_at_most_four={random_count} OV_gadgets={ov_count} direct_trivial_OV={trivial}; all checks passed')

if __name__=='__main__': run()
