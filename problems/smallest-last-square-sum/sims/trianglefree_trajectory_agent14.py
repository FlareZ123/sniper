from fractions import Fraction as Q
from functools import lru_cache
import itertools, random
import networkx as nx

C=Q(45,61); A=Q(154,61); B=Q(175,61); S=Q(238,61)
BETA=6*C-4; ALPHA=Q(3,2)-2*C
X=Q(9,7); Y=Q(16,9)
def child_min(d): return Q(d,2)-Q(d,4*d+2)
def f(x):
    if x<=1: return x
    if x<=X: return 1+A*(x-1)
    if x<=Y: return 1+A*(X-1)+B*(x-X)
    if x<=2: return 4+S*(x-2)
    j=int(2*x+Q(1,2))
    return j*x-Q(j*j,4)
def L(d):
    return {2:A,3:B,4:S}.get(d,(1-ALPHA)*d)
def integral4(x):
    z=ALPHA*(f(x)-4)
    for j in range(5,int(2*x+Q(1,2))+1):
        start=Q(j,2)-Q(1,4)
        z+=(1-ALPHA)*max(Q(0),min(x,child_min(j))-start)
    return z
assert f(X)==1+A*(X-1)
assert f(Y)==1+A*(X-1)+B*(Y-X)==4+S*(Y-2)
assert 1<A<B<S<4
assert f(Q(3,2))+Q(3,2)*B==9*C
assert 4+2*S==16*C
assert 6*f(Q(3,2))==19*C
assert 1+A-BETA>=4*C
assert BETA<=A-1
for d in range(5,201):
    assert f(Q(d,2))+L(d)*Q(d,2)==C*d*d
    assert child_min(d)>Q(d,2)-Q(1,4)
    assert L(d)<=d
for j in range(201): assert f(Q(j))==j*j
u3=integral4(Q(11,4)); u4=integral4(Q(15,4))
assert u3<Q(1,4) and u4<1
assert u4-integral4(Q(13,4))<Q(1,4)
assert min(2*u4,u4+2*u3)>=44*C-32
assert min(Q(1,4),ALPHA*(Q(45,2)-Q(25,4)))>=85*C-Q(125,2)
for d in range(6,201): assert Q(d**3,2)>=C*Q(d*(2*d*d+1),3)
print('arithmetic PASS', 'c=',C,'u3=',u3,'u4=',u4,'K44 reserve=',min(2*u4,u4+2*u3))

def check_graph(G):
    n=len(G); G=nx.convert_node_labels_to_integers(G)
    adj=[sum(1<<j for j in G[i]) for i in range(n)]
    @lru_cache(None)
    def edges(M): return sum((adj[i]&M).bit_count() for i in range(n) if M>>i&1)//2
    @lru_cache(None)
    def loads(M):
        # minimum incident-edge density, largest union of minimizers
        out=[Q(0)]*n; R=M
        while R:
            best=None; W=0; T=R
            while T:
                val=Q(edges(R)-edges(R^T),T.bit_count())
                if best is None or val<best: best,W=val,T
                elif val==best: W|=T
                T=(T-1)&R
            for i in range(n):
                if W>>i&1: out[i]=best
            R^=W
        return tuple(out)
    @lru_cache(None)
    def dp(M):
        if not M: return 0,0
        vals=[((adj[i]&M).bit_count(),i) for i in range(n) if M>>i&1]
        d=min(k for k,i in vals)
        return max(k*k+dp(M^(1<<i))[0] for k,i in vals if k==d), min(k*k+dp(M^(1<<i))[1] for k,i in vals)
    M=(1<<n)-1; D,O=dp(M); assert C*D<=O, (G.edges(),D,O)
    count=0
    for M in range(1,1<<n):
        verts=[i for i in range(n) if M>>i&1]
        if not nx.is_connected(G.subgraph(verts)): continue
        d=min((adj[i]&M).bit_count() for i in verts)
        if d<3: continue
        H=G.subgraph(verts)
        if len(verts)==2*d and all(H.degree(i)==d for i in verts) and nx.is_bipartite(H): continue
        old=loads(M)
        for v in verts:
            if (adj[v]&M).bit_count()!=d: continue
            new=loads(M^(1<<v))
            assert all(old[i]>=new[i]>=child_min(d) for i in verts if i!=v)
            delta=sum(f(old[i]) for i in verts)-sum(f(new[i]) for i in verts if i!=v)
            # excess above the guaranteed baseline for surviving load decreases
            extra=sum(f(old[i])-f(new[i])-L(d)*(old[i]-new[i]) for i in verts if i!=v)
            assert delta>=C*d*d+extra
            count+=1
    return count

Gs=[g for g in nx.graph_atlas_g() if len(g) and sum(nx.triangles(g).values())==0]
rng=random.Random(141860)
for n in range(6,11):
    for p in (Q(1,4),Q(1,2),Q(3,4),Q(9,10)):
        G=nx.Graph(); G.add_nodes_from(range(n))
        G.add_edges_from((i,j) for i in range(n//2) for j in range(n//2,n) if rng.random()<p)
        Gs.append(G)
Gs += [nx.complete_bipartite_graph(d,d) for d in (3,4,5)]
Gs += [nx.disjoint_union(nx.cycle_graph(4),nx.cycle_graph(4)), nx.circular_ladder_graph(5)]
print('graphs',len(Gs),'min-degree>=3 core steps',sum(check_graph(g) for g in Gs),'PASS')
