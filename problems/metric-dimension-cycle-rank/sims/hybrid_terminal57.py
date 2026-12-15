"""Fixed-support hybrid theorem: binary pure sinks plus one higher-degree sink."""
import collections
import itertools
import random
import networkx as nx
from horizontal_shield57 import choose as old_certificate

def data(G,r,b,T,D,E):
    h=D[r]
    H=nx.Graph()
    H.add_edges_from(set(tuple(sorted(e)) for e in G.edges)-
                     set(tuple(sorted((v,p))) for v,p in T.items()))
    H0=H.copy()
    H0.remove_nodes_from(E)
    H0.remove_nodes_from(list(nx.isolates(H0)))
    C=[set(c) for c in nx.connected_components(H0)]
    horizontal={v for v in G if any(h[w]==h[v] for w in G[v])}
    sinks={v for v in G if all(h[w]<h[v] for w in G[v])}
    assert E<=sinks and not E&{r,b}
    assert sum(len(G[v])>=3 for v in E)<=1
    return h,H,H0,C,horizontal,sinks

def eligible(G,r,b,T,D,E,M0,info):
    h,H,H0,C,horizontal,sinks=info
    if any(len(c-M0)>1 for c in C):return False
    if any(sum(h[w]<h[v] and w not in M0 and w not in horizontal
               for w in G[v])>1 for v in set(G)-E):return False
    support=M0|horizontal
    for v in sorted(set(G)-E,key=lambda v:-h[v]):
        if any(h[w]>h[v] and w in support for w in G[v]):support.add(v)
    return all(v in support or sum(h[w]<h[v] for w in G[v])<=1
               for v in set(G)-E)

def check(G,r,b,T,D,E,M0,info,counts):
    if not eligible(G,r,b,T,D,E,M0,info):return
    h=D[r];B={v for v in E if len(G[v])==2};Z=E-B
    base=M0|B
    assert len(M0)<=info[2].number_of_edges()+2
    def dr(M):
        assert len(M)<=G.number_of_edges()-len(G)+3
        return len({tuple(D[s][x]-h[x] for s in sorted(M)) for x in G})==len(G)
    counts['eligible']+=1
    if not Z:
        assert dr(base),(list(G.edges),r,b,T,E,M0)
        counts['binary_only']+=1
        return
    z=next(iter(Z));Q=set(G[z])-{T[z]}
    ordinary=[q for q in Q if dr(base|{z}|(Q-{q}))]
    drop=dr(base|Q)
    assert ordinary or drop,(list(G.edges),r,b,T,E,M0)
    counts['higher']+=1
    counts['drop_only']+=not ordinary
    counts['ordinary_only']+=not drop
    counts['with_binary_sinks']+=bool(B)
    counts['nonterminal_higher']+=any(sum(h[w]<h[v] for w in G[v])>=2 and
                                    any(h[w]>h[v] for w in G[v]) for v in G)

def explicit():
    cases=[
      ([(0,1),(0,2),(0,6),(1,2),(1,3),(1,10),(2,3),(3,4),(3,9),(4,5),
        (4,12),(5,6),(5,7),(7,8),(8,9),(10,11),(11,12)],
       0,6,{1:0,2:0,3:2,4:5,5:6,6:0,7:5,8:9,9:3,10:1,11:10,12:11},
       {8,12},{0,2,3,4,6}),
      ([(0,1),(0,9),(1,2),(1,4),(1,9),(2,3),(3,4),(3,6),(3,10),(4,5),
        (5,6),(5,10),(6,7),(7,8),(8,9)],
       3,0,{0:1,1:4,2:3,4:3,5:4,6:3,7:6,8:7,9:1,10:3},
       {5},{0,2,3,8,9})]
    for edges,r,b,T,E,M0 in cases:
        G=nx.Graph(edges);D=dict(nx.all_pairs_shortest_path_length(G))
        assert nx.is_biconnected(G)
        assert all(D[r][v]==D[r][p]+1 for v,p in T.items())
        assert old_certificate(G,r,b,T,D) is None
        info=data(G,r,b,T,D,E);assert eligible(G,r,b,T,D,E,M0,info)
        cnt=collections.Counter();check(G,r,b,T,D,E,M0,info,cnt)
        assert cnt['eligible']==1
        print('STRICT HYBRID EXAMPLE',len(G),sorted(E),sorted(M0),dict(cnt),flush=True)

def run(G,r,b,T,D,counts,rng=None):
    h=D[r];sinks={v for v in G if all(h[w]<h[v] for w in G[v])}-{r,b}
    B={v for v in sinks if len(G[v])==2};Z=sinks-B
    Es=[B]+[B|{z} for z in Z]
    if rng and len(Es)>3:Es=rng.sample(Es,3)
    for E in Es:
        info=data(G,r,b,T,D,E);_,H,H0,C,horiz,sink=info
        free=[c for c in C if not c&{r,b} and H0.subgraph(c).number_of_edges()==len(c)-1]
        if rng is None:it=itertools.product(*(sorted(c) for c in free))
        else:it=(tuple(rng.choice(sorted(c)) for c in free) for _ in range(5))
        for holes in it:
            M0={r,b}|(set(H0)-set(holes));counts['choices']+=1
            check(G,r,b,T,D,E,M0,info,counts)

def atlas(limit=7):
    counts=collections.Counter()
    for G in nx.graph_atlas_g():
        if len(G)<3 or len(G)>limit or not nx.is_biconnected(G):continue
        D=dict(nx.all_pairs_shortest_path_length(G))
        for r in G:
            h=D[r];vs=[v for v in G if v!=r]
            for ps in itertools.product(*[[w for w in G[v] if h[w]==h[v]-1] for v in vs]):
                T=dict(zip(vs,ps))
                for b in vs:run(G,r,b,T,D,counts)
    print('ATLAS PASS',dict(counts),flush=True)

def seeded(attempts=10000):
    rng=random.Random(571245);counts=collections.Counter()
    for i in range(attempts):
        n=rng.randrange(8,26);G=nx.Graph();G.add_nodes_from(range(n))
        if i%2:
            a=rng.randrange(2,n-1);p=rng.uniform(.15,.55)
            G.add_edges_from((u,v) for u in range(a) for v in range(a,n) if rng.random()<p)
        else:
            cyc=rng.randrange(3,n+1);G.add_edges_from((u,(u+1)%cyc) for u in range(cyc));j=cyc
            while j<n:
                u,v=rng.sample(range(j),2);m=rng.randrange(1,min(4,n-j)+1)
                path=[u,*range(j,j+m),v];G.add_edges_from(zip(path,path[1:]));j+=m
            for _ in range(rng.randrange(8)):G.add_edge(*rng.sample(range(n),2))
        if not nx.is_biconnected(G):continue
        D=dict(nx.all_pairs_shortest_path_length(G));r,b=rng.sample(list(G),2);h=D[r]
        T={v:rng.choice([w for w in G[v] if h[w]==h[v]-1]) for v in G if v!=r}
        run(G,r,b,T,D,counts,rng)
    print('SEEDED PASS',dict(counts),flush=True)

if __name__=='__main__':
    explicit();atlas();seeded()
