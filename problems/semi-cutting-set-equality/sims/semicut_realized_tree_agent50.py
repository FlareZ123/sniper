from semicut_rank_agent50 import *
from itertools import combinations

def rank(V,edgepairs):
    p={v:v for v in V}
    def root(v):
        while p[v]!=v:v=p[v]
        return v
    r=0
    for u,v in edgepairs:
        a,b=root(u),root(v)
        if a!=b:p[a]=b;r+=1
    return r

def check(V,E,T,D,H):
    F={i for i,e in E.items() if e[3]};B=[i for i in E if i not in F];t0=next(iter(T));root_edges=[(t0,t) for t in T if t!=t0]
    valid=[]
    for S in combinations(B,len(V)-len(T)):
        if rank(V,[E[i][:2] for i in S]+root_edges)!=len(V)-1:continue
        if rank(V,[E[i][:2] for i in S]+[E[i][:2] for i in F])!=len(V)-1:continue
        subE={i:E[i] for i in S};d=distances(V,subE)
        ST=distances(V,{i:E[i] for i in set(S)|F})
        root={v:next(t for t in T if d[v][t]<INF) for v in V}
        if any(ST[root[E[i][0]]][root[E[i][1]]]!=D[root[E[i][0]]][root[E[i][1]]] for i in F):continue
        valid.append(frozenset(S))
    assert valid
    return None

def run():
    rng=Random(311);cases=0
    def test(V,E,T,D=None,H=None):
        nonlocal cases
        if D is None:D=distances(V,E);H=distances(V,E,True)
        if not all(D[a][b]<H[a][b] for a,b in combinations(T,2)):return
        F={i for i,e in E.items() if e[3]}
        if len(F)!=len(T)-1:return
        cases+=1
        check(V,E,T,D,H)
    for G in nx.graph_atlas_g():
        n=len(G)
        if not 2<=n<=6 or not nx.is_connected(G):continue
        es=list(G.edges());V=set(G)
        for k in range(2,n+1):
            for fs in combinations(range(len(es)),k-1):
                E={i:(u,v,1,i in fs) for i,(u,v) in enumerate(es)}
                D,H=distances(V,E),distances(V,E,True)
                for T in combinations(V,k):
                    test(V,E,set(T),D,H)
    print('atlas pass',cases,flush=True)
    for _ in range(50000):
        n=rng.randrange(2,9);V=set(range(n));es=[]
        for v in range(1,n):es.append((v,rng.randrange(v),rng.randrange(1,15)))
        for j in range(rng.randrange(0,n)):
            u,v=rng.sample(range(n),2);es.append((u,v,rng.randrange(1,15)))
        k=rng.randrange(2,n+1);T=set(rng.sample(sorted(V),k));fs=set(rng.sample(range(len(es)),k-1))
        E={i:(u,v,w,i in fs) for i,(u,v,w) in enumerate(es)}
        test(V,E,T)
    print('random pass',cases,flush=True)
if __name__=='__main__':run()
