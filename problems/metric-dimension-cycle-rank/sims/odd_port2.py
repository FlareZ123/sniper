"""Lift an even matching-midpoint certificate to every odd uniform length."""
import argparse,random,itertools as it,collections
import networkx as nx
from parallel_port2 import data,criterion,uniform_profile,brute,perfect


def orient(K,M):
    assert nx.is_connected(K) and all(K.degree(u)==3 for u in K) and not any(nx.triangles(K).values())
    M=[tuple(sorted(e)) for e in M];idx={u:A for A,P in enumerate(M) for u in P};assert len(idx)==len(K)
    D=dict(nx.all_pairs_shortest_path_length(K));F={u:tuple(min(D[u][v] for v in P) for P in M) for u in K}
    for A,(u,v) in enumerate(M):
        N=lambda w:{idx[z] for z in K[w] if idx[z]!=A}
        if N(u)==N(v):return None
        assert len(N(u))==len(N(v))==2
    groups=collections.defaultdict(list)
    for u,v in K.edges():
        A,B=idx[u],idx[v]
        if A==B:continue
        if A>B:A,B,u,v=B,A,v,u
        groups[A,B].append((u,v))
    high={}
    for (A,B),es in groups.items():
        if len(es)==1:continue
        assert len(es)==2 and len({u for u,v in es})==len({v for u,v in es})==2
        assert A not in high and B not in high # local port condition makes double links disjoint
        u,v=es[0];x,y=es[1]
        f=tuple(min(a,b) for a,b in zip(F[u],F[v]));g=tuple(min(a,b) for a,b in zip(F[x],F[y]))
        if f==g:return None
        if any(a<b for a,b in zip(f,g)):high[A]=u;high[B]=v
        else:high[A]=x;high[B]=y
    for A,(u,v) in enumerate(M):high.setdefault(A,v)
    assert uniform_profile(K,M)
    return [int(high[A]==u) for A,(u,v) in enumerate(M)]


def trial(K,M):
    bits=orient(K,M)
    if bits is None:return None
    n=0
    for L in (3,5,7,11):
        ls={tuple(sorted(e)):L for e in K.edges()};D=data(K,M,ls);p=[L//2+b for b in bits]
        assert criterion(D,p),(K.edges(),M,bits,L)
        ok,sz=brute(K,M,ls,p);assert ok;n+=sz
    return n


def prism(n):
    K=nx.circular_ladder_graph(n)
    if n%2==0:M=[(i,i+1) for i in range(0,n,2)]+[(n+i,n+(i+1)%n) for i in range(1,n,2)]
    else:M=[(0,n)]+[(i,i+1) for i in range(1,n,2)]+[(n+i,n+i+1) for i in range(1,n,2)]
    return K,[tuple(sorted(e)) for e in M]


def main(seed,trials):
    rng=random.Random(seed);good=total=codes=graphs=pc=0
    for n in range(4,51):
        G,M=prism(n);r=trial(G,M);assert r is not None;good+=1;total+=1;codes+=r
    print('PASS 47 explicit prisms',codes,'expanded vertices',flush=True)
    for i in range(trials):
        G=nx.random_regular_graph(3,rng.choice([6,8,10,12,14,16,18,20,22]),seed=rng.randrange(2**32))
        if not nx.is_biconnected(G) or any(nx.triangles(G).values()):continue
        graphs+=1
        for _ in range(4):
            for u,v in G.edges():G[u][v]['rw']=rng.randrange(1000)
            M=sorted(tuple(sorted(e)) for e in nx.max_weight_matching(G,maxcardinality=True,weight='rw'))
            assert len(M)*2==len(G);total+=1
            r=trial(G,M)
            if r is not None:
                good+=1;codes+=r
                idx={u:A for A,P in enumerate(M) for u in P};pairs=collections.Counter(tuple(sorted((idx[u],idx[v]))) for u,v in G.edges() if idx[u]!=idx[v]);pc+=any(n>1 for n in pairs.values())
    print('PASS',graphs,'random triangle-free cubic kernels;',total,'total matching cases;',good,'accepted;',pc,'random accepted with parallel links;',codes,'expanded vertices',flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=20261215);ap.add_argument('--trials',type=int,default=1000);a=ap.parse_args();main(a.seed,a.trials)
