"""Exact rational diagnostics for fractional hub and codegree estimates."""
import itertools
from fractions import Fraction as F
import random
import networkx as nx

def diagnostic(G,H):
    n=len(G); H=set(H); L=set(G)-H; l=len(L)
    if not l or not nx.is_connected(G): return False
    ds=dict(nx.all_pairs_shortest_path_length(G))
    if max(max(r.values()) for r in ds.values())!=3: return False
    y={v:sum(ds[v][u]==2 for u in L) for v in H}
    K=sum(ds[u][w]==3 and any(v in H and ds[v][w]==2 for v in G[u]) for u in L for w in L)
    p={}
    for u in L:
        h=[v for v in G[u] if v in H and y[v]]
        den=max(l,sum(y[v] for v in h))
        for v in h:p[u,v]=F(y[v],den)
    M=sum(p.values(),F(0)); a={v:sum((p.get((u,v),F(0)) for u in L),F(0)) for v in H}
    assert M>=F(K,l)
    qL=sum(ds[u][w]<=2 for u,w in itertools.combinations(L,2))
    qLH=sum(ds[u][v]<=2 for u in L for v in H)
    assert qL>=F(l,2)*sum(a[v]**2/y[v] for v in H if y[v])-M/2
    assert qLH>=sum(y.values())
    q=sum(ds[u][w]<=2 for u,w in itertools.combinations(G,2))
    assert (q+M/2)**2>=2*l*M**2
    D=max(dict(G.degree()).values()); s=sum(ds[u][w]==2 for u in G for w in G)
    S=sum(G.degree(v)*(1+sum(d==2 for d in ds[v].values())) for v in G)-n*(n-1)
    low={(u,v) for u in G for v in G[u] if 2*len(set(G[u])&set(G[v]))<D}
    A1={(u,w) for u in G for w in G if ds[u][w]==2 and any((u,v) not in low and ds[v][w]==1 for v in G[u])}
    assert D*len(A1)<=2*S
    if D>=100:
        H0={v for v in G if 100*G.degree(v)<99*D}
        T=H0|{v for v in G if 4*sum((u,v) in low for u in G[v])>D}
        X={u for u,v in low if v not in T}
        assert D*D*(len(T)-len(H0))<=12*(s+S)
        assert D*D*len(X)<=20*S
    return True

def packing_example(p,l):
    G=nx.Graph(); A=list(range(p)); B=list(range(p,2*p)); U=[list(range(2*p+i*l,2*p+(i+1)*l)) for i in range(p)]
    G.add_edges_from(itertools.combinations(A,2)); G.add_edges_from((B[0],B[i]) for i in range(1,p))
    G.add_edges_from((v,h) for i in range(p) for v in U[i] for h in (A[i],B[i]))
    ds=dict(nx.all_pairs_shortest_path_length(G)); n=len(G)
    assert nx.diameter(G)==3
    assert all(ds[U[i][0]][U[j][0]]==3 for i,j in itertools.combinations(range(p),2))
    assert all(ds[x][y]<=2 for i in range(p) for x,y in itertools.combinations(U[i]+[A[i],B[i]],2))
    q=sum(ds[u][v]<=2 for u,v in itertools.combinations(G,2))
    Dp=p*(n-1)+p*(l+2)*(l+1)//2
    assert G.number_of_edges()+q-Dp==(3*p-2)*l-p-(p-1)*(p-2)//2

rng=random.Random(5016); count=0
for G in nx.graph_atlas_g():
    if len(G)<4 or not nx.is_connected(G) or nx.diameter(G)!=3:continue
    for mask in range(1<<len(G)):
        H=[v for v in G if mask>>v&1]
        count+=diagnostic(G,H)
for i in range(100):
    G=nx.gnp_random_graph(100+i,0.12+0.001*i,seed=rng.randrange(2**32))
    H=rng.sample(list(G),len(G)//3)
    count+=diagnostic(G,H)
for t in (40,60,80):
    G=nx.Graph(); groups=[list(range(i*t,(i+1)*t)) for i in range(6)]
    for i in range(6):
        G.add_edges_from(itertools.combinations(groups[i],2))
        G.add_edges_from(itertools.product(groups[i],groups[(i+1)%6]))
    count+=diagnostic(G,rng.sample(list(G),t))
for p in range(3,25):
    for l in range(1,5): packing_example(p,l)
print('fractional/codegree diagnostics:',count,'; packing family instances:',22*4)
