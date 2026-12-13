"""Sharp DEI bounds and candidate extremal graphs (Masre--Vetrik 2021).
All graphs are simple and connected, n>=2. Numeric values use Fraction for
integer exponents, float otherwise. The proofs apply to real exponents.
"""
from fractions import Fraction
import networkx as nx

def ix(G,a,b):
    p=Fraction if isinstance(a,int) and isinstance(b,int) else float
    e=nx.eccentricity(G);return sum(p(d)**a*p(e[v])**b for v,d in G.degree())

def join_cliques(s,parts):
    G=nx.complete_graph(s);j=s
    for p in parts:
        G.add_nodes_from(range(j,j+p))
        G.add_edges_from((u,v) for u in range(j,j+p) for v in range(u+1,j+p))
        G.add_edges_from((u,v) for u in range(s) for v in range(j,j+p))
        j+=p
    return G

def vertex_candidates(n,k,a):
    if k==n-1:return [nx.complete_graph(n)]
    if not 1<=k<n-1:return []
    N=n-k
    rset={1} if a>0 else {1,N//2}
    return [join_cliques(k,[r,N-r]) for r in sorted(rset)]

def edge_candidates(n,k):
    if k==n-1:return [nx.complete_graph(n)]
    if not 1<=k<n-1:return []
    G=nx.complete_graph(range(1,n));G.add_node(0)
    G.add_edges_from((0,j) for j in range(1,k+1));out=[G]
    for r in range(max(k,2),n//2+1):
        s=n-r
        G=nx.disjoint_union(nx.complete_graph(r),nx.complete_graph(s))
        G.add_edges_from((i,r+i) for i in range(k));out.append(G)
        if r==k and s>k:
            G=nx.disjoint_union(nx.complete_graph(r),nx.complete_graph(s))
            G.add_edges_from((i,r) for i in range(k));out.append(G)
    return out

def pendant_candidates(n,p):
    if n==2:return [nx.complete_graph(n)] if p==2 else []
    m=n-p
    if not 1<=m<=n:return []
    if m==2 and p<2:return []
    if m==1:return [nx.star_graph(n-1)]
    if p==0:return [nx.complete_graph(n)]
    def make(ls):
        G=nx.complete_graph(m);j=m
        for i,k in enumerate(ls):
            G.add_edges_from((i,v) for v in range(j,j+k));j+=k
        assert j==n
        return G
    out=[]
    if m>=3:out.append(make([p]+[0]*(m-1)))
    if p>=2:
        q,r=divmod(p,m)
        out.append(make([q+1]*r+[q]*(m-r)))
    return out

def matching_candidates(n,beta,a):
    if not 1<=beta<=n//2:return []
    if beta==n//2:return [nx.complete_graph(n)]
    delta=n-2*beta;out=[]
    sset={1,beta} if a>=1 else range(1,beta+1)
    for s in sset:
        q=s+delta;T=beta-s
        if T==0:out.append(join_cliques(s,[1]*q));continue
        js=[1] if a>0 else range(1,min(T,q)+1)
        for j in js:
            u,v=divmod(T,j)
            parts=[2*u+3]*v+[2*u+1]*(j-v)+[1]*(q-j)
            out.append(join_cliques(s,parts))
    return out

def best(Gs,a,b):
    vals=[ix(g,a,b) for g in Gs]
    return (min if a<0 else max)(vals) if vals else None

if __name__=='__main__':
    from time import perf_counter
    exps=[(-1,1),(-2,3),(-4,1),(-10,1),(1,-1),(2,-2),(.5,-1),(.1,-.01)]
    ref={}
    atlas=[G for G in nx.graph_atlas_g() if len(G)>=2 and nx.is_connected(G)]
    for G in atlas:
        n=len(G)
        params=[nx.node_connectivity(G),nx.edge_connectivity(G),sum(d==1 for _,d in G.degree()),len(nx.max_weight_matching(G,maxcardinality=True))]
        for a,b in exps:
            v=ix(G,a,b)
            for i,k in enumerate(params):
                key=i,n,k,a,b
                if key not in ref:ref[key]=v
                elif a<0:ref[key]=min(ref[key],v)
                else:ref[key]=max(ref[key],v)
    fs=[vertex_candidates,edge_candidates,pendant_candidates,matching_candidates]
    counts=[0]*4;t=perf_counter()
    for (i,n,k,a,b),v in ref.items():
        if i in (1,2) and a>=1:continue
        gs=fs[i](n,k,a) if i in (0,3) else fs[i](n,k)
        assert gs and all(len(g)==n and nx.is_connected(g) for g in gs)
        fn=[nx.node_connectivity,nx.edge_connectivity,lambda g:sum(d==1 for _,d in g.degree()),lambda g:len(nx.max_weight_matching(g,maxcardinality=True))][i]
        assert all(fn(g)==k for g in gs),(i,n,k)
        z=best(gs,a,b)
        assert (z==v if isinstance(v,Fraction) else abs(z-v)<1e-8),(i,n,k,a,b,z,v)
        counts[i]+=1
    print('PASS extrema comparisons by invariant',counts,'total',sum(counts),'seconds',round(perf_counter()-t,3))
