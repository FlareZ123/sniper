import networkx as nx
from functools import lru_cache
from collections import Counter

def parameters(G):
    n=len(G); V=list(G); idx={v:i for i,v in enumerate(V)}
    N=[sum(1<<idx[w] for w in G[v]) for v in V]; C=[m|1<<i for i,m in enumerate(N)]
    def grundy(masks):
        @lru_cache(None)
        def dp(D):
            return max((1+dp(D|m) for m in masks if m&~D),default=0)
        return dp(0)
    def peel(B):
        R=B
        while R:
            q=next((m&R for i,m in enumerate(N) if not (B>>i&1) and (m&R).bit_count()==1),0)
            if not q: return False
            R^=q
        return True
    sets=[B for B in range(1<<n) if all(not(B>>i&1) or not(N[i]&B) for i in range(n))]
    alpha=max(map(int.bit_count,sets)); p=max(B.bit_count() for B in sets if peel(B)); g=grundy(C); t=grundy(N)
    classes={}
    for i,c in enumerate(C):classes.setdefault(c,[]).append(i)
    L=list(classes.values()); reps=[a[0] for a in L]; Q=nx.Graph(); Q.add_nodes_from(range(len(L)))
    Q.add_edges_from((i,j) for i in range(len(L)) for j in range(i) if N[reps[i]]>>reps[j]&1)
    qN=[sum(1<<w for w in Q[v]) for v in Q]; M=sum(1<<i for i,a in enumerate(L) if len(a)>1)
    def quotient_peel(I):
        R=I&~M
        while R:
            w=next((m&R for i,m in enumerate(qN) if not (I>>i&1) and (m&R).bit_count()==1),0)
            if not w:return False
            R^=w
        return True
    mark_ok=any(I.bit_count()==alpha and all(not(I>>i&1) or not(qN[i]&I) for i in Q) and quotient_peel(I) for I in range(1<<len(Q)))
    assert 2*p<=t<=g+p<=g+alpha<=2*g,(G.edges,g,t,p,alpha)
    assert (t==2*g)==(p==g)==(p==alpha==g)==(g==alpha and mark_ok)
    if n and nx.is_connected(G) and len(L)==n: assert t<2*g
    if not any(nx.triangles(G).values()): assert (t==2*g)==all(d==1 for _,d in G.degree())
    return g,t,p,alpha

cnt=Counter(); eq=Counter(); strict=Counter(); connected=Counter(); gap=Counter()
for G in nx.graph_atlas_g():
    if not G or min(dict(G.degree()).values())==0:continue
    g,t,p,a=parameters(G); n=len(G); cnt[n]+=1; eq[n]+=t==2*g;strict[n]+=t<g+p;connected[n]+=nx.is_connected(G);gap[(g-p,2*g-t)]+=1
print('networkx',nx.__version__)
print('all isolate-free atlas graphs',sorted(cnt.items()),'total',sum(cnt.values()))
print('connected',sorted(connected.items()),'total',sum(connected.values()))
print('equality',sorted(eq.items()),'total',sum(eq.values()))
print('strict t < g+p',sorted(strict.items()),'total',sum(strict.values()))
print('gap frequencies',sorted(gap.items()))
