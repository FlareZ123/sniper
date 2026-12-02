"""Finite diagnostics; NetworkX 3.x. Proof is analytic."""
import itertools
import networkx as nx

def private(T,c):
    return min(set(c)-set(next(iter(T[c]))))

def audit(G):
    dist=dict(nx.all_pairs_shortest_path_length(G))
    cliques=[frozenset(c) for c in nx.find_cliques(G)]
    simp={v for v in G if sum(v in c for c in cliques)==1}
    if len(cliques)==1:
        return 0,len(simp)==2
    C=nx.Graph()
    C.add_nodes_from(cliques)
    for a,b in itertools.combinations(cliques,2):
        if a&b: C.add_edge(a,b,weight=len(a&b))
    T=nx.maximum_spanning_tree(C)
    assert nx.is_tree(T)
    for x in G:
        assert nx.is_connected(T.subgraph([c for c in cliques if x in c]))
    tests=0
    for a,b in T.edges:
        S=a&b
        H=T.copy(); H.remove_edge(a,b)
        U=nx.node_connected_component(H,a); V=nx.node_connected_component(H,b)
        u=private(T,next(c for c in U if T.degree(c)==1))
        v=private(T,next(c for c in V if T.degree(c)==1))
        assert u in simp and v in simp and u not in S and v not in S
        Us=set().union(*U)-S; Vs=set().union(*V)-S
        assert not Us&Vs and Us|Vs|S==set(G)
        du=min(dist[u][s] for s in S); dv=min(dist[v][s] for s in S)
        for x in S:
            for z in G:
                wx=2**dist[x][z]; wu=2**dist[u][z]; wv=2**dist[v][z]
                if du==dv==1: assert 5*wx<=4*(wu+wv)
                elif du==1: assert 2*wx<=2*wu+wv
                elif dv==1: assert 2*wx<=wu+2*wv
                else: assert 2*wx<=wu+wv
                tests+=1
    if len(simp)==2:
        u,v=simp
        assert dist[u][v]==nx.diameter(G)
    return tests,len(simp)==2

def allocations():
    checked=0
    for d in range(1,5):
        K=2**(d-1)
        types=list(itertools.product([2**i for i in range(d)],repeat=2))
        for n in range(4):
            for jobs in itertools.combinations_with_replacement(types,n):
                L=sum(l for l,r in jobs); R=sum(r for l,r in jobs)
                T=max(L,R)+K-1
                attainable=[(sum(jobs[j][0] for j in range(n) if mask>>j&1),sum(jobs[j][1] for j in range(n) if not mask>>j&1)) for mask in range(1<<n)]
                for A in range(T+1):
                    assert any(a<=A and b<=T-A for a,b in attainable)
                    checked+=1
    return checked

if __name__=='__main__':
    n=tests=two=0
    for G in nx.graph_atlas_g():
        if not G or not nx.is_connected(G) or not nx.is_chordal(G): continue
        t,k=audit(G); n+=1; tests+=t; two+=k
    print(n,tests,two,allocations())
