import itertools
import random
import networkx as nx

RNG = random.Random(20261201)

def pair(e): return frozenset(e)

def conflict(G, e, f):
    return bool(set(e)&set(f)) or any(G.has_edge(u,v) for u in e for v in f)

def forest_partition_tree(K, ids, paths):
    # Diagnostic spanning-tree search; theorem uses Nash-Williams.
    for _ in range(3000):
        seq = list(ids); RNG.shuffle(seq)
        ds = nx.utils.UnionFind(); T=set()
        for i in seq:
            u,v=paths[i][0],paths[i][-1]
            if ds[u]!=ds[v]: ds.union(u,v); T.add(i)
        ds=nx.utils.UnionFind(); ok=True
        for i in set(ids)-T:
            u,v=paths[i][0],paths[i][-1]
            if ds[u]==ds[v]: ok=False; break
            ds.union(u,v)
        if ok: return T
    raise AssertionError('diagnostic search exhausted')

def construct(G):
    assert max(dict(G.degree()).values(), default=0)<=3
    cubic={v for v in G if G.degree(v)==3}
    M={pair((u,v)) for u,v in G.edges if u in cubic and v in cubic}
    assert len(set().union(*M))==2*len(M) if M else True
    covered=set().union(*M) if M else set()
    H=G.copy(); H.remove_edges_from([tuple(e) for e in M])
    chosen={}; odd_edges=[]
    for nodes in nx.connected_components(H):
        K=H.subgraph(nodes); B={v for v in nodes if K.degree(v)==3}
        if not B:
            if K.number_of_edges()==len(nodes) and len(nodes)%2:
                odd_edges.append(next(pair((u,v)) for u,v in K.edges if u not in cubic and v not in cubic))
            continue
        core={v for v in nodes if K.degree(v)!=2}
        paths=[]; used=set()
        for u in core:
            for v in K[u]:
                if pair((u,v)) in used: continue
                path=[u,v]; used.add(pair((u,v)))
                while v not in core:
                    w=next(w for w in K[v] if w!=path[-2]); used.add(pair((v,w))); path.append(w); v=w
                paths.append(path)
        assert len(used)==K.number_of_edges()
        choices={}; ids=[]
        for i,p in enumerate(paths):
            if p[0]==p[-1]: choices[p[0]]=i
            else: ids.append(i)
        # The only nonloop exceptional component is exactly three parallel threads.
        if len(core)==2 and len(ids)==3:
            x,y=sorted(core); choices[x]=ids[0]; choices[y]=ids[1]
        else:
            T=forest_partition_tree(K,ids,paths); R=set(ids)-T
            F=nx.Graph(); F.add_nodes_from(core)
            for i in R: F.add_edge(paths[i][0],paths[i][-1],i=i)
            assert nx.is_forest(F)
            for comp in nx.connected_components(F):
                root=min(comp)
                for u,v in nx.bfs_edges(F,root):
                    assert v in B and v not in choices
                    choices[v]=F[u][v]['i']
            for x in sorted(B):
                if x in choices: continue
                if F.degree(x): choices[x]=next(iter(F[x].values()))['i']
                else:
                    i=next(i for i in ids if x in (paths[i][0],paths[i][-1]))
                    p=paths[i]; F.add_edge(p[0],p[-1],i=i); choices[x]=i
            assert nx.is_forest(F)
        assert set(choices)==B
        for x,i in choices.items():
            p=paths[i]; v=p[1] if p[0]==x else p[-2]; chosen[x]=pair((x,v))
    F=nx.Graph(); F.add_nodes_from(chosen)
    for x,y in itertools.combinations(chosen,2):
        if conflict(G,chosen[x],chosen[y]): F.add_edge(x,y)
    assert nx.is_forest(F) if len(F) else True
    forced={x for x,e in chosen.items() if any(conflict(G,e,m) for m in M)}
    C=set(M); D=set(odd_edges)
    for comp in nx.connected_components(F):
        assert len(forced & comp)<=1
        coloring=nx.bipartite.color(F.subgraph(comp))
        flip=next(iter(forced&comp),None)
        dcolor=coloring[flip] if flip is not None else 0
        for x in comp: (D if coloring[x]==dcolor else C).add(chosen[x])
    assert C.isdisjoint(D)
    Q=G.copy(); Q.remove_edges_from([tuple(e) for e in C|D])
    assert max(dict(Q.degree()).values(),default=0)<=2
    A=set(); BB=set()
    for comp in nx.connected_components(Q):
        P=Q.subgraph(comp)
        if P.number_of_edges()==0: continue
        assert P.number_of_edges()<len(comp) or len(comp)%2==0
        start=next((v for v in comp if P.degree(v)==1),min(comp))
        seq=[]; used=set(); u=start
        while True:
            v=next((v for v in P[u] if pair((u,v)) not in used),None)
            if v is None: break
            e=pair((u,v)); used.add(e); seq.append(e); u=v
        assert len(seq)==P.number_of_edges()
        A.update(seq[::2]); BB.update(seq[1::2])
    classes=[A,BB,C,D]
    assert sum(map(len,classes))==G.number_of_edges() and set().union(*classes)=={pair(e) for e in G.edges}
    for j,S in enumerate(classes):
        for e,f in itertools.combinations(S,2):
            assert not (conflict(G,e,f) if j>=2 else set(e)&set(f))
    return len(M), len(C), len(D)

def random_subdivision(n):
    base=nx.configuration_model([3]*n,seed=RNG.randrange(2**32))
    G=nx.Graph(); G.add_nodes_from(range(n)); nextv=n; used_direct=set()
    edges=list(base.edges(keys=True)); RNG.shuffle(edges)
    for u,v,_ in edges:
        direct=u!=v and u not in used_direct and v not in used_direct and RNG.random()<0.5
        if direct: length=1; used_direct.update((u,v))
        else: length=RNG.randint(3 if u==v else 2,7)
        middle=list(range(nextv,nextv+length-1)); nextv+=length-1
        nx.add_path(G,[u]+middle+[v])
    # Randomly remove edges to introduce leaves and paths, retaining degree condition.
    for e in list(G.edges):
        if RNG.random()<0.05: G.remove_edge(*e)
    return G

if __name__=='__main__':
    n_atlas=n_random=adjacent=0
    for G in nx.graph_atlas_g():
        if max(dict(G.degree()).values(),default=0)>3: continue
        B={v for v in G if G.degree(v)==3}
        if max(dict(G.subgraph(B).degree()).values(),default=0)>1: continue
        m,_,_=construct(G); n_atlas+=1; adjacent+=bool(m)
    for _ in range(1500):
        G=random_subdivision(2*RNG.randint(1,12)); m,_,_=construct(G); n_random+=1; adjacent+=bool(m)
    print(f'PASS: {n_atlas} atlas graphs, {n_random} random subdivisions, {adjacent} with nonempty cubic matching')
