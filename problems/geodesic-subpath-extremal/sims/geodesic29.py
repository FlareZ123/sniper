"""Independent graph-count and two-arm checks. Requires networkx 3.6.1 for atlas.
All inequalities use exact integers, not floating point. The all-order result
is proved in the accompanying manuscript, not inferred from these tests.
"""
from collections import deque
from math import comb
import networkx as nx

def bfs(G,s):
    ds={s:0}; counts={s:1}; Q=deque([s])
    while Q:
        v=Q.popleft()
        for w in G[v]:
            if w not in ds:
                ds[w]=ds[v]+1;counts[w]=0;Q.append(w)
            if ds[w]==ds[v]+1:counts[w]+=counts[v]
    return ds,counts

def layered(a):
    G=nx.Graph(); V=[]
    for i,x in enumerate(a):
        W=[(i,j) for j in range(x)];G.add_nodes_from(W)
        if i:G.add_edges_from((v,w) for v in V[-1] for w in W)
        V.append(W)
    return G

def gpn(G):
    return (len(G)+sum(sum(bfs(G,v)[1].values()) for v in G))//2

for k in range(1,21):
    assert 4*gpn(layered([1,2]+[3]*k+[2,1]))==121*3**k+66*k-9
    assert 4*gpn(layered([3]*(k+2)))==81*3**k+66*k+51
print('40 independent BFS layered counts PASS')

# For each graph, all source distances/counts; actual paths containing v
# with v internal count exactly sum_{x<y, d(x,y)=d(x,v)+d(v,y)} p(x,v)p(v,y).
# Use integer cubed form of root count bound: 27 I(v)^3 <= 8000*3^(n-1).
num=0
for G in nx.graph_atlas_g():
    n=len(G)
    if n==0 or not nx.is_connected(G):continue
    data={v:bfs(G,v) for v in G}
    for v in G:
        D,C=data[v];internal=0;d=G.degree[v]
        for x in G:
            if x==v:continue
            for y in G:
                if y<=x or y==v:continue
                if data[x][0][y]==D[x]+D[y]:internal+=C[x]*C[y]
        assert 27*internal**3 <=8000*3**(n-1)
        # Endpoint and internal path budget, degree-sensitive root bound.
        assert (internal+sum(C.values())-1)**3<=8*d**6*3**(n-1-d)
        neighbors=list(G[v]);regions={}
        for a in neighbors:
            for b in neighbors:
                if a==b:continue
                R={x for x in G if data[a][0][x]+1==D[x] and data[b][0][x]==D[x]+1}
                regions[a,b]=R
                assert R.intersection(neighbors)<= {a}
                if (b,a) in regions:assert not R.intersection(regions[b,a])
        for x in G:
            if x==v:continue
            for y in G:
                if y<=x or y==v or data[x][0][y]!=D[x]+D[y]:continue
                for a in neighbors:
                    if data[a][0][x]+1!=D[x]:continue
                    for b in neighbors:
                        if data[b][0][y]+1!=D[y]:continue
                        assert x in regions[a,b] and y in regions[b,a]
    num+=1
print(num,'connected atlas graphs: exact root counts, region partition and bounds PASS')
