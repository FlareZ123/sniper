"""Exact diagnostics for the 25/18 unrestricted square-sum approximation.
Proof is analytic; independent rational and subset-DP tests are diagnostics.
"""
from fractions import Fraction as Q
from functools import lru_cache
import random
import networkx as nx
C=Q(18,25); BETA=Q(3,5)
@lru_cache(None)
def f(x):
    if x<=1:return x
    if x<=Q(7,6):return 1+Q(5,2)*(x-1)
    if x<=Q(3,2):return Q(17,12)+Q(137,50)*(x-Q(7,6))
    if x<=Q(151,84):return 3*x-Q(217,100)
    if x<=2:return 4+Q(96,25)*(x-2)
    j=int(2*x+Q(1,2));return j*x-Q(j*j,4)
@lru_cache(None)
def R(x):
    return (Q(4,25)*min(Q(1,4),max(0,x-2))
        +Q(3,10)*min(Q(1,2),max(0,x-Q(9,4)))
        +sum((Q(11,50) if j==6 else Q(3,10))*min(Q(1,4),max(0,x-Q(j,2)+Q(1,4))) for j in range(6,int(2*x+Q(1,2))+1)))
def g(x):return f(x)-R(x)
def low(d,k,a):return max(1,Q(a,2),min(Q(a+1,2),Q(d,2)-Q(k*a,2*(a+1))))
def sec(x,y):return (g(x)-g(y))/(x-y)
def terminal_debt(d):return max(0,C*Q(d*(d+1)*(2*d+1),6)-(d+1)*f(Q(d,2)))
assert f(Q(3,2))==Q(233,100)
assert 3*Q(151,84)-Q(217,100)==4+Q(96,25)*(Q(151,84)-2)
assert R(Q(11,4))==Q(19,100)
assert R(Q(15,4))==Q(8,25)
arith=0
for d in range(3,301):
    for k in range(1,d+1):
        a=d-k+1;hi=Q(d,2);lo=low(d,k,a);m=Q(k*a,2)
        L=sec(hi,lo) if k>=2 else d-(Q(4,25) if d==4 else Q(3,10) if d==5 else 0)
        dr=k*f(hi)+m*L-(BETA if d==3 and a<=2 else 0)
        if (d,k)==(5,3):dr=min(k*f(hi)+m*sec(hi,Q(8,5)),k*f(hi)+4*sec(hi,Q(3,2))+Q(1,2)*sec(hi,Q(2)))
        if (d,k)==(6,4):dr=k*f(hi)+m*sec(hi,Q(7,4))
        cost=Q(d*(d+1)*(2*d+1)-(a-1)*a*(2*a-1),6)
        assert dr>=C*cost,(d,k,a,dr-cost*C)
        arith+=1
for d in range(3,12):
    def J(q):return max(0,R(Q(2) if q==4 else Q(q,2)-Q(1,4))-R(Q(d,2)))
    vals=[Q(1)] if d==3 else []
    for q in range(max(d,5) if d==3 else d,2*d):
        ind=min(1,J(q)) if q%2==0 else min(1,J(q)+Q(1,4),J(q+1))
        vals.append((d-Q(q,2))**2+J(q)+d*ind);arith+=1
    vals.append((d+1)*min(1,J(2*d)))
    assert min(vals)>=terminal_debt(d),(d,min(vals),terminal_debt(d))
for d in range(12,301):assert terminal_debt(d)==0
assert Q(24)+Q(12,25)==34*C
assert 8*9==100*C
print('arithmetic',arith,'exact run and terminal-price checks PASS',flush=True)

