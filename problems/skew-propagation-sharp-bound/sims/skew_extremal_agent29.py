"""Exact diagnostic for Kingsley Conjecture 2.4.22 and sharp bipartite bound."""
import itertools
import networkx as nx

def trace(G,B):
    W=set(G)-set(B);r=[]
    while W:
        hit=set()
        for v in G:
            x=set(G[v])&W
            if len(x)==1:hit.update(x)
        if not hit:return None
        r.append(frozenset(hit));W-=hit
    return r

def family(m):
    G=nx.Graph([(0,1),(0,4),(1,2),(1,5),(2,3),(3,5),(4,5)])
    p=[3]+list(range(6,6+2*m))+[4]
    nx.add_path(G,p)
    return G,p,{2,p[2*m]},{0,3}

def skew_fort(G,F):
    return bool(F) and all(len(set(G[v])&F)!=1 for v in G)

def blow(G,r):
    H=nx.Graph()
    H.add_nodes_from((v,i) for v in G for i in range(r.get(v,1)))
    for u,v in G.edges():
        H.add_edges_from(((u,i),(v,j)) for i in range(r.get(u,1)) for j in range(r.get(v,1)))
    return H

def run():
    for m in range(101):
        G,p,B,C=family(m)
        seq=list(reversed(p[:2*m:2]))+[1,4]+list(reversed(p[1:2*m:2]))+[5,0]
        assert trace(G,B)==[frozenset({v}) for v in seq]
        assert len(trace(G,C))==m+2
        if m<=10:assert trace(G,[]) is None and all(trace(G,[v]) is None for v in G)
        fs=[{0,1,2,3,4},{0,2,5},{0,1,3,4,5},{1,2,3,4,5}]
        lifted=[(F|{p[i] for i in range(1,2*m+1) if p[i%2*(2*m+1)] in F}) for F in fs]
        assert all(skew_fort(G,F) for F in lifted) and not set.intersection(*lifted)
    print('101 arbitrary-order slow/fast schedules and lifted-fort certificates PASS')
    for m in range(4):
        G,p,B,C=family(m)
        for k in range(2,7):
            H=blow(G,{0:k-1})
            D={(v,0) for v in B}|{(0,i) for i in range(1,k-1)}
            assert len(D)==k and len(trace(H,D))==len(G)-2
    print('20 independent-twin extensions PASS')
    stats={};tested=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<2 or not nx.is_connected(G):continue
        for k in range(n+1):
            times=[]
            for B in itertools.combinations(G,k):
                z=trace(G,B);tested+=1
                if z is not None:times.append(len(z))
            if times:break
        if max(times)==n-k and n-k>1:stats[n]=stats.get(n,0)+1
        if nx.is_bipartite(G):assert 2*max(times)<=n-k
    print('Atlas minimum seed masks',tested,'connected saturation counts',stats)
    for r in range(1,21):
        for k in range(11):
            G=nx.path_graph(2*r)
            G.add_edges_from((1,j) for j in range(2*r,2*r+k))
            B=set(range(2*r,2*r+k))
            assert len(trace(G,B))==r and len(nx.max_weight_matching(G,maxcardinality=True))==r
    print('220 sharp bipartite/tree families PASS')

if __name__=='__main__':run()
