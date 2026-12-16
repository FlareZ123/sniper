import networkx as nx
from avm_tricyclic import counts, canonical, add
from avm_odd_kernels import graph
from itertools import combinations

def adj(G):
    G=nx.convert_node_labels_to_integers(G); return tuple(sum(1<<j for j in G[i]) for i in range(len(G)))

def rm(G):
    for C in nx.connected_components(G):
        H=G.subgraph(C); n=len(C)
        if n%2:return False
        if H.number_of_edges()==n*(n-1)//2:continue
        if nx.is_bipartite(H):
            X,Y=nx.bipartite.sets(H)
            if len(X)==len(Y) and H.number_of_edges()==len(X)*len(Y):continue
        return False
    return True

def expose(G):
    return {v for v in G if 2*len(nx.max_weight_matching(G.subgraph(set(G)-{v}),maxcardinality=True))==len(G)-1}

K=[(2,[(0,1)]*3,[(1,2,3),(2,2,2),(1,3,4)]),
   (3,[(0,1),(0,2),(0,2),(1,2),(1,2)],[(1,1,2,1,2),(1,1,3,1,3)]),
   (4,[(0,1),(0,1),(0,2),(1,3),(2,3),(2,3)],[(1,2,1,1,1,3)]),
   (4,[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)],[(1,1,1,1,1,2),(1,1,1,1,1,4),(1,1,1,2,2,2),(1,1,2,3,1,1)])]
base={(len(a),canonical(a)) for B,E,LL in K for L in LL for a in [graph(B,E,L)]}
for n in (3,5,7):base.add((n,canonical(adj(nx.cycle_graph(n)))))

def grammar(G):
    n=len(G)
    if n%2==0:return False
    if n==1:return True
    cuts=list(nx.articulation_points(G))
    if not cuts:return (n,canonical(adj(G))) in base
    v=cuts[0]; comps=list(nx.connected_components(G.subgraph(set(G)-{v})))
    H=[G.subgraph(C) for C in comps]
    N=[set(G[v])&C for C in comps]
    if all(rm(h) for h in H):return True
    if len(H)!=2 or not all(grammar(h) for h in H):return False
    if any(not rm(h.subgraph(set(h)-{x})) for h,S in zip(H,N) for x in S):return False
    return any(expose(h)<=S for h,S in zip(H,N))

if __name__=='__main__':
    total=0
    old=[{0:(0,)}]+[{} for _ in range(3)]
    for n in range(1,10):
        if n>1:
            new=[{} for _ in range(4)]
            for c,gg in enumerate(old):
                for a in gg.values():
                    for d in range(1,min(n-1,4-c)+1):
                        for S in combinations(range(n-1),d):
                            b=add(a,S);new[c+d-1].setdefault(canonical(b),b)
            old=new
        if n%2==0:continue
        for c,gg in enumerate(old):
            for a in gg.values():
                G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from((i,j) for i in range(n) for j in range(i) if a[i]>>j&1)
                assert grammar(G)==(set(counts(a))=={n//2}),(n,c,a)
                total+=1
    print('grammar checked',total)
