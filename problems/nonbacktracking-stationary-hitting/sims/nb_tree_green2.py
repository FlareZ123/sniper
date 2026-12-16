"""Exact rational checker for local irregular tree Green bounds.
NetworkX/SymPy; NumPy proposes a rational spectral-gap lower bound which
is certified by exact positive pivots, so no numerical eigenvalue is trusted.
All square-root-scaled matrices are represented by similar rational matrices
U = D^(-1/2) X D^(1/2); ||X||_F^2 = sum d_u/d_v U_uv^2.
"""
import argparse
import networkx as nx
import numpy as np
import sympy as sp
Q = sp.Rational


def certified_gap(L0, d):
    n=len(d); N=sum(d)
    W=np.array(L0.tolist(), dtype=float)/np.sqrt(np.outer(d,d))
    guess=float(np.linalg.eigvalsh(W)[1])
    assert guess>0
    den=10000
    while guess*den<2: den*=10
    lam=Q(max(1,int(guess*den*.9)),den)
    # K0 - lam*(I-h h^T/N) is PSD iff the corresponding congruent
    # Laplacian minus lam*D plus lam*d*d^T/N is PSD. It kills constants.
    # A positive definite principal grounded minor certifies PSD exactly.
    v=sp.Matrix(d)
    M=(L0-lam*sp.diag(*d)+lam*(v*v.T)/N)[:n-1,:n-1].tolist()
    for i in range(n-1):
        pivot=M[i][i]
        assert pivot>0,('nonpositive exact pivot',i,lam,pivot)
        for j in range(i+1,n-1):
            for k in range(j,n-1):
                M[k][j]=M[j][k]=M[k][j]-M[k][i]*M[j][i]/pivot
    return lam


def center(vals):
    mu=sum(vals)/len(vals)
    return sp.Matrix([x-mu for x in vals])


