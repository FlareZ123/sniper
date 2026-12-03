import networkx as nx
from itertools import combinations
import random

def leaf_plus_bipartite(G):
    n=len(G)
    if n==2:return 4
    g=next(k for k in range(1,n+1) if any(nx.is_connected(G.subgraph(S)) and all(v in S or any(u in G[v] for u in S) for v in G) for S in combinations(G,k)))
    b=next(k for k in range(n,0,-1) if any(nx.is_bipartite(G.subgraph(S)) for S in combinations(G,k)))
    return n-g+b

def target(n,D):
    if D==1:return 2 if n==2 else 1
    if D==2:return 1 if n<5 else 0
    if D==3:return 3 if n<6 else 1
    if D==4:return 1 if n<8 else 0
    return 3 if D%2 else 2

def distances(G):
    d=dict(nx.all_pairs_shortest_path_length(G)); e={v:max(x.values()) for v,x in d.items()};return d,e,max(e.values())

def tval(d,e,D,p,q):
    a=D-(D-1)%q
    B={v for v in d if e[v]>=a}
    return len(d)-max(sum(d[v][w]<=p for w in B) for v in B)

def inflate(G,v,n):
    G=G.copy()
    while len(G)<n:
        u=max(G)+1
        G.add_edges_from((u,w) for w in [v,*list(G[v])])
    return G

atlas=0
for G in nx.graph_atlas_g():
    if len(G)<2 or not nx.is_connected(G):continue
    d,e,D=distances(G);h=leaf_plus_bipartite(G)-len(G);t=tval(d,e,D,2,2)
    assert h+1+t-D>=target(len(G),D),(G.edges(),h,t,D)
    atlas+=1
witnesses=0
for D in range(1,9):
    for n in range(D+1,min(13,D+6)):
        if D==1:G=nx.complete_graph(n)
        elif D==2 and n>=5:G=inflate(nx.cycle_graph(5),0,n)
        elif D==3 and n>=6:G=inflate(nx.cycle_graph(6),0,n)
        elif D==4 and n>=8:
            G=nx.cycle_graph(6);G.add_edges_from([(6,0),(6,1),(6,7)]);G=inflate(G,0,n)
        else:G=inflate(nx.path_graph(D+1),0,n)
        d,e,D0=distances(G);assert D0==D
        h=leaf_plus_bipartite(G)-n;t=tval(d,e,D,2,2)
        assert h+1+t-D==target(n,D),(n,D,h,t)
        witnesses+=1
rng=random.Random(2362);metric=0;sharp=0
for D in range(4,33):
    G=inflate(nx.path_graph(D+1),0,D+1+rng.randrange(0,7));d,e,D0=distances(G);assert D==D0
    for p in range(1,D//4+1):
        for q in range(1,2*D+1):
            s=(D-1)%q;t=tval(d,e,D,p,q)
            assert t==D-min(s,2*p),(D,p,q,t)
            sharp+=1
for _ in range(300):
    n=rng.randrange(8,40);G=nx.from_prufer_sequence([rng.randrange(n) for _ in range(n-2)])
    if rng.random()<.5:
        for _ in range(rng.randrange(1,5)):G.add_edge(*rng.sample(range(n),2))
    d,e,D=distances(G)
    for p in range(1,D//4+1):
        for q in [1,2,3,4,5,8,12,2*D]:
            t=tval(d,e,D,p,q);assert t>=D-min((D-1)%q,2*p),(D,p,q,t)
            metric+=1
print(f'PASS atlas {atlas}; exact square witnesses {witnesses}; sharp mixed-power path cases {sharp}; random metric cases {metric}')
