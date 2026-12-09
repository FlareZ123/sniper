"""Exact diagnostics for sharp triangle-free square-sum theorem (Agent14)."""
from fractions import Fraction as Q
from functools import lru_cache
from collections import defaultdict
import random
import networkx as nx

C=Q(3,4); BETA=Q(1,2)
def f(x):
    if x<=1:return x
    if x<=Q(7,6):return 1+Q(5,2)*(x-1)
    if x<=Q(3,2):return Q(17,12)+Q(23,8)*(x-Q(7,6))
    if x<=Q(15,8):return 3*x-Q(17,8)
    j=int(2*x+Q(1,2));return j*x-Q(j*j,4)
def reserve(x):
    return sum((Q(3,2*(j+1))*min(Q(1,4),max(Q(0),x-Q(j,2)+Q(1,4)))
                for j in range(5,int(2*x+Q(1,2))+1)),Q(0))
def g(x):return f(x)-reserve(x)
def pmin(r,p):return sum((Q(3,8*(j+1)) for j in range(r+1,p)),Q(0))
def kbad(r):
    return max(p//2 for p in range(r,2*r+1) if p%2==0 and pmin(r,p)<Q(1,8))
assert f(Q(3,2))==Q(19,8)
assert f(Q(15,8))==Q(7,2)
assert f(Q(3,2))*6==C*19
assert 2*f(Q(3,2))+2*Q(23,8)>=C*13
for d in range(5,301):
    rho=Q(3,2*(d+1))
    assert (1-rho)*(Q(d,2)-Q(3,2))+rho*(d-1)==Q(d,2)-Q(3,4)
    assert 2*f(Q(d,2))+d*(d-1)-(Q(d,2)-Q(3,4))==C*(d*d+(d-1)**2)
for r in range(4,301):
    k=kbad(r);assert k<=Q(6*r,7)
    assert (r-k)**2>=Q(r,4) or r==5
    assert pmin(r,2*r)>=Q(1,8)
assert [kbad(r) for r in range(4,9)]==[3,4,4,5,6]
assert 1+5*pmin(5,8)>=Q(5,4)
for n in range(9,14):
    if n!=10:assert (5*n-13)//9<=2*n//3-3
for d in range(5,201):
    a=d+1;t=a;D=0
    while t>=2:D+=(a-1)**2+(a-2)**2;a-=1;t-=2
    if t:D+=2*(a-1)**2;a-=1
    D+=a*(2*a*a+1)//3
    k=d//2
    assert 2*(d+1)*d*d-3*D==(2*k*(k-1) if d%2==0 else 2*(k*k-1))

def canon(a):return min(b[i:]+b[:i] for b in (a,a[::-1]) for i in range(5))
seen=defaultdict(set)
@lru_cache(None)
def c5(a):
    seen[sum(a)].add(a)
    if not sum(a):return 0
    d=min(a[(i-1)%5]+a[(i+1)%5] for i in range(5) if a[i])
    return d*d+max(c5(canon(a[:i]+(a[i]-1,)+a[i+1:])) for i in range(5) if a[i] and a[(i-1)%5]+a[(i+1)%5]==d)
assert c5((3,)*5)==173 and sum(map(len,seen.values()))==28
print('arithmetic, terminal-price thresholds, crown closed forms, C5(3) 28-state DP PASS',flush=True)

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
    def is_cactus(H):
        return all(len(B)==2 or all(H.subgraph(B).degree(v)==2 for v in B) for B in nx.biconnected_components(H))
    def cactus_count(M):return sum(is_cactus(G.subgraph(B)) for B in nx.connected_components(G.subgraph([i for i in range(n) if M>>i&1])))
    def terminal(H,d):
        v=len(H)
        if not all(H.degree(i)==d for i in H):return ''
        if d==2:return 'cycle'
        if v==2*d and nx.is_bipartite(H):return 'Kdd'
        if d==4:return 'regular4'
        if d>=5 and v==2*d+2:return 'crown'
        if d==6 and v==15:return 'C5(3)'
        return ''
    full=(1<<n)-1;D,O=dp(full);assert 3*D<=4*O,(G.edges(),D,O)
    singles=pairs=degree2=stops=0
    for M in range(1,1<<n):
        verts=[i for i in range(n) if M>>i&1];H=G.subgraph(verts)
        if not nx.is_connected(H):continue
        d=min(H.degree(i) for i in verts)
        if d<2:continue
        old=loads(M);F=sum(f(old[i]) for i in verts);cc=cactus_count(M)
        typ=terminal(H,d)
        if typ:
            Dh=dp(M)[0]
            debit=Q(d,4) if typ=='Kdd' and d>=4 else Q(0)
            assert F+BETA*cc+debit>=C*Dh,(typ,d,len(verts),F,Dh)
            stops+=1;continue
        def test(M2,cost):
            new=loads(M2);surv=[i for i in verts if M2>>i&1]
            assert all(old[i]>=new[i] for i in surv)
            drop=F-sum(f(new[i]) for i in surv)+BETA*(cc-cactus_count(M2))
            kept=sum(reserve(old[i])-reserve(new[i]) for i in surv)
            assert drop>=C*cost+kept,(H.edges(),d,M2,drop,cost,kept)
        for v in verts:
            if H.degree(v)!=d:continue
            M1=M^(1<<v)
            if d==2:
                cost=4;M2=M1
                while True:
                    leaves=[i for i in verts if M2>>i&1 and (adj[i]&M2).bit_count()<2]
                    if not leaves:break
                    i=leaves[0];di=(adj[i]&M2).bit_count();assert di==1;cost+=1;M2^=1<<i
                test(M2,cost);degree2+=1;continue
            down=[w for w in H[v] if H.degree(w)==d]
            if not down:test(M1,d*d);singles+=1
            for w in down:
                M2=M1^(1<<w);new=loads(M2)
                assert all(new[i]>=Q(d-1,2)+Q(1,2*d) for i in verts if M2>>i&1)
                test(M2,d*d+(d-1)**2);pairs+=1
    return singles,pairs,degree2,stops

Gs=[g for g in nx.graph_atlas_g() if len(g) and sum(nx.triangles(g).values())==0]
rng=random.Random(141862)
for n in range(6,12):
    for p in (Q(1,4),Q(1,2),Q(3,4),Q(9,10)):
        G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from((i,j) for i in range(n//2) for j in range(n//2,n) if rng.random()<p);Gs.append(G)
Gs += [nx.complete_bipartite_graph(d,d) for d in (3,4,5)]
Gs += [nx.circular_ladder_graph(4),nx.circular_ladder_graph(5)]
H=nx.Graph();H.add_nodes_from(range(10));H.add_edges_from((2*i+a,2*((i+1)%5)+b) for i in range(5) for a in range(2) for b in range(2));Gs.append(H)
G=nx.complete_bipartite_graph(5,5);G.remove_edges_from((i,i+5) for i in range(5));Gs.append(G)
# A nonexceptional degree-five dense bipartite graph: tests high-degree reserve.
G=nx.complete_bipartite_graph(5,6);G.add_node(11);G.add_edges_from((11,j) for j in range(5,11));G.remove_edge(0,5);Gs.append(G)
counts=[sum(x) for x in zip(*(check(g) for g in Gs))]
print('graphs',len(Gs),'single/pair/degree2/terminal local checks',counts,'PASS',flush=True)
