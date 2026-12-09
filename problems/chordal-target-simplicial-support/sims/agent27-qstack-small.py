"""Finite uniform q-cost cover stacking check, NetworkX graph atlas.
For each exact positive initial support A, reserve one at each occupied vertex.
Direct independent source-to-deficit assignments give an upward-closed sufficient set.
Enumerate its complementary maximal budget corners, then all threshold configurations
in those boxes. Literal legal-move search checks every remaining configuration.
"""
import networkx as nx
from itertools import combinations,product
from functools import lru_cache

def pareto_max(xs):
    out=[]
    for x in sorted(set(xs),key=sum,reverse=True):
        if not any(all(a<=b for a,b in zip(x,y)) for y in out):out.append(x)
    return out

def corners(cost):
    k=len(cost);z=len(cost[0]);bound=tuple(sum(row)-1 for row in cost)
    cs=[bound]
    for ass in product(range(k),repeat=z):
        req=tuple(sum(cost[i][j] for j in range(z) if ass[j]==i) for i in range(k))
        new=[]
        for c in cs:
            if not all(c[i]>=req[i] for i in range(k)):new.append(c);continue
            for i,r in enumerate(req):
                if r:
                    nc=list(c);nc[i]=r-1;new.append(tuple(nc))
        cs=pareto_max(new)
    return cs

def test(G,q):
    N=len(G);V=tuple(G);dist=dict(nx.all_pairs_shortest_path_length(G))
    W={v:sum(q**dist[v][w] for w in V) for v in V}
    # Single occupied source: exact stack. All occupied: already covers.
    # Single deficit: if no source can send its cost, the same corner method applies.
    for k in range(2,N):
        for A in combinations(V,k):
            Z=tuple(v for v in V if v not in A)
            cost=[[q**dist[v][w] for w in Z] for v in A]
            threshold=max(W[v] for v in A)
            if k+sum(sum(row)-1 for row in cost)<threshold:continue
            cs=corners(cost)
            for c in cs:
                if k+sum(c)>=threshold:
                    yield A,Z,c,threshold

def comps_bounded(T,bounds):
    if len(bounds)==1:
        if 0<=T<=bounds[0]:yield (T,)
        return
    for a in range(max(0,T-sum(bounds[1:])),min(T,bounds[0])+1):
        for b in comps_bounded(T-a,bounds[1:]):yield (a,)+b

def exactsolve(G,q):
    V=tuple(G);dist=dict(nx.all_pairs_shortest_path_length(G));n=len(V)
    W=[[q**dist[u][v] for v in V] for u in V];adj=[list(G[u]) for u in V]
    @lru_cache(maxsize=500000)
    def go(C):
        if min(C)>=1:return True
        if sum(C)<n:return False
        Z=[i for i in V if C[i]==0]
        if any(C[i]>sum(W[i][j] for j in Z) for i in V if C[i]):return True
        opts=[]
        for i in V:
            if C[i]>=q:
                for j in adj[i]:
                    A=list(C);A[i]-=q;A[j]+=1
                    score=(C[j]==0)-(C[i]==q),min(dist[i][z] for z in Z)-min(dist[j][z] for z in Z)
                    opts.append((score,tuple(A)))
        opts.sort(reverse=True)
        return any(go(A) for score,A in opts)
    return go

def fulltest(q,limit=6):
    num=0;bad=0;checked=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or len(G)>limit or not nx.is_connected(G):continue
        num+=1;solve=exactsolve(G,q);configs=set()
        for A,Z,c,T in test(G,q):
            bad+=1
            for x in comps_bounded(T-len(A),c):
                C=[0]*len(G)
                for i,a in zip(A,x):C[i]=a+1
                C=tuple(C)
                if C in configs:continue
                configs.add(C);checked+=1
                if not solve(C):
                    raise AssertionError(('COUNTER',q,len(G),list(G.edges()),A,C,T))
    print('FULL',q,num,bad,checked,'PASS',flush=True)

if __name__=='__main__':
    import sys
    fulltest(int(sys.argv[1]) if len(sys.argv)>1 else 3,int(sys.argv[2]) if len(sys.argv)>2 else 6)
