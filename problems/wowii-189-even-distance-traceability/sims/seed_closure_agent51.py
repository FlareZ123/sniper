"""Closure certificate checks for the high-seed theorem (Agent51, 2026-12-03)."""
import collections, itertools, random
import networkx as nx

def data(G):
    n=len(G); d=sorted(dict(G.degree()).values())[1]; delta=min(dict(G.degree()).values())
    if n<=3*d+1 or not nx.is_biconnected(G): return
    D=dict(nx.all_pairs_shortest_path_length(G))
    if any(sum(j%2==0 for j in row.values())>d+1 for row in D.values()):return
    e=next((v for v in G if G.degree(v)<d),None)
    S={u for u in G if G.degree(u)>=n-2*d-1}
    safe={u for u in S if e is None or G.has_edge(u,e) or G.degree(u)>=n-d-delta-1}
    return d,delta,D,e,S,safe

def ore(H,u,v):
    if H.has_edge(u,v):return
    assert H.degree(u)+H.degree(v)>=len(H)-1
    H.add_edge(u,v)

def dual(H,u,v):
    if H.has_edge(u,v):return
    T=set(H)-{u,v}-set(H[u])-set(H[v]);t=len(T)
    bad=sum(H.degree(w)<=t for w in T)
    common=len(set(H[u])&set(H[v]))
    assert bad<=max(0,common-1),(len(H),u,v,t,bad,common)
    H.add_edge(u,v)

def seed(H,G,u,D,e):
    for v in G:
        if v!=e and D[u][v]>=3 and D[u][v]%2:dual(H,u,v)
    if e is not None and not H.has_edge(u,e) and D[u][e]%2:
        w=next(w for w in G[e] if D[u][w]==D[u][e]-1)
        dual(H,u,w)
    for v in G:
        if v!=u and v!=e:ore(H,u,v)
    if e is not None:ore(H,u,e)
    assert H.degree(u)==len(H)-1

def check(G,counts):
    z=data(G)
    if z is None:return
    d,delta,D,e,S,safe=z;n=len(G);k=n-2*d-2
    counts['new-order eligible']+=1
    counts['exception' if e is not None else 'no exception']+=1
    if e is not None and len(safe)<2:return
    H=G.copy()
    for u in sorted(safe):seed(H,G,u,D,e)
    for u in sorted(S-safe):seed(H,G,u,D,e)
    if len(S)<k:return
    for u,v in itertools.combinations([u for u in G if u!=e and u not in S],2):
        if D[u][v]>=3 and D[u][v]%2:dual(H,u,v)
    J=H.copy()
    if e is not None:J.remove_node(e)
    assert min(dict(J.degree()).values())*2>=len(J)
    counts['theorem proved']+=1
    # Independently test the conditional universal-core lemma at the sharp k threshold
    T=set(sorted(G)[:k])
    H=G.copy()
    for u in T:
        H.add_edges_from((u,v) for v in G if u!=v)
    for u,v in itertools.combinations([u for u in G if u!=e and u not in T],2):
        if D[u][v]>=3 and D[u][v]%2:dual(H,u,v)
    counts['arbitrary universal core']+=1

def expand(G,w):
    H=nx.Graph(); groups=[];i=0
    for size in w:
        B=list(range(i,i+size));i+=size;groups.append(B);H.add_nodes_from(B);H.add_edges_from(itertools.combinations(B,2))
    for u,v in G.edges():H.add_edges_from(itertools.product(groups[u],groups[v]))
    return H

if __name__=='__main__':
    c=collections.Counter();r=random.Random(510189);C=nx.cycle_graph(7)
    for m in range(2,31):
        w=[m,m,(3*m-1)//2,2*m-1,2*m-1,(3*m)//2,m]
        G=expand(C,w);z=data(G);assert z is not None and z[0]==3*m-1
        assert len(z[4])>=len(G)-2*z[0]-2
        check(G,c)
    print('explicit family',dict(c),flush=True)
    for _ in range(5000):
        check(expand(C,[r.randrange(1,9) for i in C]),c)
    print('random C7 expansions',dict(c),flush=True)
    atlas=[g for g in nx.graph_atlas_g() if len(g)>=3 and nx.is_connected(g)]
    for g in atlas:check(g,c)
    for _ in range(3000):
        g=r.choice(atlas);check(expand(g,[r.randrange(1,7) for _ in g]),c)
    print('atlas and random expansions',dict(c),flush=True)
