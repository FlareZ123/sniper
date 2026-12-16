import itertools, math, random
import networkx as nx

def recursive_decomp(G, cost):
    T=nx.DiGraph(); bags={}; regions={}
    def run(R,parent=None):
        u=len(bags); R=set(R); H=G.subgraph(R); W=sum(cost[v]**2 for v in R)
        best=None
        for k in range(1,len(R)+1):
            for S in itertools.combinations(sorted(R),k):
                b=sum(cost[v] for v in S)
                if best is not None and b>=best[0]: continue
                C=list(nx.connected_components(H.subgraph(R-set(S))))
                if all(3*sum(cost[v]**2 for v in A)<=2*W+1e-8 for A in C):best=(b,S,C)
        _,S,C=best; bags[u]=set(S); regions[u]=R; T.add_node(u)
        if parent is not None:T.add_edge(parent,u)
        for A in C:run(A,u)
    run(G.nodes)
    return T,bags,regions

def cut_size(G,A):return sum((u in A)!=(v in A) for u,v in G.edges)

def check(G,cost,T,bags,regions,K):
    H=nx.Graph();H.add_nodes_from(T)
    for u,v in T.edges:
        if cut_size(G,regions[v])>K:H.add_edge(u,v)
    groups=list(nx.connected_components(H)); own={v:i for i,S in enumerate(groups) for v in S}; Q=nx.DiGraph();Q.add_nodes_from(range(len(groups)))
    for u,v in T.edges:
        if own[u]!=own[v]:Q.add_edge(own[u],own[v])
    B={i:set().union(*(bags[u] for u in S)) for i,S in enumerate(groups)}
    host={v:i for i,A in B.items() for v in A}
    for i,S in enumerate(groups):
        roots=[u for u in S if not any(v in S for v in T.predecessors(u))];assert len(roots)==1
        root=roots[0];leaves=[u for u in S if not any(v in S for v in T.successors(u))]
        if len(S)>1:
            assert all(cut_size(G,regions[u])>K for u in leaves)
            assert sum(cut_size(G,regions[u]) for u in leaves)<=K+sum(G.degree(v) for v in B[i])
        M=sum(cost[v]**2 for v in regions[root]); L=len(leaves)
        assert sum(math.sqrt(sum(cost[v]**2 for v in regions[u])) for u in S)<=20*math.sqrt(M*L)+1e-8
        descendants=nx.descendants(Q,i)
        U=set().union(*(B[j] for j in descendants|{i})); assert cut_size(G,U)<=K or i==own[0]
        tunnels=0
        for a,b in G.edges:
            x,y=host[a],host[b]
            if x!=y:assert nx.has_path(Q,x,y) or nx.has_path(Q,y,x)
            if i not in (x,y) and i in nx.shortest_path(Q.to_undirected(),x,y):tunnels+=1
        assert tunnels<=K

def maximal_outerplanar(n,rng):
    G=nx.Graph();G.add_edges_from([(0,1),(1,2),(2,0)]);boundary=[(0,1),(1,2),(2,0)];T=nx.Graph();T.add_node(0); bags={0:{0,1,2}}; owner={frozenset(e):0 for e in boundary}
    for v in range(3,n):
        i=rng.randrange(len(boundary));a,b=boundary.pop(i);z=v-2;G.add_edges_from([(a,v),(b,v)]);T.add_edge(z,owner.pop(frozenset((a,b))));bags[z]={a,b,v}
        for e in [(a,v),(b,v)]:boundary.append(e);owner[frozenset(e)]=z
    return G,T,bags

def fragment(T, weights, r):
    chosen=set()
    def dfs(x,p):
        s=weights[x]
        for y in T[x]:
            if y!=p:s+=dfs(y,x)
        if s>r:chosen.add(x);return 0
        return s
    for C in nx.connected_components(T):dfs(next(iter(C)),None)
    assert (r+1)*len(chosen)<=sum(weights.values())
    return chosen

def outer_check(G,T,bags,r):
    Z0=fragment(T,{u:1 for u in T},r);q=len(Z0);b=max(1,math.ceil(math.sqrt(3*q)));F=T.subgraph(set(T)-Z0);Z1=fragment(F,{u:sum(v in Z0 for v in T[u]) for u in F},b)
    H=set().union(*(bags[u] for u in Z0|Z1));assert len(H)<=3*(q+len(Z1));assert len(Z1)<=b
    for C in nx.connected_components(G.subgraph(set(G)-H)):
        K=set().union(*(set(G[v]) for v in C))-C;assert K<=H
        assert len(C)<=r+2
        assert len(K)<=2*(b+len(Z1))
        assert cut_size(G,C)<=r+4*(b+len(Z1)) or not K

if __name__=='__main__':
    rng=random.Random(26); count=0
    graphs=[nx.path_graph(9),nx.star_graph(8),nx.cycle_graph(9),nx.grid_2d_graph(3,3),nx.wheel_graph(9)]
    for _ in range(8):graphs.append(maximal_outerplanar(rng.randint(6,10),rng)[0])
    for G in graphs:
        G=nx.convert_node_labels_to_integers(G)
        for lam in [1,math.sqrt(max(dict(G.degree()).values())),10]:
            cost={v:1+G.degree(v)/lam for v in G};T,bags,regions=recursive_decomp(G,cost)
            for K in range(1,len(G)+1):check(G,cost,T,bags,regions,K);count+=1
    count2=0
    for n in range(3,101):
        G,T,bags=maximal_outerplanar(n,rng)
        for r in [1,2,3,math.ceil(math.sqrt(3*n)),n]:outer_check(G,T,bags,r);count2+=1
    print('weighted contraction checks',count,'outerplanar fragmentation checks',count2)
