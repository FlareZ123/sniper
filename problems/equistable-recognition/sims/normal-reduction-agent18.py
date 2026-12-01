import networkx as nx
from itertools import product,combinations

def normal(G):
    nodes=list(G); idx={v:i for i,v in enumerate(nodes)}
    mask=lambda s:sum(1<<idx[v] for v in s)
    C=[mask(s) for s in nx.find_cliques(G)]
    S=[mask(s) for s in nx.find_cliques(nx.complement(G))]
    full=(1<<len(nodes))-1
    hit=[sum(1<<i for i,s in enumerate(S) if s&c) for c in C]
    byv=[[i for i,c in enumerate(C) if c>>v&1] for v in range(len(nodes))]
    from functools import lru_cache
    @lru_cache(None)
    def union(T):
        u=0
        while T:
            t=T&-T;u|=S[t.bit_length()-1];T^=t
        return u
    @lru_cache(None)
    def dfs(U,T):
        if U==full:return True
        if union(T)!=full:return False
        v=min((v for v in range(len(nodes)) if not U>>v&1),key=lambda v:len(byv[v]))
        return any(dfs(U|C[i],T&hit[i]) for i in byv[v] if union(T&hit[i])==full)
    return dfs(0,(1<<len(S))-1)

def gadget():
    G=nx.Graph();G.add_edges_from([(0,1),(1,2),(2,3),(3,4),(4,0),(1,5)])
    assert not normal(G)
    F=[{1,5},{2,3},{3,4}]
    for p,z in [(0,0),(0,1),(1,0)]:
        sets=[]
        for k in range(7):
            for s in combinations(range(6),k):
                if int(0 in s)!=p or int(1 in s)!=z:continue
                if any(G.has_edge(u,v) for u,v in combinations(s,2)):continue
                if all(set(s)&f for f in F):sets.append(set(s))
        assert sets
        print((p,z),sets)
        if not p and not z: assert set.union(*sets)=={2,3,4,5}

def build(H):
    Q=nx.cartesian_product(H,nx.complete_graph(3));C=list(nx.find_cliques(Q))
    F=nx.Graph(Q);z=('z',);F.add_node(z);cliques=[];markers=[];gads=[]
    for i,c in enumerate(C):
        p=('p',i);b=('b',i);t=('t',i);d=('d',i);e=('e',i)
        F.add_edges_from((p,v) for v in c);F.add_edges_from([(p,z),(z,b),(b,t),(t,d),(d,p),(z,e)])
        cliques.extend([set(c)|{p},{z,e},{b,t},{t,d}]);markers.append(p);gads.append((b,t,d,e))
    return F,z,cliques,markers,gads,C

def colorings(H):
    n=len(H);nodes=list(H)
    for a in product(range(3),repeat=n):
        f=dict(zip(nodes,a))
        if all(f[u]!=f[v] for u,v in H.edges()):yield {(v,c) for v,c in f.items()}

def check_yes(H):
    F,z,cliques,markers,gads,C=build(H);sol=next(colorings(H));S=[]
    S.append(sol|{z}|{t for b,t,d,e in gads})
    S.append(set(markers)|{q for b,t,d,e in gads for q in (t,e)})
    for shift in range(3):
        S.append({(v,(c+shift)%3) for v,c in sol}|{q for b,t,d,e in gads for q in (b,d,e)})
    assert set.union(*cliques)==set(F) and set.union(*S)==set(F)
    for c in cliques:assert all(F.has_edge(u,v) for u,v in combinations(c,2))
    for s in S:assert all(not F.has_edge(u,v) for u,v in combinations(s,2)) and all(s&c for c in cliques)
    return len(F),len(cliques),len(S)

if __name__=='__main__':
    gadget(); print('yes triangle',check_yes(nx.complete_graph(3)))
    H=nx.Graph([(0,1),(1,2),(2,0),(0,3),(3,4),(4,0)]);print('yes bowtie',check_yes(H))
    print('PASS')
