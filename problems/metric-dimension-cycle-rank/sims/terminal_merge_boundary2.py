"""Endpoint rounding when every pure terminal merge has two parents.
NetworkX 3.6.1; literal BFS tree endpoint checks and all normalized codes.
"""
import argparse
import itertools as it
import random
import networkx as nx


def layers(G,r):
    h=nx.single_source_shortest_path_length(G,r)
    lower={v:[u for u in G[v] if h[u]==h[v]-1] for v in G}
    upper={v:[u for u in G[v] if h[u]==h[v]+1] for v in G}
    Z={v for v in G if len(lower[v])>=2}
    H=nx.Graph((u,v) for u,v in G.edges() if h[u]==h[v])
    if any(upper[z] for z in Z): return None
    if any(z not in H and len(lower[z])!=2 for z in Z):return None
    return h,lower,Z,H


def construct(G,r,b,p,data=None):
    assert nx.is_biconnected(G) and len(G)>=3 and r!=b
    if data is None:data=layers(G,r)
    if data is None:return None
    h,lower,Z,H=data
    assert set(p)==Z and all(p[z] in lower[z] for z in Z)
    selected={}
    def key(u,v):return tuple(sorted((u,v)))
    for C in nx.connected_components(H):
        # A spanning tree suffices. Extra choices may create more marks.
        for u,v in nx.bfs_tree(H.subgraph(C),min(C)).edges():selected[key(u,v)]=v
        for u,v in H.subgraph(C).edges():selected.setdefault(key(u,v),u)
    for z in Z:
        for u in lower[z]:
            if u!=p[z]:selected[key(z,u)]=u if z in H or z==b else z
    T={key(v,lower[v][0]) for v in G if v!=r and v not in Z}|{key(z,p[z]) for z in Z}
    assert len(T)==len(G)-1
    assert set(selected)=={key(u,v) for u,v in G.edges()}-T
    assert len(selected)==G.number_of_edges()-len(G)+1
    assert all(v in e for e,v in selected.items())
    M={r,b}|set(selected.values())
    assert M & (set(G)-Z-{r})
    assert all(z in M for z in Z if z not in H)
    assert all(len(set(lower[z])-M)<=1 for z in Z if z in H)
    assert all(len(C-M)<=1 for C in nx.connected_components(H))
    D=dict(nx.all_pairs_shortest_path_length(G))
    codes={tuple(D[x][s]-h[x] for s in sorted(M)) for x in G}
    assert len(codes)==len(G),(list(G.edges()),r,b,p,sorted(M))
    assert all(any(D[x][s]+h[x]<=h[s]+1 for s in M if s!=r) for x in G)
    return M


def random_graph(rng):
    T=nx.Graph();T.add_node(0);L=[[0]];n=1
    for _ in range(rng.randint(1,5)):
        nxt=[]
        for u in L[-1]:
            for _ in range(rng.randint(2,4) if u==0 else rng.randint(0,3)):
                T.add_edge(u,n);nxt.append(n);n+=1
        if not nxt:break
        L.append(nxt)
    if n>100:return
    G=T.copy();h=nx.single_source_shortest_path_length(T,0);Z=[]
    for layer in L[1:]:
        if len(layer)<2:continue
        # both terminal pair matching and multi-incidence on intermediate vertices
        for _ in range(rng.randint(0,2*len(layer))):
            p=rng.sample(layer,rng.randint(2,min(len(layer),5)) if rng.random()<.3 else 2)
            G.add_edges_from((n,u) for u in p);h[n]=h[p[0]]+1;Z.append(n);n+=1
    H=[(u,v) for u,v in it.combinations(h,2) if h[u]==h[v] and rng.random()<.1]
    G.add_edges_from(H)
    # Force high-indegree sinks to have at least one horizontal neighbor, if possible.
    for z in Z:
        if len([u for u in G[z] if h[u]+1==h[z]])>2 and not any(h[u]==h[z] for u in G[z]):
            choices=[u for u in G if u!=z and h[u]==h[z]]
            if not choices:return
            G.add_edge(z,rng.choice(choices))
    if nx.is_biconnected(G):return G


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=20261215);ap.add_argument('--trials',type=int,default=5000);args=ap.parse_args()
    rng=random.Random(args.seed);atlas=large=codes=0;roots=0;high=0;horizontal=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_biconnected(G):continue
        for r in G:
            data=layers(G,r)
            if data is None:continue
            h,lower,Z,H=data;roots+=1
            for choices in it.product(*(lower[z] for z in sorted(Z))):
                p=dict(zip(sorted(Z),choices))
                for b in G:
                    if b==r:continue
                    construct(G,r,b,p,data);atlas+=1;codes+=len(G)
                    high+=any(len(lower[z])>2 for z in Z);horizontal+=bool(H)
    for _ in range(args.trials):
        G=random_graph(rng)
        if G is None:continue
        data=layers(G,0);assert data is not None
        h,lower,Z,H=data
        for _ in range(3):
            p={z:rng.choice(lower[z]) for z in Z};b=rng.choice(list(set(G)-{0}))
            construct(G,0,b,p,data);large+=1;codes+=len(G)
            high+=any(len(lower[z])>2 for z in Z);horizontal+=bool(H)
    print('PASS',atlas,'atlas parent/gate cases;',roots,'eligible atlas roots;',large,'random cases;',codes,'normalized codes;',high,'high-degree horizontal-sink cases;',horizontal,'horizontal cases')

if __name__=='__main__':main()
