from semicut_rank_agent50 import *
from itertools import combinations

def rank(T,edges):
    p={v:v for v in T}
    def root(v):
        while p[v]!=v:v=p[v]
        return v
    r=0
    for u,v in edges:
        a,b=root(u),root(v)
        if a!=b:p[a]=b;r+=1
    return r

def run():
    rng=Random(226)
    cases=0
    def test(V,E,T,D=None,H=None):
        nonlocal cases
        if D is None:D=distances(V,E);H=distances(V,E,True)
        pairs=list(combinations(sorted(T),2))
        if not all(D[a][b]<H[a][b] for a,b in pairs):return
        FS=[e for e,(u,v,w,f) in E.items() if f]
        if len(FS)!=len(T)-1:return
        cases+=1
        supports=[]
        for i in FS:
            x,y,w,f=E[i]
            s={(a,b) for a,b in pairs if min(H[a][x]+w+H[y][b],H[a][y]+w+H[x][b])==D[a][b]}
            assert s
            supports.append(s)
        for mask in range(1,1<<len(FS)):
            A=set().union(*(s for i,s in enumerate(supports) if mask>>i&1))
            if rank(T,A)<mask.bit_count():
                print('FAIL',V,E,T,FS,supports,mask,cases,flush=True);return False
        return True
    for G in nx.graph_atlas_g():
        n=len(G)
        if not 2<=n<=6 or not nx.is_connected(G):continue
        es=list(G.edges());V=set(G)
        for k in range(2,n+1):
            for fs in combinations(range(len(es)),k-1):
                E={i:(u,v,1,i in fs) for i,(u,v) in enumerate(es)}
                D,H=distances(V,E),distances(V,E,True)
                for T in combinations(V,k):
                    if test(V,E,T,D,H) is False:return
    print('atlas pass',cases,flush=True)
    for _ in range(50000):
        n=rng.randrange(2,11);V=set(range(n));es=[]
        for v in range(1,n):es.append((v,rng.randrange(v),rng.randrange(1,15)))
        for j in range(rng.randrange(0,n*2)):
            u,v=rng.sample(range(n),2);es.append((u,v,rng.randrange(1,15)))
        k=rng.randrange(2,n+1);T=rng.sample(sorted(V),k);fs=set(rng.sample(range(len(es)),k-1))
        E={i:(u,v,w,i in fs) for i,(u,v,w) in enumerate(es)}
        if test(V,E,T) is False:return
    print('random pass',cases,flush=True)
if __name__=='__main__':run()
