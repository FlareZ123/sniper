import networkx as nx
from functools import lru_cache
from itertools import product
from collections import Counter
import random

def gr(G,closed=False):
    V=list(G); idx={v:i for i,v in enumerate(V)}
    N=[sum(1<<idx[w] for w in G[v])|(1<<i if closed else 0) for i,v in enumerate(V)]
    @lru_cache(None)
    def f(D):return max((1+f(D|m) for m in N if m&~D),default=0)
    return f(0)

def xjoin(H,fibs):
    G=nx.Graph()
    for i,F in enumerate(fibs):
        G.add_nodes_from((i,v) for v in F)
        G.add_edges_from(((i,u),(i,v)) for u,v in F.edges)
    for i,j in H.edges:
        G.add_edges_from(((i,u),(j,v)) for u in fibs[i] for v in fibs[j])
    return G

def formula(H,fibs):
    N=[sum(1<<w for w in H[v]) for v in H]
    t=[gr(F) for F in fibs]; e=[min(dict(F.degree()).values())>0 for F in fibs]
    C=[m|((1<<v) if e[v] else 0) for v,m in enumerate(N)]
    @lru_cache(None)
    def f(S,D):
        ans=0
        for v in H:
            if S>>v&1:continue
            z=bool(N[v]&~D)
            if D>>v&1: w=int(z)
            elif e[v]: w=t[v]
            else: w=t[v]+int(z)
            if w:ans=max(ans,w+f(S|1<<v,D|C[v]))
        return ans
    return f(0,0)

def rank(H,A,B):
    A=list(A); rows=[sum(1<<i for i,a in enumerate(A) if H.has_edge(a,b)) for b in B]
    @lru_cache(None)
    def peel(S):
        if not S:return True
        q=next((m&S for m in rows if (m&S).bit_count()==1),0)
        return bool(q) and peel(S^q)
    return max(S.bit_count() for S in range(1<<len(A)) if peel(S))

atlas=[nx.convert_node_labels_to_integers(G) for G in nx.graph_atlas_g() if 1<=len(G)<=4]
fib=[G for G in atlas if len(G)<=3]; count=0
for H in atlas:
    for F in product(fib,repeat=len(H)):
        G=xjoin(H,F); a,b=gr(G),formula(H,F)
        assert a==b,(list(H.edges),[(len(f),list(f.edges)) for f in F],a,b)
        count+=1
print('exhaustive X-joins',count,flush=True)
rng=random.Random(3603)
for i in range(1000):
    n=rng.randrange(1,7); H=nx.gnp_random_graph(n,rng.random(),seed=rng.randrange(1<<30)); F=[rng.choice(atlas) for _ in H]
    a,b=gr(xjoin(H,F)),formula(H,F);assert a==b,(H.edges,F,a,b)
print('random X-joins',1000,flush=True)
cnt=Counter(); eqcnt=Counter()
for H in nx.graph_atlas_g():
    if len(H)<2 or not nx.is_connected(H) or not nx.is_bipartite(H):continue
    A,B=nx.bipartite.sets(H); H=nx.convert_node_labels_to_integers(H)
    for A,B in [(A,B),(B,A)]:
        A=sorted(A); B=sorted(B)
        for mask in range(1<<len(A)):
            F=[nx.empty_graph(1) for _ in H]
            for i,a in enumerate(A):
                if mask>>i&1:F[a]=nx.complete_graph(2)
            G=xjoin(H,F); t=gr(G); r=rank(H,[a for a in A if len(F[a])==1],B)
            assert t==sum(gr(F[a]) for a in A)+2*r
            cnt['clique']+=1
        if len(H)>5:continue
        for T in product(fib,repeat=len(A)):
            F=[nx.empty_graph(1) for _ in H]
            for a,f in zip(A,T):F[a]=f
            G=xjoin(H,F); t=gr(G); r=rank(H,[a for a in A if min(dict(F[a].degree()).values())==0],B); g=gr(G,True)
            assert t==sum(gr(F[a]) for a in A)+2*r
            gs=sum(gr(F[a],True) for a in A); q=sum(sum(d==0 for _,d in F[a].degree()) for a in A); e=sum(min(dict(F[a].degree()).values())==0 for a in A)
            assert (t==2*g)==(g==gs and r==e==q and all(gr(F[a])==2*(gr(F[a],True)-sum(d==0 for _,d in F[a].degree())) for a in A))
            eqcnt[t==2*g]+=1; cnt['arbitrary']+=1
rng=random.Random(3604)
for i in range(2000):
    a,b=rng.randrange(1,6),rng.randrange(1,6); H=nx.Graph(); H.add_nodes_from(range(a+b));H.add_edges_from((i,j) for i in range(a) for j in range(a,a+b) if rng.random()<0.5)
    F=[rng.choice(atlas) if i<a else nx.empty_graph(1) for i in H]
    G=xjoin(H,F); t=formula(H,F); r=rank(H,[i for i in range(a) if min(dict(F[i].degree()).values())==0],range(a,a+b))
    assert t==sum(gr(F[i]) for i in range(a))+2*r
    if len(G)<=17:assert t==gr(G);cnt['random literal']+=1
    cnt['random all']+=1
print(cnt,eqcnt)
