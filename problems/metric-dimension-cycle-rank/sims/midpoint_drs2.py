"""Exact all-length midpoint reduction and strict-root peak construction."""
import argparse,itertools as it,random
import networkx as nx


def normalized(v):
    z=v[0];return tuple(w-z for w in v)


def formula(G,D,S,L):
    base={u:tuple(L*D[u][s] for s in S) for u in G}
    codes={normalized(v) for v in base.values()}
    if len(codes)!=len(G):return False
    for u,v in G.edges():
        a,b=base[u],base[v]
        for t in range(1,L):
            c=normalized(tuple(min(x+t,y+L-t) for x,y in zip(a,b)))
            if c in codes:return False
            codes.add(c)
    return True


def odd_criterion(G,D,S):
    if len({normalized(tuple(D[u][s] for s in S)) for u in G})!=len(G):return False
    for u in G:
        seen=set()
        for v in G[u]:
            closer=tuple(D[v][s]<D[u][s] for s in S)
            if not any(closer) or all(closer) or closer in seen:return False
            seen.add(closer)
    return True


def expand(G,length):
    H=nx.Graph();H.add_nodes_from(G);P={};k=max(G)+1
    for u,v in G.edges():
        u,v=sorted((u,v));L=length[u,v];p=[u]+list(range(k,k+L-1))+[v];k+=L-1
        H.add_edges_from(zip(p,p[1:]));P[u,v]=p
    return H,P


def bfs_drs(H,S):
    ds=[nx.single_source_shortest_path_length(H,s) for s in S]
    return len({normalized(tuple(d[x] for d in ds)) for x in H})==len(H)


def strict_peaks(K,length,r):
    W=K.copy()
    for u,v in K.edges():W[u][v]['w']=length[tuple(sorted((u,v)))]
    h=nx.single_source_dijkstra_path_length(W,r,weight='w')
    parents={u:[v for v in W[u] if h[v]+W[u][v]['w']==h[u]] for u in K if u!=r}
    if any(len(p)!=1 for p in parents.values()):return None
    tree={tuple(sorted((u,p[0]))) for u,p in parents.items()}
    # Scale to half units, so every interior balanced point is an actual vertex.
    G,P=expand(K,{e:2*w for e,w in length.items()});peaks=[]
    for u,v in P:
        if (u,v) in tree:continue
        t=length[u,v]+h[v]-h[u]
        assert 0<t<2*length[u,v]
        peaks.append(P[u,v][t])
    assert len(peaks)==K.number_of_edges()-len(K)+1
    # The midpoint reduction tests every point of the real graph by doubling this grid.
    H,_=expand(G,{tuple(sorted(e)):2 for e in G.edges()})
    return G,H,peaks


def main(seed,trials):
    rng=random.Random(seed);subsets=evenpass=oddpass=oddonly=actual=0
    for G in nx.graph_atlas_g():
        if not len(G) or not nx.is_connected(G):continue
        D=dict(nx.all_pairs_shortest_path_length(G))
        for k in range(1,len(G)+1):
            for S in it.combinations(G,k):
                even=formula(G,D,S,2);odd=odd_criterion(G,D,S)
                assert not even or odd
                for L in (3,4,5,6,7,8,9):assert formula(G,D,S,L)==(odd if L%2 else even),(list(G.edges()),S,L)
                subsets+=1;evenpass+=even;oddpass+=odd;oddonly+=odd and not even
                if rng.randrange(100)==0:
                    L=rng.randint(1,9);H,_=expand(G,{tuple(sorted(e)):L for e in G.edges()})
                    assert bfs_drs(H,S)==formula(G,D,S,L);actual+=1
    peakcases=0;gates=0;codes=0
    for k in range(trials):
        n=rng.randint(3,14);K=nx.gnp_random_graph(n,rng.uniform(.25,.65),seed=rng.randrange(2**32))
        if not nx.is_biconnected(K):continue
        length={tuple(sorted(e)):rng.randint(1,12) for e in K.edges()};r=rng.choice(list(K));p=strict_peaks(K,length,r)
        if p is None:continue
        G,H,P=p;peakcases+=1
        others=sorted(set(G)-set(P)-{r});assert others
        for b in [rng.choice(others),rng.choice(P),rng.choice(list(set(G)-{r}))]:
            M={r,b,*P}
            if b in P:M.add(rng.choice(others))
            assert len(M)<=K.number_of_edges()-len(K)+3
            assert bfs_drs(H,sorted(M)),(list(K.edges()),length,r,b,P)
            gates+=1;codes+=len(H)
    print('PASS',subsets,'atlas mark sets;',evenpass,'even/continuum;',oddpass,'odd;',oddonly,'odd-only;',actual,'expanded BFS checks')
    print('PASS',peakcases,'strict-root weighted graphs;',gates,'gate placements;',codes,'doubled-grid exact BFS codes')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=20261215);ap.add_argument('--trials',type=int,default=1000);a=ap.parse_args();main(a.seed,a.trials)
