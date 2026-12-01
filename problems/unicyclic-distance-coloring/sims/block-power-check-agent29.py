import networkx as nx

def chrom(G):
    n=len(G)
    if n==0: return 0
    vs=list(G); ids={v:i for i,v in enumerate(vs)}
    A=[sum(1<<ids[w] for w in G[v]) for v in vs]
    lower=len(nx.algorithms.approximation.clique.maximum_independent_set(nx.complement(G)))
    upper=1+max(nx.coloring.greedy_color(G,strategy='saturation_largest_first').values())
    def can(q):
        forbidden=[0]*n
        def go(left,used):
            if not left: return True
            v=max((i for i in range(n) if left>>i&1),key=lambda i:(forbidden[i].bit_count(),(A[i]&left).bit_count()))
            allowed=((1<<min(q,used+1))-1)&~forbidden[v]
            rest=left^(1<<v)
            while allowed:
                c=allowed&-allowed;allowed^=c;changed=[];z=A[v]&rest
                while z:
                    b=z&-z;z^=b;i=b.bit_length()-1
                    if not forbidden[i]&c: forbidden[i]|=c;changed.append(i)
                if go(rest,max(used,c.bit_length())):return True
                for i in changed:forbidden[i]^=c
            return False
        return go((1<<n)-1,0)
    return next(q for q in range(max(1,lower),upper+1) if can(q))

def check(G):
    D=dict(nx.all_pairs_shortest_path_length(G));blocks=list(nx.biconnected_components(G))
    assert len(G)>1
    uni=G.number_of_edges()==len(G)
    if uni: C=nx.cycle_basis(G)[0];depth={x:min(D[x][c] for c in C) for x in G}
    for k in range(1,nx.diameter(G)+2):
        P=nx.power(G,k);q=chrom(P);m=k//2
        assert q==max(chrom(P.subgraph([x for x in G if min(D[x][b] for b in B)<=m])) for B in blocks)
        if uni:
            if k%2==0:B=max(sum(D[x][v]<=m for x in G) for v in G)
            else:B=max(sum(min(D[x][u],D[x][v])<=m for x in G) for u,v in G.edges)
            core=[x for x in G if depth[x]< (k+1)//2]
            assert q==max(B,chrom(P.subgraph(core)))
    return nx.diameter(G)+1,uni

if __name__=='__main__':
    cases=unicyclic=graphs=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G):continue
        c,u=check(G);cases+=c;unicyclic+=u;graphs+=1
    print('atlas graphs',graphs,'graph-power cases',cases,'unicyclic graphs',unicyclic)
