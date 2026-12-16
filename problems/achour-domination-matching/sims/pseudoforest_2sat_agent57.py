import itertools, random
import networkx as nx

def route(d,k,H,M,removed):
    owner=lambda v:v//d
    U=set(H)-{v for e in M for v in e}
    W=U|{v for e in removed for v in e}
    active=sorted({owner(v) for v in W})
    choices={c:sorted(v for v in W if owner(v)==c) for c in active}
    G=nx.DiGraph();G.add_nodes_from((v,b) for v in W for b in (False,True))
    def clause(x,b,y,c):
        G.add_edge((x,not b),(y,c));G.add_edge((y,not c),(x,b))
    for vs in choices.values():
        for x,y in itertools.combinations(vs,2):clause(x,False,y,False)
    for x,y in H.edges:
        if x in W and y in W:clause(x,True,y,True)
    comps=list(nx.strongly_connected_components(G));ids={v:i for i,C in enumerate(comps) for v in C}
    if any(ids[v,False]==ids[v,True] for v in W):return None
    D=nx.condensation(G,comps);rank={i:j for j,i in enumerate(nx.topological_sort(D))}
    selected={v for v in W if rank[ids[v,True]]>rank[ids[v,False]]}
    assert all(not(x in selected and y in selected) for vs in choices.values() for x,y in itertools.combinations(vs,2))
    assert all(x in selected or y in selected for x,y in H.edges if x in W and y in W)
    for c,vs in choices.items():
        if not any(v in selected for v in vs):selected.add(vs[0])
    final=[e for e in M if e not in removed]+[(v,d*k+owner(v)) for v in selected]
    F=H.copy();F.add_nodes_from(range(d*k,d*k+k));F.add_edges_from((v,d*k+owner(v)) for v in H)
    endpoints=[v for e in final for v in e]
    assert len(endpoints)==len(set(endpoints))
    assert all(x in endpoints or y in endpoints for x,y in F.edges)
    P=nx.MultiGraph();P.add_nodes_from(active);P.add_edges_from((owner(x),owner(y)) for x,y in removed)
    trees=0
    for C in nx.connected_components(P):
        v,e=len(C),P.subgraph(C).number_of_edges();assert e in (v-1,v);trees+=e==v-1
    assert len(final)==len(M)+trees
    return final

def brute(d,k,H,M,removed):
    U=set(H)-{v for e in M for v in e};W=U|{v for e in removed for v in e}
    gs=[[v for v in W if v//d==c] for c in range(k)];gs=[g for g in gs if g]
    E=[(x,y) for x,y in H.edges if x in W and y in W]
    for a in itertools.product(*gs):
        s=set(a)
        if all(x in s or y in s for x,y in E):return True
    return False

def test():
    rng=random.Random(57129603);n=ok=loops=cycles=nonmax=0
    for d in range(3,6):
        for k in range(2,8):
            for i in range(100):
                H=nx.Graph();H.add_nodes_from(range(d*k));edges=list(itertools.combinations(H,2));rng.shuffle(edges)
                for x,y in edges:
                    if H.degree(x)<d-1 and H.degree(y)<d-1 and rng.random()<0.45:H.add_edge(x,y)
                M={tuple(sorted(e)) for e in nx.max_weight_matching(H,maxcardinality=True)}
                if i%4==0 and M:M.remove(rng.choice(sorted(M)));nonmax+=1
                R={e for e in M if rng.random()<0.6}
                ans=route(d,k,H,M,R);b=brute(d,k,H,M,R);assert (ans is not None)==b,(d,k,H.edges,M,R);n+=1;ok+=b
                if b:
                    P=nx.MultiGraph();P.add_edges_from((x//d,y//d) for x,y in R)
                    loops+=nx.number_of_selfloops(P)>0;cycles+=any(P.subgraph(C).number_of_edges()==len(C) for C in nx.connected_components(P))
    print('PASS',n,'feasible',ok,'feasible loop cases',loops,'feasible cycle cases',cycles,'nonmaximum M samples',nonmax)
    for q in range(2,41):
        k=6*q;d=3;H=nx.Graph();H.add_nodes_from(range(3*k));M=set()
        for i in range(q):
            for j in range(6):
                c=6*i+j;c2=6*i+(j+1)%6;e=tuple(sorted((3*c+1,3*c2)));M.add(e);H.add_edge(*e)
            local=[3*(6*i+j)+2 for j in range(3)]
            bridge=[3*(6*i+3)+2,3*(6*i+4)+2,3*(6*((i+1)%q)+5)+2]
            for tri in (local,bridge):H.add_edges_from(itertools.combinations(tri,2))
        for i in range(q):
            local=[3*(6*i+j)+2 for j in range(3)]
            bridge=[3*(6*i+3)+2,3*(6*i+4)+2,3*(6*((i+1)%q)+5)+2]
            M.add(tuple(sorted(local[:2])));M.add(tuple(sorted(bridge[:2])))
        R={e for e in M if all(v%3!=2 for v in e)}
        ans=route(d,k,H,M,R);assert ans is not None and len(ans)==8*q
    print('PASS explicit q=2..40, size 8q vs one-unit bound 9q')
if __name__=='__main__':test()
