import networkx as nx

def diagnostic(G):
    B={v:len(nx.single_source_shortest_path_length(G,v,cutoff=2)) for v in G}
    M=[v for v in G if B[v]==max(B.values())]
    s=min(nx.shortest_path_length(G,v,w) for v in M for w in M if v!=w)
    best=[]
    def go(p,seen):
        nonlocal best
        if len(p)>len(best): best=p[:]
        for w in G[p[-1]]:
            if w not in seen and not any(G.has_edge(w,z) for z in p[:-1]):
                go(p+[w],seen|{w})
    for v in G:go([v],{v})
    # only use exact MIS enumeration for the small examples
    if len(G)<=10:
        inds=[(i.bit_count(),i) for i in range(1<<len(G)) if not any((i>>v&1) and (i>>w&1) for v,w in G.edges)]
        k=max(z[0] for z in inds); mis=[i for a,i in inds if a==k]
        print('small',len(G), 'maxima',M,'s',s,'path',best,'MIS count',len(mis),'MIS',mis)
        assert len(best)==5 and len(mis)==1
    else: print('gadget',len(G),'maxima',M,'s',s,'path',len(best), 'B2',max(B.values()),'next',max(v for u,v in B.items() if u not in M))
    return s,len(best)

def gadget(s):
    G=nx.path_graph(s+1)
    for end,(x,t,p) in enumerate([(0,1,2),(s,s-1,s-2)]):
        B=[len(G),len(G)+1];C=[len(G)+2,len(G)+3]
        G.add_edges_from((x,z) for z in B+C)
        G.add_edges_from((t,z) for z in B)
        G.add_edges_from((p,z) for z in C)
        G.add_edges_from((b,c) for b in B for c in C)
        for b in B:
            for i in range(8):
                owner=x if end==0 and s%2 and b==B[0] and i==0 else b
                G.add_edge(owner,len(G))
        for c in C:
            for i in range(4):G.add_edge(c,len(G))
    return G

G6=nx.Graph([(0,1),(1,2),(2,5),(5,0),(5,3),(1,4)])
G10=nx.Graph([(int(a[0]),int(a[1])) for a in '01 04 05 06 12 19 23 26 37 38 39 47 48 57 58 69 78'.split()])
assert diagnostic(G6)==(2,5)
assert diagnostic(G10)==(3,5)
for s in range(4,13):assert diagnostic(gadget(s))==(s,s+3)
