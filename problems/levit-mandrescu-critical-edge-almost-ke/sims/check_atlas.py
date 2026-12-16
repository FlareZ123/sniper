import networkx as nx, itertools, collections

def alpha(G):
    n=len(G); V=list(G); masks=[sum(1<<j for j,v in enumerate(V) if G.has_edge(u,v)) for u in V]
    best=0; uni=0; inter=(1<<n)-1
    for s in range(1<<n):
        if s.bit_count()<best or any(masks[i]&s for i in range(n) if s>>i&1): continue
        if s.bit_count()>best: best=s.bit_count(); uni=0; inter=(1<<n)-1
        uni|=s;inter&=s
    return best,{V[i] for i in range(n) if inter>>i&1},{V[i] for i in range(n) if uni>>i&1}

def nu(G):return len(nx.max_weight_matching(G,maxcardinality=True))

def klass(G):
    G=G.copy();G.remove_nodes_from(list(nx.isolates(G)))
    if len(G)<3 or not nx.is_connected(G): return False
    deg=sorted(dict(G.degree()).values())
    if all(d==2 for d in deg):return len(G)%2==1
    if deg.count(3)!=4 or any(d not in (2,3) for d in deg):return False
    core={v for v,d in G.degree() if d==3}; ends=[]
    for v in core:
        for w in G[v]:
            prev,cur=v,w; l=1
            while cur not in core:
                nex=next(z for z in G[cur] if z!=prev)
                prev,cur=cur,nex;l+=1
            if cur==v or l%2!=1:return False
            ends.append(tuple(sorted((v,cur))))
    return len(set(ends))==6 and len(ends)==12

def critical_spanning(G,a,M):
    H=G.copy()
    M={frozenset(e) for e in M}
    for e in list(H.edges()):
        if frozenset(e) in M:continue
        H.remove_edge(*e)
        if alpha(H)[0]>a:H.add_edge(*e)
    H0=H.copy()
    for e in list(H0.edges()):
        H0.remove_edge(*e)
        if alpha(H0)[0]>a:H0.add_edge(*e)
    assert alpha(H0)[0]==a
    assert all(H0.degree(v)>0 for e in M for v in e)
    return H0

stats=collections.Counter(); bad=[]; eql=[]
for G in nx.graph_atlas_g():
    a,C,U=alpha(G);m=nu(G);n=len(G)
    if n-a-m!=1:continue
    stats['graphs']+=1
    M=nx.max_weight_matching(G,maxcardinality=True)
    H0=critical_spanning(G,a,M)
    matched=set().union(*M)
    assert set(nx.isolates(H0))<=C
    t=sum(H0.degree(v)>0 for v in G if v not in matched)
    assert t<=1
    Q=H0.copy();Q.remove_nodes_from(list(nx.isolates(Q)))
    nonpairs=[Q.subgraph(S) for S in nx.connected_components(Q) if len(S)>2]
    if t==1:
        assert len(nonpairs)==1 and len(nonpairs[0])%2 and all(d==2 for _,d in nonpairs[0].degree())
    else:
        assert (len(nonpairs)==2 and all(len(R)%2 and all(d==2 for _,d in R.degree()) for R in nonpairs)) or (len(nonpairs)==1 and klass(nonpairs[0]) and sum(d==3 for _,d in nonpairs[0].degree())==4)
    stats['t='+str(t)]+=1
    K=nx.Graph();K.add_nodes_from(G);good=[]
    for u,v in G.edges():
        H=G.copy();H.remove_edge(u,v)
        if alpha(H)[0]==a+1:
            assert H0.has_edge(u,v)
            K.add_edge(u,v)
            if nu(H)==m:good.append((u,v))
    D={v for v in G if nu(nx.restricted_view(G,[v],[]))==m}
    rv=len(D-C)
    assert len(C)>=max(0,n-2*m-1)
    assert len(K.edges())<=2*m+2
    assert len(K.edges())<=len(U-C)+2
    assert max(dict(K.degree()).values())<=3
    assert sum(d==3 for _,d in K.degree())<=4
    assert not rv or max(dict(K.degree()).values())<=2
    assert not rv or len(K.edges())<=2*m+1
    assert (len(good)==len(G.edges()))==klass(G)
    if len(good)==2*m+2:
        stats['global eq']+=1
        if len(good)!=len(G.edges()):eql.append((nx.to_graph6_bytes(G,header=False).decode().strip(),n,m,len(G.edges()),good))
    if rv and len(good)==2*m+1:
        stats['vertex eq']+=1
        assert len(good)==len(G.edges()) and klass(G)
    if m==1:assert len(good)==3
    if m==2 and n==4:assert len(good)==6
    stats['alpha crit edges']+=len(K.edges())
    stats['good edges']+=len(good)
assert not eql
print('NetworkX',nx.__version__)
print(stats)
print('nontrivial equality supergraphs',eql)
