from fractions import Fraction as Q
from functools import lru_cache
import random
import networkx as nx

C=Q(3,4); BETA=Q(1,2)
def f(x):
    if x<=1:return x
    if x<=Q(7,6):return 1+Q(5,2)*(x-1)
    if x<=Q(3,2):return Q(17,12)+Q(83,32)*(x-Q(7,6))
    if x<=Q(57,32):return 3*x-Q(71,32)
    j=int(2*x+Q(1,2));return j*x-Q(j*j,4)
def child_min(d):
    return Q(d-1,2)+Q(1,2*d)
def pair_L(d):return {3:Q(83,32),4:Q(43,12)}.get(d,d-Q(1,2)+Q(1,4*(d-1)))
assert f(Q(3,2))==Q(73,32)
assert f(Q(57,32))==Q(4)*Q(57,32)-4
for d in range(3,301):
    L=pair_L(d); x=Q(d,2); y=child_min(d)
    assert (f(x)-f(y))/(x-y)>=L
    if d>=5:assert (f(x)-f(y))/(x-y)==L+Q(1,4*(d-1))
    assert 2*f(x)+L*(d-1)==C*(d*d+(d-1)**2)
    assert f(x)+d*x>=C*d*d
for k in range(301):assert f(Q(k))==k*k
assert 1+Q(5,2)-BETA==4*C
assert 19*C-6*f(Q(3,2))==Q(9,16)
print('arithmetic PASS')

def check(G):
    G=nx.convert_node_labels_to_integers(G); n=len(G)
    adj=[sum(1<<j for j in G[i]) for i in range(n)]
    @lru_cache(None)
    def edges(M):return sum((adj[i]&M).bit_count() for i in range(n) if M>>i&1)//2
    @lru_cache(None)
    def loads(M):
        out=[Q(0)]*n;R=M
        while R:
            best=None; W=0;T=R
            while T:
                val=Q(edges(R)-edges(R^T),T.bit_count())
                if best is None or val<best:best,W=val,T
                elif val==best:W|=T
                T=(T-1)&R
            for i in range(n):
                if W>>i&1:out[i]=best
            R^=W
        return tuple(out)
    @lru_cache(None)
    def dp(M):
        if not M:return 0,0
        vals=[((adj[i]&M).bit_count(),i) for i in range(n) if M>>i&1]
        d=min(k for k,i in vals)
        return max(k*k+dp(M^(1<<i))[0] for k,i in vals if k==d),min(k*k+dp(M^(1<<i))[1] for k,i in vals)
    full=(1<<n)-1;D,O=dp(full); assert C*D<=O+Q(n,8)
    K33=False;singles=pairs=0
    for M in range(1,1<<n):
        verts=[i for i in range(n) if M>>i&1];H=G.subgraph(verts)
        if not nx.is_connected(H):continue
        d=min(H.degree(i) for i in verts)
        if d<3:continue
        if len(verts)==2*d and all(H.degree(i)==d for i in verts) and nx.is_bipartite(H):
            if d==3:K33=True
            continue
        old=loads(M);F=sum(f(old[i]) for i in verts)
        for v in verts:
            if H.degree(v)!=d:continue
            down=[w for w in H[v] if H.degree(w)==d]
            if not down:
                new=loads(M^(1<<v));assert all(new[i]>=Q(d,2) for i in verts if i!=v)
                assert F-sum(f(new[i]) for i in verts if i!=v)>=C*d*d;singles+=1
            for w in down:
                M2=M^(1<<v)^(1<<w);new=loads(M2)
                assert all(old[i]>=new[i]>=child_min(d) for i in verts if i not in (v,w)),(H.edges(),d,v,w,new)
                assert F-sum(f(new[i]) for i in verts if i not in (v,w))>=C*(d*d+(d-1)**2)+(Q(1,4) if d>=5 else 0);pairs+=1
    if not K33 or max(dict(G.degree()).values())<=4:assert C*D<=O
    return singles,pairs,int(not K33),int(max(dict(G.degree()).values())<=4)

Gs=[g for g in nx.graph_atlas_g() if len(g) and sum(nx.triangles(g).values())==0]
rng=random.Random(141861)
for n in range(6,11):
    for p in (Q(1,4),Q(1,2),Q(3,4),Q(9,10)):
        G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from((i,j) for i in range(n//2) for j in range(n//2,n) if rng.random()<p);Gs.append(G)
Gs += [nx.complete_bipartite_graph(d,d) for d in (3,4,5)]
Gs += [nx.circular_ladder_graph(4),nx.circular_ladder_graph(5)]
H=nx.Graph();H.add_nodes_from(range(10));H.add_edges_from((2*i+a,2*((i+1)%5)+b) for i in range(5) for a in range(2) for b in range(2));Gs.append(H)
counts=[sum(x) for x in zip(*(check(g) for g in Gs))]
print('graphs',len(Gs),'single/pair/K33-free/maxdeg<=4',counts,'PASS')
