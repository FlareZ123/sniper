"""Independent exact sanity checks for the weighted kernel theorem.
Requires networkx. Every LP feasibility test uses rational/integer arithmetic."""
from fractions import Fraction as Q
import random, itertools, math
import networkx as nx

rng=random.Random(20261130)

def check(k, edges, paths):
    m=len(edges); G=nx.Graph(); G.add_nodes_from(range(k)); nbr=[[] for _ in range(k)]; inner=[]; nextv=k
    for (u,v),ws in zip(edges,paths):
        p=[u]+list(range(nextv,nextv+len(ws)-1))+[v];nextv+=len(ws)-1
        for i,w in enumerate(ws):G.add_edge(p[i],p[i+1],weight=w)
        nbr[u].append(p[1]);nbr[v].append(p[-2]);inner.extend(zip(p[1:-2],p[2:-1]))
    n=nextv; W=sum(map(sum,paths)); M=list(map(max,paths)); C=list(map(sum,paths))
    assert nx.is_biconnected(G)
    x={}
    def add(u,v,w):
        e=tuple(sorted((u,v)));x[e]=x.get(e,Q(0))+w
    for u,v in inner:add(u,v,Q(1))
    for v,ns in enumerate(nbr):
        d=len(ns)
        for u in ns:add(v,u,Q(2,d))
        for u,z in itertools.combinations(ns,2):add(u,z,Q(d-2,d*(d-1)))
    assert all(sum(w for e,w in x.items() if v in e)==2 for v in G)
    den=math.lcm(*(w.denominator for w in x.values()))
    ix=[(u,v,int(w*den)) for (u,v),w in x.items() if w]
    for S in range(1,1<<(n-1)):
        assert sum(w for u,v,w in ix if (S>>u^S>>v)&1)>=2*den
    dist=dict(nx.all_pairs_dijkstra_path_length(G,weight='weight'))
    assert sum(w*dist[u][v] for (u,v),w in x.items())==W
    best=10**10
    for f in range(1<<m):
        parity=0; parent=list(range(k))
        def root(v):
            while parent[v]!=v:v=parent[v]
            return v
        def union(u,v):
            u,v=root(u),root(v)
            if u==v:return False
            parent[u]=v;return True
        for i,(u,v) in enumerate(edges):
            if f>>i&1:parity^=(1<<u)|(1<<v);union(u,v)
        if parity:continue
        J=[i for i in range(m) if not f>>i&1]
        extra=sum(C[i]-2*M[i] for i in J)
        for i in sorted(J,key=lambda i:M[i]):
            if union(*edges[i]):extra+=2*M[i]
        best=min(best,W+extra)
    dp={(1,0):0}
    for mask in range(1,1<<n,2):
        for v in range(n):
            cur=dp.get((mask,v))
            if cur is None:continue
            left=((1<<n)-1)^mask
            while left:
                b=left&-left;left-=b;u=b.bit_length()-1;key=(mask|b,u)
                dp[key]=min(dp.get(key,10**10),cur+dist[v][u])
    tour=min(dp[((1<<n)-1,v)]+dist[v][0] for v in range(1,n))
    assert tour==best,(k,edges,paths,tour,best)
    return n,tour,W

if __name__=="__main__":
    cases=[]
    for k in [2,3,4,5]:
        for _ in range(8):
            if k==2:edges=[(0,1)]*rng.randrange(2,6)
            else:
                edges=[(i,(i+1)%k) for i in range(k)]
                for _ in range(rng.randrange(1,4)):edges.append(tuple(rng.sample(range(k),2)))
            paths=[]
            for e in edges:
                if rng.randrange(3)==0 and k+len(edges)+sum(len(p)-2 for p in paths)<13:
                    a,b=rng.randrange(1,4),rng.randrange(1,4);paths.append([a,b,max(a,b)])
                else:
                    a=rng.randrange(1,4);paths.append([a,a])
            cases.append(check(k,edges,paths))
    print('cases',len(cases),'max vertices',max(a for a,b,c in cases),'nonzero gaps',sum(b>c for a,b,c in cases),'max gap',max(Q(b,c) for a,b,c in cases))
