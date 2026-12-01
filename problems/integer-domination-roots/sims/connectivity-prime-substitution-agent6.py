import itertools
import networkx as nx
import sympy as sp

x=sp.Symbol('x')

def poly(G):
    n=len(G); nodes=list(G); idx={v:i for i,v in enumerate(nodes)}
    nb=[sum(1<<idx[w] for w in set(G[v])|{v}) for v in nodes]
    full=(1<<n)-1
    cov=[0]*(1<<n); c=[0]*(n+1)
    for mask in range(1,1<<n):
        b=mask&-mask; cov[mask]=cov[mask^b]|nb[b.bit_length()-1]
        if cov[mask]==full:c[mask.bit_count()]+=1
    return sp.Poly(sum(c[i]*x**i for i in range(n+1)),x)

def blow(G,m):
    H=nx.Graph(); H.add_nodes_from((v,i) for v in G for i in range(m))
    for v in G:H.add_edges_from(((v,i),(v,j)) for i in range(m) for j in range(i))
    for u,v in G.edges():H.add_edges_from(((u,i),(v,j)) for i in range(m) for j in range(m))
    return H

def append(H,m,r,s,t,support):
    assert 1<=r<=s<m and t>s
    B=H.copy(); Q=[('extra',i) for i in range(t)]
    B.add_nodes_from(Q); B.add_edges_from(itertools.combinations(Q,2))
    ports=[(support,i) for i in range(r)]
    edges=list(zip(ports,Q[:r])); E=set(edges)
    for u,v in itertools.product(ports,Q[:t-1]):
        if len(edges)==s:break
        if (u,v) not in E:E.add((u,v));edges.append((u,v))
    assert len(edges)==s
    B.add_edges_from(edges)
    return B

count=0
for G in nx.graph_atlas_g():
    if not 2<=len(G)<=4 or not nx.is_connected(G):continue
    support=next((next(iter(G[v])) for v in G if G.degree(v)==1),None)
    if support is None:continue
    for m in (2,3):
        H=blow(G,m); D=poly(G); F=poly(H)
        assert F==sp.Poly(D.as_expr().subs(x,(1+x)**m-1),x)
        for s in range(1,m):
            for r in range(1,s+1):
                t=s+1
                B=append(H,m,r,s,t,support)
                assert nx.node_connectivity(B)==r and nx.edge_connectivity(B)==s
                assert poly(B)==F*sp.Poly((1+x)**t-1,x)
                count+=1
print('Exact subset and connectivity checks:',count)
ps=[x+2,x+4,x*x+3*x+1,x*x+x+1,x*x+2*x+2]
m=7
z=sp.Symbol('z'); ph=(1+x)**m-1
qs=[sp.Poly(sp.resultant(p,z-ph,x),z) for p in ps]
for p,q in zip(ps,qs):
    assert q.is_irreducible and q.degree()==sp.degree(p,x) and q.eval(1)%2==1
    assert sp.rem(q.as_expr().subs(z,ph),p,x)==0
    assert sp.rem(q.as_expr().subs(z,ph),p**2,x)!=0
assert len({q.as_expr() for q in qs})==len(qs)
for i,p in enumerate(ps):
    for j,q in enumerate(qs):
        if i!=j:assert sp.rem(q.as_expr().subs(z,ph),p,x)!=0
print('Exact prime substitution checks:',len(ps),'factors, all pairwise exclusions')