def check(G):
    G=nx.convert_node_labels_to_integers(G); n=len(G)
    adj=[sum(1<<j for j in G[i]) for i in range(n)]
    def verts(M):return [i for i in range(n) if M>>i&1]
    @lru_cache(None)
    def edges(M):return sum((adj[i]&M).bit_count() for i in verts(M))//2
    @lru_cache(None)
    def loads(M):
        out=[Q(0)]*n;U=M
        while U:
            best=None; W=0;T=U
            while T:
                val=Q(edges(U)-edges(U^T),T.bit_count())
                if best is None or val<best:best,W=val,T
                elif val==best:W|=T
                T=(T-1)&U
            for i in verts(W):out[i]=best
            U^=W
        return tuple(out)
    @lru_cache(None)
    def dp(M):
        if not M:return 0,0
        vals=[((adj[i]&M).bit_count(),i) for i in verts(M)]
        d=min(k for k,i in vals)
        return max(k*k+dp(M^(1<<i))[0] for k,i in vals if k==d),min(k*k+dp(M^(1<<i))[1] for k,i in vals)
    def is_cactus(H):return all(len(B)==2 or all(H.subgraph(B).degree(v)==2 for v in B) for B in nx.biconnected_components(H))
    @lru_cache(None)
    def cactus_count(M):return sum(is_cactus(G.subgraph(B)) for B in nx.connected_components(G.subgraph(verts(M))))
    def prune(M):
        l=0
        while True:
            leaves=[i for i in verts(M) if (adj[i]&M).bit_count()<2]
            if not leaves:return M,l
            v=leaves[0];assert (adj[v]&M).bit_count()==1;M^=1<<v;l+=1
    full=(1<<n)-1;D,O=dp(full);assert C*D<=O,(G.edges(),D,O)
    runs=degree2=stops=0
    for M in range(1,1<<n):
        V=verts(M);H=G.subgraph(V)
        if not nx.is_connected(H):continue
        d=min(H.degree(i) for i in V)
        if d<2:continue
        old=loads(M);F=sum(f(old[i]) for i in V);cc=cactus_count(M)
        stop=all(H.degree(i)==d for i in V) and (d==2 or len(V)==d+1 or (d==4 and len(V)==6) or (d==6 and len(V)==8))
        if stop:
            debt=Q(12,25) if d==4 and len(V)==6 else Q(0) if d==6 and len(V)==8 else terminal_debt(d) if d>=3 else Q(0)
            assert F+BETA*cc+debt>=C*dp(M)[0]
            stops+=1;continue
        def test(M2,cost):
            new=loads(M2);surv=verts(M2)
            assert all(old[i]>=new[i] for i in surv)
            drop=F-sum(f(new[i]) for i in surv)+BETA*(cc-cactus_count(M2))
            kept=sum(R(old[i])-R(new[i]) for i in surv)
            assert drop>=C*cost+kept,(H.edges(),d,M2,drop,cost,kept)
        if d==2:
            for v in V:
                if H.degree(v)==d:
                    M2,l=prune(M^(1<<v));test(M2,4+l);degree2+=1
            continue
        # All maximal decreasing-degree runs, deduplicated by deleted set.
        todo={M}; seen=set()
        while todo:
            W=todo.pop()
            if W in seen:continue
            seen.add(W);k=(M^W).bit_count();nextd=d-k
            if not W:raise AssertionError('nonterminal complete graph')
            choices=[i for i in verts(W) if (adj[i]&W).bit_count()==nextd]
            if choices:
                todo.update(W^(1<<i) for i in choices);continue
            assert k>=1; a=d-k+1
            assert min((adj[i]&W).bit_count() for i in verts(W))>=a
            M2,l=prune(W) if a==1 else (W,0)
            test(M2,sum(j*j for j in range(a,d+1))+l);runs+=1
    return runs,degree2,stops

Gs=[g for g in nx.graph_atlas_g() if len(g)]
rng=random.Random(141863)
for n in range(8,12):
    for p0 in (Q(1,5),Q(2,5),Q(3,5),Q(4,5),Q(19,20)):
        G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from((i,j) for i in range(n) for j in range(i+1,n) if rng.random()<p0);Gs.append(G)
Gs += [nx.complete_graph(d+1) for d in range(7,10)]
Gs += [nx.octahedral_graph(), nx.icosahedral_graph(), nx.dodecahedral_graph()]
# Avoid exponential subset diagnostics on the twenty-vertex graph.
Gs=Gs[:-1]
# Dense exceptional child-load configurations.
for n in (7,8):
    H=nx.complete_graph(n); H.remove_edges_from((i,i+1) for i in range(0,n-1,2));Gs.append(H)
# Two K4 subgraphs, four-cross-edge incidence pattern matching the
# d=5,k=3 case with an exterior child; connect remaining exterior edge.
H=nx.disjoint_union(nx.complete_graph(3),nx.complete_graph(4))
H.add_edges_from([(0,3),(0,4),(0,5),(1,3),(1,4),(1,6),(2,5),(2,6)])
# Give vertex 2 its third exterior edge to an independent dense child.
H=nx.disjoint_union(H,nx.complete_graph(6));H.add_edge(2,7);Gs.append(H)
counts=[sum(x) for x in zip(*(check(g) for g in Gs))]
print('graphs',len(Gs),'maximal clique-run / degree-two / terminal local checks',counts,'PASS',flush=True)
