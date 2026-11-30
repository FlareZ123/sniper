"""Exact finite checks for unleased-join-and-p1-20261130.md (Python 3, NetworkX)."""
import networkx as nx
from itertools import combinations, product

def gamma(G):
    n=len(G)
    if n==0: return 0
    V=list(G); d=dict(G.degree())
    N={u:{u}|{v for v in G[u] if d[v]<=d[u]} for u in V}
    for k in range(1,n+1):
        for S in combinations(V,k):
            if len(set().union(*(N[u] for u in S)))==n:return k

def stability(G):
    g=gamma(G); V=list(G)
    for k in range(1,len(V)+1):
        for S in combinations(V,k):
            if gamma(G.subgraph(set(V)-set(S)))!=g:return k

def join_formula(G,parts):
    n=len(G); d={v:n-1-deg for v,deg in G.degree()}
    mins=[min(d[v] for v in P) for P in parts]; m=min(mins)
    if m==0:return 1
    if mins.count(m)>=2:return 2
    i=mins.index(m); P=parts[i]; t=min(mins[:i]+mins[i+1:])
    L={v for v in P if d[v]<t}
    for k in range(1,len(L)+1):
        if any(all(v in S or any(G.has_edge(u,v) and d[u]<=d[v] for u in S)
                   for v in L) for S in combinations(L,k)):
            return min(gamma(G.subgraph(P)),1+k)
    raise AssertionError

def join_factors(factors):
    G=nx.disjoint_union_all(factors); parts=[]; a=0
    for F in factors:
        s=len(F); parts.append(set(range(a,a+s))); a+=s
    for A,B in combinations(parts,2):
        G.add_edges_from((u,v) for u in A for v in B)
    return G,parts

def run():
    atlas=[G for G in nx.graph_atlas_g() if len(G)>0]
    jcount=0; binary=0; alpha2=0
    for G in atlas:
        H=nx.complement(G)
        parts=list(nx.connected_components(H))
        if len(parts)>=2:
            assert gamma(G)==join_formula(G,parts),G.edges()
            jcount+=1
        for mask in range(1,1<<(len(parts)-1)):
            A=set().union(*(P for i,P in enumerate(parts) if mask>>i&1))
            B=set(G)-A
            assert gamma(G)==join_formula(G,[A,B]),G.edges()
            binary+=1
        if not any(nx.triangles(H).values()):
            u=sum(d==len(G)-1 for _,d in G.degree())
            expected=u or min(dict(H.degree()).values())
            assert stability(G)==expected,(G.edges(),expected)
            alpha2+=1
    fcount=0
    for a,b,c,d in product(range(1,4),repeat=4):
        G,P=join_factors([nx.disjoint_union(nx.complete_graph(a),nx.complete_graph(b)),
                          nx.disjoint_union(nx.complete_graph(c),nx.complete_graph(d))])
        assert gamma(G)==2 and stability(G)==min(a,b,c,d)
        fcount+=1
    assert (jcount,binary,fcount,alpha2)==(256,624,81,172)
    print(f'PASS: {jcount} canonical atlas joins; {binary} binary join decompositions; '
          f'{fcount} four-clique join stability checks; {alpha2} alpha<=2 atlas graphs')
    G,P=join_factors([nx.complete_graph(2),nx.empty_graph(3)])
    assert gamma(G)==1 and stability(G)==2
    for v in P[1]:
        for S in [set()]+[{u} for u in G if u!=v]:
            H=G.subgraph(set(G)-S)
            assert H.degree(v)<len(H)-1
    print('PASS: p=1 witness K2 join independent triple')
    F=nx.complete_bipartite_graph(4,2); F.add_edge(1,6)
    H=nx.cycle_graph(7); G,P=join_factors([F,H])
    assert gamma(F)==3 and gamma(F.subgraph([1,4,5]))==1
    assert gamma(G)==3 and join_formula(G,P)==3
    print('PASS: connected-factor counterexample to 2025 Corollary 1(ii)(b)')

if __name__=='__main__':run()