def check(G):
    G=nx.convert_node_labels_to_integers(G); n=len(G)
    d=[G.degree(v) for v in range(n)]; D=min(d); N=sum(d)
    assert D>=3 and nx.is_connected(G)
    kappa=Q(D,D-2); I=sp.eye(n); di=sp.diag(*[Q(1,x) for x in d]);
    P0=sp.ones(n,1)*sp.Matrix([d])/N; P=I-P0
    C=sp.zeros(n); A=sp.zeros(n)
    for u,v in G.edges():
        C[u,v]=C[v,u]=1/(1-Q(1,d[u])-Q(1,d[v])); A[u,v]=A[v,u]=1
    L=sp.diag(*[sum(C[v,:]) for v in range(n)])-C
    L0=sp.diag(*d)-A; B=di*L0; S=di*A; J=di*L; E=J-B
    assert J*P0==P0*J==sp.zeros(n)
    H=(J+P0).inv(method='DM')-P0; M=H*di
    assert J*H==H*J==P and M==M.T and M*sp.Matrix(d)==sp.zeros(n,1)
    lam=certified_gap(L0,d)
    def colnorm(x,v):return sum(Q(d[u],d[v])*x[u]**2 for u in range(n))
    def norm(X):return sum(colnorm(X[:,v],v) for v in range(n))
    def star_col(x,v):return center([C[u,v]*(x[v]-x[u])/d[v] for u in G[v]])
    def star(X):return [star_col(X[:,v],v) for v in range(n)]
    def starnorm(X):return sum(z.dot(z) for z in star(X))
    def inner(X,Y):return sum(Q(d[u],d[v])*X[u,v]*Y[u,v] for u in range(n) for v in range(n))
    tau=[]; gammas=[]; radii=0; maxr=0; unique=0; overlaps=0; localbest=0
    Q1=I+S-di; assert starnorm(Q1)==0
    for v in range(n):
        adj=list(G[v]); cv=sp.Matrix([C[u,v] for u in adj]); dc0=center(list(cv))
        a2=dc0.dot(dc0)/d[v]**2
        b2=max(C[u,v]**2/(d[u]*d[v]) for u in adj)
        tau2=a2+b2; tau.append(tau2)
        assert a2<=Q(kappa**4,4*d[v]*D**2) and b2<=kappa**2/(d[v]*D)
        p=sp.Matrix([C[u,v]*(M[v,v]-M[u,v]) for u in adj]); Bv=1-Q(d[v],N)
        assert sum(p)==Bv and min(p)>=0
        assert star_col(H[:,v],v)==center(list(p))
        # Rank update of the modified network, whose incident resistances
        # rise by 1/d_v. Cross-energy identity gives the literal local gap.
        cp=sp.Matrix([1/(1/x+Q(1,d[v])) for x in cv]); dc=cv-cp
        z=sp.Matrix([M[v,v]-M[u,v] for u in adj])
        R=sp.Matrix(d[v],d[v],lambda i,j:M[adj[i],adj[j]]-M[adj[i],v]-M[v,adj[j]]+M[v,v])
        zp=(sp.eye(d[v])-R*sp.diag(*dc)).inv(method='DM')*z
        pp=cp.multiply_elementwise(zp)
        gamma=p.dot(pp)-Bv**2/d[v]
        assert sum(pp)==Bv and min(pp)>=0
        assert 0<=gamma<=p.dot(p)-Bv**2/d[v]
        assert gamma==d[v]*z.dot(dc.multiply_elementwise(zp))-Bv**2/d[v]
        gammas.append(gamma)
        dist=nx.single_source_shortest_path_length(G,v); far=max(dist.values()); best=None
        # Every admissible radius, not merely the guaranteed global girth radius.
        for r in range(1,far+1):
            if any(sum(dist[w]==dist[u]-1 for w in G[u])!=1 for u in range(n) if 0<dist[u]<=r):break
            if any(dist[u]==dist[w]<r for u,w in G.edges()):break
            cur={}; parent={}; f=[Q(0)]*n; f[v]=Q(d[v]-1,d[v]**2)
            for j in range(1,r+1):
                for u in range(n):
                    if dist[u]!=j:continue
                    w=next(w for w in G[u] if dist[w]==j-1);parent[u]=w
                    cur[u]=Q(1,d[v]) if j==1 else cur[w]/(d[w]-1)
                    f[u]=cur[u]/d[u]
                assert sum(cur[u] for u in cur if dist[u]==j)==1
                assert all(cur[u]<=Q(1,d[v]*(D-1)**(j-1)) for u in cur if dist[u]==j)
            x=sp.Matrix([d[v]*z for z in f]); assert star_col(x,v)==sp.zeros(d[v],1)
            if r==1:assert x==Q1[:,v]
            b=[Q(0)]*n; e=[Q(0)]*n; arrivals=[0]*n
            moment=Q(0)
            for u in cur:
                if dist[u]!=r:continue
                moment+=cur[u]**2/d[u]
                others=[w for w in G[u] if w!=parent[u]]
                e[u]=cur[u]*(sum(C[u,w] for w in others)/d[u]-1)
                assert 0<=e[u]<=(kappa-1)*cur[u]
                for w in others:
                    b[w]+=C[u,w]*f[u]; arrivals[w]+=1
            xi=max(Q(arrivals[u],d[u]) for u in range(n)); assert xi<=1
            if max(arrivals)<=1:unique+=1;assert xi<=Q(1,D)
            else:overlaps+=1
            res=I[:,v]-J*x
            assert res==sp.Matrix([Q(d[v],d[u])*(b[u]-e[u]) for u in range(n)])
            assert colnorm(res,v)==d[v]*sum((b[u]-e[u])**2/d[u] for u in range(n))
            bound=d[v]*((kappa-1)**2+kappa**2*xi)*moment
            assert colnorm(res,v)<=bound<=((kappa-1)**2+kappa**2*xi)/(D*(D-1)**(r-1))
            err=H[:,v]-P*x; assert err==H*res
            zstar=star_col(err,v); assert zstar==star_col(H[:,v],v)
            assert zstar.dot(zstar)<=tau2*colnorm(err,v)<=tau2*colnorm(res,v)/lam**2
            assert gamma<=tau2*bound/lam**2
            best=tau2*bound/lam**2 if best is None else min(best,tau2*bound/lam**2)
            radii+=1; maxr=max(maxr,r)
        assert best is not None;localbest+=best
    Delta=sum(gammas); assert Delta<=localbest
    g=nx.girth(G); ell=(g-1)//2
    tau_global=kappa**4/Q(4*D**3)+kappa**2/Q(D**2)
    assert max(tau)<=tau_global
    coarse=n*tau_global*((kappa-1)**2+kappa**2)/(lam**2*D*(D-1)**(ell-1))
    assert Delta<=coarse and maxr>=ell
    # Bipartite rank-one mode is removed exactly without an eigenvector
    # perturbation estimate for the weighted Laplacian.
    Z=sp.zeros(n); bip=nx.is_bipartite(G)
    if bip:
        col=nx.bipartite.color(G); z=sp.Matrix([1 if col[v] else -1 for v in range(n)])
        Z=z*(z.T*sp.diag(*d))/N
        assert S*Z==-Z and P0*Z==Z*P0==sp.zeros(n) and Z*Z==Z
    Qs=Q1+Z/2; R=P-J*Qs
    T=S*S-P0-Z; U=B*di; V=-E*Qs
    assert R==T+U+V
    assert norm(T)==sp.trace(S**4)-1-int(bip)
    assert norm(U)<=Q(n,D**2)*(1+Q(1,D))
    assert norm(E)<=(kappa-1)**2*n*(1+Q(1,D))
    assert norm(V)<=4*norm(E)
    assert starnorm(Qs)<=int(bip)*kappa**4/Q(4*D**2*N)
    err=H-P*Qs; assert err==H*R
    assert norm(err)<=norm(R)/lam**2 and starnorm(err)<=tau_global*norm(err)
    for X,Y in [(T,U),(T,V),(U,V)]:assert inner(X,Y)**2<=norm(X)*norm(Y)
    assert Delta<=starnorm(H)
    # Push forward the exact truncated potential on the universal covering
    # tree. This tests all path lengths through g-2, including colliding
    # endpoints beyond the injective BFS ball. Rectangular incidence
    # matrices use rational row/column scaling; no square roots are formed.
    arcs=[(u,v) for u in G for v in G[u]]; ai={a:j for j,a in enumerate(arcs)}; assert len(arcs)==N
    Uarc=sp.MutableSparseMatrix(n,N,{(u,j):Q(1,d[u]) for j,(u,v) in enumerate(arcs)})
    Vt=sp.MutableSparseMatrix(N,n,{(j,v):1 for j,(u,v) in enumerate(arcs)})
    Pa=sp.MutableSparseMatrix(N,N,{(i,ai[v,w]):Q(1,d[v]-1) for i,(u,v) in enumerate(arcs) for w in G[v] if w!=u})
    assert Pa*sp.ones(N,1)==sp.ones(N,1) and sp.ones(1,N)*Pa==sp.ones(1,N)
    fd=[(1-Q(1,d[u]))*C[u,v] for u,v in arcs]
    ed=[(sum(C[v,:])-C[u,v])/d[v]-1 for u,v in arcs]
    assert all(1<=f<=kappa and 0<=e<=kappa-1 for f,e in zip(fd,ed))
    BA=(Pa*sp.diag(*fd)-sp.diag(*ed))*Vt
    assert BA*sp.ones(n,1)==sp.ones(N,1)
    assert sum(BA[a,v]**2/d[v] for a in range(N) for v in range(n))<=n*((kappa-1)**2+kappa**2/D)
    # Arc uniform and bipartite sign contributions, the latter with the
    # exact weighted K z relation rather than a regularity assumption.
    UJ=sp.ones(n,N)/N
    UZ=sp.zeros(n,N)
    if bip:
        za=sp.Matrix([z[u] for u,v in arcs]); UZ=z*za.T/N
        assert Pa*za==-za and za.T*Pa==-za.T
        assert UZ*BA==Z*J/2
    left=Uarc; W=I-di; nb_lengths=0; Dmat=sp.diag(*d)
    for ell2 in range(1,g-1):
        W=W+left*Vt
        assert di*W.T*Dmat==W
        assert W*sp.ones(n,1)==(ell2+1)*sp.ones(n,1)-di*sp.ones(n,1)
        assert starnorm(W)==0
        R0=I-J*W
        assert di*R0.T*Dmat==left*BA
        Wp=W+(-1)**(ell2-1)*Z/2
        Rp=P*(I-J*Wp)*P
        assert di*Rp.T*Dmat==(left-UJ-(-1)**(ell2-1)*UZ)*BA*P
        assert starnorm(Wp*P)==starnorm(Wp+di*P0)
        # The two-sided centered resolvent approximation is exact.
        X=H-P*Wp*P
        assert X==H*Rp and norm(X)<=norm(Rp)/lam**2
        assert starnorm(X)<=tau_global*norm(X)
        left=left*Pa;nb_lengths+=1
    return {'n':n,'D':D,'g':g,'radii':radii,'maxr':maxr,'unique':unique,'overlap':overlaps,'delta':float(Delta),'lambda_cert':float(lam),'nb_lengths':nb_lengths}


