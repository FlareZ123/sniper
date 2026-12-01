"""Exact regression checks for the cactus SPI minimum theorem."""
import networkx as nx,random

def blocks(G):
    return list(nx.biconnected_components(G))
def iscactus(G):
    return all(len(B)==2 or (len(G.subgraph(B).edges)==len(B) and
              all(d==2 for v,d in G.subgraph(B).degree())) for B in blocks(G))
def spi(G):
    D=dict(nx.all_pairs_shortest_path_length(G))
    return sum(sum(D[z][u]<D[z][v] for z in G)**2+
               sum(D[z][v]<D[z][u] for z in G)**2 for u,v in G.edges)
def weighted_wiener(G):
    H=G.copy(); bridges=set(map(frozenset,nx.bridges(G)))
    for u,v in H.edges:H[u][v]['w']=1 if frozenset((u,v)) in bridges else 2
    return sum(sum(row.values()) for _,row in nx.all_pairs_dijkstra_path_length(H,weight='w'))//2
def predicted(n,t):
    p=2*((n-1)//2)-2*(t-1)
    base=(2*n**3-3*n*n+n)//3
    return base if t==0 else base-2*(t-1)*(n-1)-p*(p*p-3*p+6*n-4)//6
def isextremal(G):
    n=len(G); t=len(G.edges)-n+1; bs=blocks(G)
    if t==0:return max(dict(G.degree()).values(),default=0)<=2
    p=2*((n-1)//2)-2*(t-1)
    if sorted(len(B) for B in bs)!=sorted([p+1]+[3]*(t-1)+[2]*((n-1)%2)):return False
    cuts=set(nx.articulation_points(G))
    if any(sum(v in B for B in bs)>2 for v in cuts):return False
    for B in bs:
        cc=list(B&cuts)
        if len(cc)>2:return False
        if len(cc)==2 and nx.shortest_path_length(G.subgraph(B),*cc)!=len(B)//2:return False
    return True

def check(G):
    n=len(G);t=len(G.edges)-n+1;S=spi(G)
    o=sum(len(B)>=3 and len(B)%2 for B in blocks(G))
    assert S==(len(G.edges)-o)*n*n-2*weighted_wiener(G)
    P=predicted(n,t)
    assert S>=P,(n,t,S,P)
    assert (S==P)==isextremal(G),(n,t,S,P,sorted(G.edges()))

def random_cactus(n,rng):
    G=nx.Graph();G.add_node(0)
    while len(G)<n:
        v=rng.choice(list(G));s=len(G);p=rng.randint(1,min(9,n-s));new=list(range(s,s+p))
        if p==1:G.add_edge(v,new[0])
        else:nx.add_cycle(G,[v]+new)
    return G

def chain(n,t,rng):
    if t==0:return nx.path_graph(n)
    p=2*((n-1)//2)-2*(t-1);ps=[p]+[2]*(t-1)+[1]*((n-1)%2);rng.shuffle(ps)
    G=nx.Graph();G.add_node(0);v=0
    for p in ps:
        s=len(G);new=list(range(s,s+p));B=[v]+new
        if p==1:G.add_edge(v,new[0])
        else:nx.add_cycle(G,B)
        v=B[len(B)//2]
    return G
if __name__=='__main__':
    N=0
    for G in nx.graph_atlas_g():
        if len(G)<1 or not nx.is_connected(G) or not iscactus(G):continue
        check(G);N+=1
    print('atlas cacti',N)
    rng=random.Random(292926)
    for i in range(500):check(random_cactus(rng.randint(2,55),rng))
    print('random cacti 500')
    C=0
    for n in range(2,71):
        for t in range((n-1)//2+1):
            G=chain(n,t,rng);assert spi(G)==predicted(n,t);assert isextremal(G);C+=1
    print('explicit extremal chains',C)
