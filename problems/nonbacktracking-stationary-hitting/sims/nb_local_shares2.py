"""Exact independent local-current checker for the degree-sensitive bound.
Python 3, NetworkX and SymPy. Uses one grounded inverse and only d_v by d_v
updates for each target, not a second full inverse per target.
"""
from itertools import combinations
import networkx as nx
import sympy as sp
Q = sp.Rational


def check(G):
    n = len(G)
    ds = dict(G.degree())
    D = min(ds.values())
    assert D >= 3 and nx.is_connected(G)
    N = sum(ds.values())
    vs = list(G)
    ix = {v: i for i,v in enumerate(vs)}
    d = [ds[v] for v in vs]
    pi = sp.Matrix([Q(x,N) for x in d])
    edges = [(ix[u],ix[v]) for u,v in G.edges()]
    c = {tuple(sorted((u,v))): 1/(1-Q(1,d[u])-Q(1,d[v])) for u,v in edges}
    def C(u,v): return c[tuple(sorted((u,v)))]
    L = sp.zeros(n)
    stars = [Q(0)]*n
    for u,v in edges:
        t = C(u,v)
        L[u,u]+=t; L[v,v]+=t; L[u,v]-=t; L[v,u]-=t
        stars[u]+=t; stars[v]+=t
    A=sp.zeros(n)
    A[:n-1,:n-1]=L[:n-1,:n-1].inv(method='DM')
    F=A*pi
    av=[max(C(v,ix[u])/stars[v] for u in G[vs[v]]) for v in range(n)]
    a=max(av)
    assert all(av[v]<=Q(D,d[v]*(D-1)) for v in range(n))
    w=[]; inc=[Q(0)]*n; ws=Q(0)
    for u,v in edges:
        z=C(u,v)*(A[u,u]+A[v,v]-2*A[u,v]); w.append(z)
        s=C(u,v)/stars[u]; t=C(u,v)/stars[v]
        inc[u]+=z; inc[v]+=z; ws+=(s+t)*z
        assert 0<z<=1 and z*(1-s*t)>=s+t-2*s*t
        assert s+t<=(1+a)*z
        assert (1+a)*z*z<=(1+a)*z-(s+t)+(s+t)*z
    z=sum(x*x for x in w)
    assert sum(w)==n-1 and all(x>=1 for x in inc)
    assert ws<=sum(x*y for x,y in zip(av,inc))<=sum(av)+a*(n-2)
    assert (1+a)*z<=a*(2*n-3)-1+sum(av)
    h=sum(Q(1,x) for x in d)
    corr=sum((1-pi[v])**2/d[v] for v in range(n))
    assert corr==h-Q(2*n-1,N)
    assert D*(z-h)<=2*n-D-2
    gammas=[]
    for v in range(n):
        adj=[ix[u] for u in G[vs[v]]]
        cv=sp.Matrix([C(u,v) for u in adj])
        cp=sp.Matrix([1/(1/x+Q(1,d[v])) for x in cv])
        dc=cv-cp
        f=F-A[:,v]
        z0=sp.Matrix([f[u]-f[v] for u in adj])
        M=sp.Matrix(d[v],d[v],lambda i,j: A[adj[i],adj[j]]-A[adj[i],v]-A[v,adj[j]]+A[v,v])
        zp=(sp.eye(d[v])-M*sp.diag(*dc)).inv(method='DM')*z0
        p0=cv.multiply_elementwise(z0); pp=cp.multiply_elementwise(zp)
        B=1-pi[v]
        assert sum(p0)==sum(pp)==B and min(p0)>=0 and min(pp)>=0
        g=p0.dot(pp)-B*B/d[v]
        assert g==d[v]*z0.dot(dc.multiply_elementwise(zp))-B*B/d[v]
        assert pp.dot(pp)-B*B/d[v]<=g<=p0.dot(p0)-B*B/d[v]
        assert g>=0
        gammas.append(g)
    Delta=sum(gammas)
    assert Delta<=z-corr<=(a*(2*n-3)-1+sum(av))/(1+a)-corr
    assert Delta<=Q(2*n-D-2,D)+Q(2*n-1,N)<=Q(2*n,D)-1-Q(1,n*D)
    return Delta,dict(zip(vs,gammas))


def hub_caps(D,H):
    """Complete depth-H hub tree, replace each leaf by K_(D+1)."""
    G=nx.Graph(); G.add_node(())
    hubs=[()]; caps=[]; layer=[()]
    for level in range(H):
        new=[]
        for p in layer:
            for i in range(D if not p else D-1):
                x=p+(i,)
                if level==H-1:
                    C=[(x,j) for j in range(D+1)]
                    G.add_edges_from(combinations(C,2));G.add_edge(p,C[0]);caps.append(C)
                else:
                    G.add_edge(p,x); hubs.append(x); new.append(x)
        layer=new
    assert len(caps)==(D-2)*len(hubs)+2
    assert len(G)==(D*D-D-1)*len(hubs)+2*(D+1)
    assert min(dict(G.degree()).values())==D
    return G,hubs,caps


def cap_formula(D,N):
    r=1-Q(1,D+1)-Q(1,D); s=1-Q(2,D); t=D*r+s
    ga=Q(D+1,D)*(Q(D,D+1)-Q(D*(D+1),N))**2
    gb=Q(D-1,D)*(s-Q(D,N)*t)**2/(t*(t+1))
    return ga,gb


def hub_formula(D,H,N,depth):
    if depth==0: return Q(0)
    h=H-depth-1
    I=((D-1)**h-1)//(D-2)
    L=(D-1)**h
    vol=D*I+(D*D+D+1)*L
    return D*(D-1)*(Q(1,D)-Q(1,N)-Q(vol,N))**2


def main():
    count=0
    for G in nx.graph_atlas_g():
        if len(G)<4 or not nx.is_connected(G) or min(dict(G.degree()).values())<3:continue
        check(G);count+=1
    print('atlas',count,'PASS',flush=True)
    for D,H in [(3,1),(3,2),(3,3),(4,1),(4,2),(5,1),(6,1),(7,1)]:
        G,hubs,caps=hub_caps(D,H); N=sum(dict(G.degree()).values())
        delta,g=check(G); ga,gb=cap_formula(D,N)
        assert all(g[c[0]]==ga and all(g[v]==gb for v in c[1:]) for c in caps)
        assert all(g[v]==hub_formula(D,H,N,len(v)) for v in hubs)
        assert delta==len(caps)*(ga+D*gb)+sum(hub_formula(D,H,N,len(v)) for v in hubs)
        print('hub-caps',D,H,len(G), 'PASS', 'normalized gap',float(D*delta/len(G)),flush=True)

if __name__=='__main__':main()
