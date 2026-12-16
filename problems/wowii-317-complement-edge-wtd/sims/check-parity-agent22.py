import networkx as nx
import itertools

def minimal_tds(g):
    n=len(g); masks=[sum(1<<v for v in g[u]) for u in range(n)]
    for S in range(1,1<<n):
        if all(S&m for m in masks) and all(any(S&m==1<<u for m in masks) for u in range(n) if S>>u&1):
            yield S.bit_count()

def qmin(k):
    return k*(k-2)//2 if k%2==0 else (k*k+2*k-5)//2

def extremal(k,r=1):
    H=nx.disjoint_union_all(([nx.cycle_graph(5)] if k%2 else [])+[nx.path_graph(2)]*((k-3)//2 if k%2 else k//2))
    G=nx.disjoint_union(H,nx.complete_graph(r));G.add_edges_from((i,j) for i in H for j in range(len(H),len(G)));return G

def tree_number(G):
    for k in range(len(G),1,-1):
        if any(nx.is_tree(G.subgraph(S)) for S in itertools.combinations(G,k)):return k

count=eq=nonwtd=ratioeq=0
for G in nx.graph_atlas_g():
    if len(G)<2 or not nx.is_connected(G):continue
    count+=1
    G=nx.convert_node_labels_to_integers(G);q=len(G)*(len(G)-1)//2-G.number_of_edges()
    sizes=set(minimal_tds(G));t=tree_number(G)
    for k in sizes:
        assert q>=qmin(k)
        if q==qmin(k):
            eq+=1
            r=len(G)-(k if k%2==0 else k+2)
            assert r>=0 and nx.is_isomorphic(G,extremal(k,r))
    if len(sizes)>1:
        nonwtd+=1
        assert 6*t<=5*q
        if 6*t==5*q:
            ratioeq+=1
            H=nx.path_graph(5);R=len(G)-5;H.add_nodes_from(range(5,5+R));H.add_edges_from((i,j) for j in range(5,5+R) for i in range(j))
            assert nx.is_isomorphic(G,H)
for k in range(2,31):
    G=extremal(k);q=len(G)*(len(G)-1)//2-G.number_of_edges();assert q==qmin(k)
    S=set(range(len(G)-1)) if k%2==0 else {0,1,2}|set(range(5,len(G)-1))
    assert len(S)==k and all(S.intersection(G[u]) for u in G)
    assert all(any(S.intersection(G[v])=={u} for v in G) for u in S)
print(f'{count} atlas graphs, {eq} equality checks, {nonwtd} non-WTD graphs, {ratioeq} sharp ratio graphs; 29 explicit witnesses PASS')
