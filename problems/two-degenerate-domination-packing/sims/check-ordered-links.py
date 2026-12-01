import itertools, random
import networkx as nx

def test(g, order):
    pos={v:i for i,v in enumerate(order)}
    out={v:{w for w in g[v] if pos[w]>pos[v]} for v in order}
    assert all(len(s)<=2 for s in out.values())
    closed={v:set(g[v])|{v} for v in order}
    two={v:set.union(*(closed[w] for w in closed[v])) for v in order}
    p=[]
    for v in order:
        if not any(w in two[v] for w in p): p.append(v)
    a=set.union(set(),*(out[v] for v in p)); d0=set(p)|a
    u=set(order)-set.union(set(),*(closed[v] for v in d0))
    def blocker(v): return next(w for w in p if pos[w]<pos[v] and w in two[v])
    roots={}
    for z in u:
        b=blocker(z); x=next(iter(set(g[b])&set(g[z])))
        assert out[x]=={b,z}
        s=z
        while True:
            assert len(out[x]&set(p))==1 and s in out[x]
            q=blocker(x)
            assert q not in g[x]
            y=next(iter(set(g[q])&set(g[x])))
            if pos[y]>pos[q]:
                assert pos[y]<pos[x] and y in a and x in out[y]
                assert x not in roots or roots[x]==z
                roots[x]=z
                break
            assert out[y]=={q,x}
            x,s=y,x
    assert len(roots)==len(u)
    c=nx.number_connected_components(g)
    assert len(u)<=4*(len(p)-c)
    h=nx.Graph(); h.add_nodes_from(u)
    h.add_edges_from((x,y) for x,y in itertools.combinations(u,2) if y in two[x])
    m=nx.maximal_matching(h); unmatched=u-set.union(set(),*(set(e) for e in m))
    d=set(d0)|unmatched
    for x,y in m:
        d.add(next(iter(closed[x]&closed[y])))
    assert set.union(set(),*(closed[v] for v in d))==set(order)
    assert 2*len(d)<=10*len(p)+len(unmatched)-4*c
    return len(p),len(u),len(d)

def order2(g,rng):
    h=g.copy(); o=[]
    while h:
        cand=[v for v in h if h.degree(v)<=2]
        if not cand:return None
        v=rng.choice(cand);o.append(v);h.remove_node(v)
    return o

if __name__=='__main__':
    rng=random.Random(51005); count=0; max_ratio=0
    for g in nx.graph_atlas_g():
        for _ in range(10):
            o=order2(g,rng)
            if o is not None:
                p,u,d=test(g,o); count+=1
                max_ratio=max(max_ratio,u/max(1,p))
    print('atlas orders tested',count,'max |U|/|P|',max_ratio)
    count=0
    for _ in range(5000):
        n=rng.randrange(1,151); g=nx.Graph();g.add_nodes_from(range(n))
        for i in range(n):
            for j in rng.sample(range(i+1,n),rng.randrange(min(2,n-i-1)+1)):g.add_edge(i,j)
        p,u,d=test(g,list(range(n)));count+=1
        max_ratio=max(max_ratio,u/max(1,p))
    print('random ordered graphs tested',count,'max |U|/|P|',max_ratio)
