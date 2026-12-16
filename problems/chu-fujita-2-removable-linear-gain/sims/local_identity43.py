"""Finite diagnostics for the line-graph marginal identity, not proof."""
import itertools
import random
import networkx as nx

def edge(u,v):return tuple(sorted((u,v)))

def reduce(G,D):
    T=G.copy();T.remove_edges_from(D)
    S=set(itertools.chain.from_iterable(D)); H=nx.MultiGraph();H.add_nodes_from(set(G)-S)
    for u in H:
        for v in T[u]:
            prev,cur=u,v; k=0
            while cur in S:
                x,y=T[cur];prev,cur=cur,(y if x==prev else x);k+=1
                if k>len(S):raise ValueError('cycle')
            if u<cur:H.add_edge(u,cur)
            elif u==cur:return None
    if any(d!=3 for _,d in H.degree()) or len(H.edges)!=len(set(edge(a,b) for a,b in H.edges())):return None
    H=nx.Graph(H)
    return H if nx.is_connected(H) and nx.edge_connectivity(H)>=3 else None

def essential4(G):
    if nx.edge_connectivity(G)<3:return False
    n=len(G); nodes=list(G); masks=[sum(1<<j for j in G[i]) for i in range(n)]
    for k in range(2,n//2+1):
        for X in itertools.combinations(nodes,k):
            b=sum(1<<i for i in X)
            if sum((masks[i]&~b).bit_count() for i in X)<=3:return False
    return True

def main():
    rng=random.Random(431230); graphs=centers=entries=opposite=0
    for n in range(8,19,2):
        accepted=0
        for _ in range(500):
            G=nx.random_regular_graph(3,n,seed=rng.randrange(2**32))
            if not nx.is_connected(G) or not essential4(G):continue
            es=[edge(u,v) for u,v in G.edges()];adj={e:set(f for f in es if e!=f and set(e)&set(f)) for e in es}
            for f in es:
                u,v=f; a,b=sorted(set(G[u])-{v});c,d=sorted(set(G[v])-{u})
                good=0
                for pairs in [[[(u,a),(v,c)],[(u,b),(v,d)]],[[(u,a),(v,d)],[(u,b),(v,c)]]]:
                    if any(len(set(itertools.chain.from_iterable(D)))!=4 for D in pairs):continue
                    if any(reduce(G,D) is None for D in pairs):continue
                    good+=1
                    for e in es:
                        s=0
                        for D in pairs:
                            S=set(itertools.chain.from_iterable(D))
                            if e in [edge(*x) for x in D]:s+=9
                            elif not (set(e)&S):s+=2
                        expected=4+4*(f==e)+7*(e in adj[f])-2*len(adj[f]&adj[e])
                        assert s==expected,(G.edges(),f,e,D,s,expected)
                        entries+=1
                        if e!=f and e not in adj[f] and len(adj[f]&adj[e])==2:opposite+=1
                assert good,(n,f)
                centers+=1
            graphs+=1;accepted+=1
            if accepted>=8:break
        assert accepted==8,(n,accepted)
        print(n,accepted,flush=True)
    print(dict(graphs=graphs,centers=centers,marginal_entries=entries,opposite_4cycle_entries=opposite))

if __name__=='__main__':main()
