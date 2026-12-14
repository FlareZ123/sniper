#!/usr/bin/env python3
"""Exact BFS regression for matching midpoint DRS; NetworkX 3.6.1."""
import networkx as nx, random, itertools, collections

def check_midpoint(G, M, lens):
    M={frozenset(e) for e in M}
    mp={}
    pairs=[]
    for e in sorted([tuple(sorted(e)) for e in M]):
        k=len(pairs); pairs.append(e)
        for v in e: assert v not in mp; mp[v]=k
    for v in sorted(G):
        if v not in mp: mp[v]=len(pairs); pairs.append((v,))
    Q=nx.Graph()
    Q.add_nodes_from(range(len(pairs)))
    ports=collections.defaultdict(dict)
    for u,v in G.edges:
        e=frozenset((u,v))
        if e in M: continue
        i,j=mp[u],mp[v]
        assert i!=j and not Q.has_edge(i,j)
        L=lens[e]; Q.add_edge(i,j,weight=L)
        ports[i][j]=u; ports[j][i]=v
    for i,j,w in list(Q.edges(data="weight")):
        Q.remove_edge(i,j)
        if nx.has_path(Q,i,j):
            assert nx.shortest_path_length(Q,i,j,weight="weight")>=w
        Q.add_edge(i,j,weight=w)
    for p in pairs:
        if len(p)==2:
            assert all(any(frozenset((u,v)) not in M for v in G[u]) for u in p)
    H=nx.Graph(); H.add_nodes_from(G); next_v=max(G)+1
    marks={mp[v]:v for v in G if len(pairs[mp[v]])==1}
    half={i:0 for i,p in enumerate(pairs) if len(p)==1}
    # record locations for testing proof
    locations={v:("cluster",mp[v],0,v) for v in G}
    for u,v in G.edges:
        e=frozenset((u,v)); L=lens[e]
        vertices=[u]+list(range(next_v,next_v+L-1))+[v];next_v+=L-1
        H.add_edges_from(zip(vertices,vertices[1:]))
        if e in M:
            assert L%2==0
            marks[mp[u]]=vertices[L//2];half[mp[u]]=L//2
            for t,x in enumerate(vertices[1:-1],1):
                locations[x]=("cluster",mp[u],min(t,L-t),u if t<L/2 else v if t>L/2 else None)
        else:
            for t,x in enumerate(vertices[1:-1],1):
                locations[x]=("edge",mp[u],mp[v],t,L)
    ds={i:nx.single_source_shortest_path_length(H,m) for i,m in marks.items()}
    codes={}
    for x in H:
        f={i:d[x]-half[i] for i,d in ds.items()}
        mn=min(f.values()); h={i:v-mn for i,v in f.items()}
        key=tuple(h[i] for i in range(len(pairs)))
        assert key not in codes, (G.edges,M,lens,x,codes.get(key),key)
        codes[key]=x
        loc=locations[x]
        if loc[0]=="cluster":
            _,i,r,u=loc
            assert mn==-r and [k for k in h if h[k]==0]==[i]
            if len(pairs[i])==2:
                gap={j:h[j]-Q[i][j]["weight"] for j in Q[i]}
                assert min(gap.values())==2*r
                if u is not None:
                    j=min(gap,key=lambda j:(Q[i][j]["weight"],j))
                    assert (gap[j]==2*r)==(ports[i][j]==u)
        else:
            _,i,j,t,L=loc
            assert f[i]==t and f[j]==L-t
            assert mn==min(t,L-t)
            assert all(f[k]>mn for k in f if k not in (i,j))
    return H.number_of_nodes(),len(marks)

def safe_matching(G, rng, full=False):
    es=list(G.edges);rng.shuffle(es)
    if full:
        M=nx.max_weight_matching(G,maxcardinality=True)
        return M
    chosen=[]
    for u,v in es:
        if any(u in e or v in e for e in chosen):continue
        test=chosen+[(u,v)]
        z={v:v for v in G}
        for a,b in test:z[b]=a
        E=[frozenset((z[a],z[b])) for a,b in G.edges if (a,b) not in test and (b,a) not in test]
        if all(len(e)==2 for e in E) and len(E)==len(set(E)):chosen=test
    return chosen

def triangle_expand(G):
    assert all(G.degree(v)==3 for v in G)
    X=nx.Graph()
    p={(u,v):i for i,(u,v) in enumerate((u,v) for u in G for v in G[u])}
    for u in G:
        X.add_edges_from(itertools.combinations([p[u,v] for v in G[u]],2))
    M=[(p[u,v],p[v,u]) for u,v in G.edges]
    X.add_edges_from(M)
    return X,M

def run():
    rng=random.Random(241214)
    fixed=[nx.petersen_graph(),nx.heawood_graph(),nx.dodecahedral_graph(),nx.tutte_graph(),nx.desargues_graph(),nx.moebius_kantor_graph(),nx.pappus_graph(),nx.frucht_graph(),nx.hoffman_singleton_graph()]
    ncases=total=0
    def trial(G,M,lens):
        nonlocal ncases,total
        n,_=check_midpoint(G,M,lens);ncases+=1;total+=n
    for G in fixed:
        for _ in range(10):
            M=safe_matching(G,rng)
            ME={frozenset(e) for e in M}
            trial(G,M,{frozenset(e):(2*rng.randint(1,8) if frozenset(e) in ME else rng.randint(2,3)) for e in G.edges})
            trial(G,M,{frozenset(e):2 for e in G.edges})
            trial(G,M,{frozenset(e):4 for e in G.edges})
    print("fixed partial-match",ncases,total)
    for G in [nx.petersen_graph(),nx.heawood_graph(),nx.dodecahedral_graph(),nx.desargues_graph(),nx.moebius_kantor_graph(),nx.pappus_graph(),nx.hoffman_singleton_graph()]:
        M=nx.max_weight_matching(G,maxcardinality=True)
        assert 2*len(M)==len(G)
        for L in (2,4,8):
            trial(G,M,{frozenset(e):L for e in G.edges})
    print("plus perfect-match",ncases,total)
    for G in [nx.complete_graph(4),nx.cubical_graph(),nx.petersen_graph(),nx.heawood_graph(),nx.dodecahedral_graph(),nx.frucht_graph(),nx.tutte_graph()]:
        X,M=triangle_expand(G)
        ME={frozenset(e) for e in M}
        assert len(M)*2==len(X)
        for _ in range(12):
            trial(X,M,{frozenset(e):(2*rng.randint(1,8) if frozenset(e) in ME else rng.randint(1,2)) for e in X.edges})
        for L in (2,4):
            trial(X,M,{frozenset(e):L for e in X.edges})
    print("plus triangle-expanded",ncases,total)
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G) or min(dict(G.degree()).values())<2:continue
        M=safe_matching(G,rng)
        ME={frozenset(e) for e in M}
        trial(G,M,{frozenset(e):(2*rng.randint(1,5) if frozenset(e) in ME else rng.randint(1,2)) for e in G.edges})
    print("all",ncases,total)

if __name__ == "__main__":
    run()