def cases():
    yield 'Petersen',nx.petersen_graph()
    yield 'Heawood',nx.heawood_graph()
    yield 'McGee',nx.LCF_graph(24,[12,7,-7],8)
    yield 'Tutte-Coxeter',nx.LCF_graph(30,[-13,-9,7,-7,9,13],5)
    G=nx.disjoint_union(nx.petersen_graph(),nx.petersen_graph());G.add_edge(0,10);yield 'irregular-Petersen-bridge',G
    G=nx.disjoint_union(nx.LCF_graph(24,[12,7,-7],8),nx.complete_graph(4));G.add_edge(0,24);yield 'mixed-girth-cage-clique',G
    yield 'biregular-K3,7',nx.complete_bipartite_graph(3,7)
    G=nx.complete_bipartite_graph(7,9);G.remove_edges_from([(0,7),(0,8),(1,9),(2,10),(3,11),(4,12)]);yield 'irregular-dense-bipartite',G
    G=nx.complete_graph(12);G.remove_edges_from([(0,1),(0,2),(0,3),(1,4),(2,5),(3,6)]);yield 'irregular-dense-nonbipartite',G
    yield 'Hoffman-Singleton',nx.hoffman_singleton_graph()


def main():
    p=argparse.ArgumentParser();p.add_argument('--skip-atlas',action='store_true');p.add_argument('--case');args=p.parse_args()
    if not args.skip_atlas and not args.case:
        totals={'graphs':0,'radii':0,'unique':0,'overlap':0,'nb_lengths':0}
        for G in nx.graph_atlas_g():
            if len(G)<4 or not nx.is_connected(G) or min(dict(G.degree()).values())<3:continue
            z=check(G);totals['graphs']+=1
            for k in ['radii','unique','overlap','nb_lengths']:totals[k]+=z[k]
        print('All min-degree-three atlas:',totals,'PASS',flush=True)
    for name,G in cases():
        if args.case and args.case!=name:continue
        print(name,check(G),'PASS',flush=True)

if __name__=='__main__':main()
