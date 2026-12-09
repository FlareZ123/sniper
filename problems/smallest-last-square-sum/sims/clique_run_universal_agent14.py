"""Exact diagnostics for the 100/71 unrestricted square-sum approximation.
Proof is analytic; these independent rational and subset-DP tests are diagnostics.
"""
from fractions import Fraction as Q
from functools import lru_cache
import random
import networkx as nx

C=Q(71,100); BETA=Q(11,20); KAP=Q(1,4)
def f(x):
    if x<=1:return x
    if x<=Q(7,6):return 1+Q(5,2)*(x-1)
    if x<=Q(3,2):return Q(17,12)+Q(23,8)*(x-Q(7,6))
    if x<=Q(15,8):return 3*x-Q(17,8)
    j=int(2*x+Q(1,2));return j*x-Q(j*j,4)
def R(x):return KAP*max(0,x-Q(9,4))
def g(x):return f(x)-R(x)
def p(x):
    if x<1:return Q(1)
    if x<Q(7,6):return Q(5,2)
    if x<Q(3,2):return Q(23,8)
    if x<Q(15,8):return Q(3)
    return Q(int(2*x+Q(1,2)))
def p_lower(q):
    assert q>=3
    return Q(3,2) if q==3 else Q(15,8) if q==4 else Q(q,2)-Q(1,4)
def reserve_lower(d,q):return max(0,R(p_lower(q))-R(Q(d,2)))
def terminal_debt(d):return max(0,C*Q(d*(d+1)*(2*d+1),6)-(d+1)*f(Q(d,2)))

arith=0
for d in range(3,301):
    for k in range(1,d+1):
        a=d-k+1; hi=Q(d,2); lo=max(1,Q(a,2)); mass=Q(k*a,2)
        L=(g(hi)-g(lo))/(hi-lo) if k>=2 else d-(KAP if hi>Q(9,4) else 0)
        credit=BETA if d==3 and a<=2 else 0
        cost=Q(d*(d+1)*(2*d+1)-(a-1)*a*(2*a-1),6)
        assert k*f(hi)+mass*L-credit>=C*cost,(d,k,a)
        arith+=1
assert [terminal_debt(d) for d in range(3,9)]==[Q(11,25),Q(13,10),Q(31,20),Q(161,100),Q(7,5),Q(21,25)]
for d in range(3,9):
    # Finite-price check of the analytical last-vertex lemma; the same
    # expression is increasing for q>=2*d by the monotone reserve.
    for q in range(d,2*d+9):
        low=reserve_lower(d,q)
        a=max(0,Q(d)-Q(q,2))**2 if q%2==0 else max(Q(1,4),max(0,Q(d)-Q(q,2))**2)
        if q==3:a-=Q(1,8)
        individual=min(Q(1),min(reserve_lower(d,r)+(Q(1,4) if r%2 else 0)-(Q(1,8) if r==3 else 0) for r in range(q,max(q+2,2*d+10))))
        assert a+low+d*individual>=terminal_debt(d),(d,q,a,low,individual)
        arith+=1
for d in range(9,301):assert terminal_debt(d)==0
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
        stop=all(H.degree(i)==d for i in V) and (d==2 or len(V)==d+1 or (d==4 and len(V)==6))
        if stop:
            debt=Q(7,50) if d==4 and len(V)==6 else terminal_debt(d) if d>=3 else Q(0)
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
counts=[sum(x) for x in zip(*(check(g) for g in Gs))]
print('graphs',len(Gs),'maximal clique-run / degree-two / terminal local checks',counts,'PASS',flush=True)
