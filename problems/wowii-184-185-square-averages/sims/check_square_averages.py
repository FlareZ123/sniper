"""Integer diagnostics for WOWII 184-185. Python 3, NetworkX 3.4+."""
import itertools
import random
import networkx as nx

def exact_gamma_c(G):
    n=len(G)
    A=[sum(1<<j for j in G[i]) for i in range(n)]
    V=(1<<n)-1
    reach=[0]*(1<<n)
    best=n
    for s in range(1,1<<n):
        bit=s&-s
        i=bit.bit_length()-1
        reach[s]=reach[s^bit]|A[i]|bit
        k=s.bit_count()
        if k>=best or reach[s]!=V:
            continue
        q=s&-s
        seen=q
        while q:
            i=(q&-q).bit_length()-1
            q^=1<<i
            z=A[i]&s&~seen
            q|=z
            seen|=z
        if seen==s:
            best=k
    return best

def exact_b(G):
    for k in range(len(G),0,-1):
        if any(nx.is_bipartite(G.subgraph(S))
               for S in itertools.combinations(G,k)):
            return k
    raise AssertionError("empty graph")

def check(G):
    n=len(G)
    rows=[[(d+1)//2 for d in nx.single_source_shortest_path_length(G,r).values()] for r in G]
    ecc=[max(row) for row in rows]
    diam=max(ecc)
    delta=max(row.count(1) for row in rows)
    periph=[i for i in range(n) if ecc[i]==diam]
    s=sum(sum(rows[i]) for i in periph)
    z=len(periph)*(n-1)
    ss=sum(map(sum,rows))
    zz=n*(n-1)
    if delta<=n-2:
        assert (delta-n-2)*z+2*s<=0
        assert (delta-n-2)*zz+2*ss<=0
    if (delta-n-1)*z+2*s<=0 and (delta-n-1)*zz+2*ss<=0:
        return
    G=nx.convert_node_labels_to_integers(G)
    lhs=n-exact_gamma_c(G)+exact_b(G)
    assert (delta-lhs)*z+2*s<=0, (list(G.edges()),lhs,delta,s,z)
    assert (delta-lhs)*zz+2*ss<=0, (list(G.edges()),lhs,delta,ss,zz)

def main():
    count=0
    for G in nx.graph_atlas_g():
        if len(G)>=3 and nx.is_connected(G):
            check(G)
            count+=1
    print("atlas",count,"PASS")
    rng=random.Random(18451)
    for i in range(25000):
        n=rng.randrange(8,17)
        G=nx.random_labeled_tree(n,seed=rng.randrange(2**32))
        for _ in range(rng.randrange(n+1)):
            a,b=rng.sample(range(n),2)
            G.add_edge(a,b)
        check(G)
        if i%5000==4999:
            print("random",i+1,"PASS",flush=True)

if __name__=="__main__":
    main()
