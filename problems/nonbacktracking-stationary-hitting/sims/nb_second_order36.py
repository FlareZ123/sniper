"""Exact rational diagnostics for symmetric residual and missing-star energy.
Dependencies: networkx, sympy. No random floating-point inequalities.
The tested rooted trees are arbitrary BFS trees; the proof covers all trees.
"""
from fractions import Fraction as Q
from itertools import combinations
import networkx as nx
import sympy as sp


def inverse(A):
    B = sp.Matrix(A).inv()
    return [[Q(B[i, j]) for j in range(B.cols)] for i in range(B.rows)]


def check(G):
    G = nx.convert_node_labels_to_integers(G)
    n = len(G)
    deg = dict(G.degree())
    D = min(deg.values())
    assert nx.is_connected(G) and D >= 3
    z = Q(1, D)
    a, kappa = z/(1-z), (1-z)/(1-2*z)
    edges = [tuple(sorted(e)) for e in G.edges()]
    m = len(edges)
    star = [[i for i, e in enumerate(edges) if v in e] for v in range(n)]
    c = [1/(1-Q(1,deg[u])-Q(1,deg[v])) for u,v in edges]
    C = [sum(c[i] for i in star[v]) for v in range(n)]
    def share(v,i): return c[i]/C[v]
    def sign(v,i): return 1 if edges[i][1] == v else -1
    def other(v,i): return edges[i][0] if edges[i][1] == v else edges[i][1]
    def lap(conductance):
        A = [[Q(0) for _ in range(n)] for _ in range(n)]
        for (u,v), w in zip(edges, conductance):
            A[u][u] += w; A[v][v] += w
            A[u][v] -= w; A[v][u] -= w
        return A
    A = lap(c)
    B = inverse([row[:-1] for row in A[:-1]])
    B = [row+[Q(0)] for row in B]+[[Q(0)]*n]
    # P_ef/sqrt(c_e*c_f) is an incidence difference of the Green kernel.
    raw = [[Q(0)]*m for _ in range(m)]
    H = [[Q(0)]*m for _ in range(m)]
    norm = Q(0)
    for i,(u,v) in enumerate(edges):
        for j in range(i,m):
            r,t = edges[j]
            p = B[u][r]-B[u][t]-B[v][r]+B[v][t]
            h = p-sum(Q(sign(k,i)*sign(k,j),1)/C[k] for k in set(edges[i])&set(edges[j]))
            raw[i][j]=raw[j][i]=p
            H[i][j]=H[j][i]=h
            norm += (1 if i==j else 2)*c[i]*c[j]*h*h
    w = [c[i]*raw[i][i] for i in range(m)]
    s = [share(u,i) for i,(u,v) in enumerate(edges)]
    t = [share(v,i) for i,(u,v) in enumerate(edges)]
    ell = [(x+y-2*x*y)/(1-x*y) for x,y in zip(s,t)]
    loss = [x+y-l for x,y,l in zip(s,t,ell)]
    eta = [q-l for q,l in zip(w,ell)]
    assert all(0<=e<=1 for e in eta)
    F, S2 = sum(eta), sum(e*e for e in eta)
    Q0 = sum(x*y*l for x,y,l in zip(s,t,ell))
    diag = sum((e-l)**2 for e,l in zip(eta,loss))
    off = norm-diag
    assert norm==F+Q0 and off>=0 and F==sum(loss)-1
    assert Q0<=n*a*a and sum(l*l for l in loss)<=2*n*a**3
    V = sum((share(v,i)-Q(1,deg[v]))**2 for v in range(n) for i in star[v])
    L = sum(z-Q(1,deg[v]) for v in range(n))
    F0 = sum(Q(1,deg[v]+1) for v in range(n))-1
    Lam = (1-z)**2*(D-4)**2/2-1
    assert V<=n*z**3/(4*(1-z)*(1-2*z))
    if D>=6: assert F<=F0-Lam*V
    # H_ij is the raw residual, so multiply by c_i*c_j for squared entries.
    star_rows=0
    for v in range(n):
        for i in star[v]:
            actual=sum(c[j]*sign(v,i)*sign(v,j)*H[j][i] for j in star[v] if j!=i)
            assert actual==share(v,i)-w[i]
            star_rows+=1
    # Each rooted tree checks the missing-entry inequality independent of walks.
    roots=sorted(set([0,n//2,n-1]))
    Tcount=0
    for root in roots:
        parents=dict(nx.bfs_predecessors(G,root))
        edge_idx={e:i for i,e in enumerate(edges)}
        chosen={v:edge_idx[tuple(sorted((v,u)))] for v,u in parents.items()}
        T=set(chosen.values()); assert len(T)==n-1
        inc=Q(0); xt=Q(0); err=Q(0); rowlb=Q(0); base=Q(0)
        for v in range(n):
            J=star[v]
            j=chosen.get(v)
            u={i:w[i]-share(v,i) for i in J}
            assert min(u.values())>=0
            rowlb+=sum(share(v,i)*u[i]**2 for i in J)
            if j is not None:
                sj=share(v,j); tj=share(other(v,j),j)
                inc+=sum(c[i]*c[j]*H[i][j]**2 for i in J)
                xt+=sum((c[i]*raw[i][j]*sign(v,i)*sign(v,j)-share(v,i))**2 for i in J)
                err+=2*sj*u[j]*sum(share(v,i)*u[i]/(1-share(v,i)) for i in J if i!=j)
                base+=2*tj*eta[j]+tj*tj
        Gmiss=norm-inc
        assert inc<=(norm+diag)/2
        assert Gmiss>=rowlb-err
        assert xt<=inc+(kappa-1)*off+base
        assert err<=4*a*a*F/(1-a)+2*kappa*a*a*(F+n*a)/(1-a)
        if D>=10:
            assert xt<=(F+S2)/2+6*n*z*z
            assert xt<=F+L+n*z*z+Q(7,2)*z*(F-S2)+28*n*z**3
        Tcount+=1
    # Independently solve the base and modified grounded networks for pi.
    pi=[Q(deg[v],2*m) for v in range(n)]
    def ports(v, conductance, A):
        I=[u for u in range(n) if u!=v]
        Z=sp.Matrix([[A[u][j] for j in I] for u in I])
        f0=Z.inv()*sp.Matrix([pi[u] for u in I])
        f={u:Q(f0[k]) for k,u in enumerate(I)}
        return [conductance[i]*f[other(v,i)] for i in star[v]]
    Delta=Q(0); X=Q(0)
    for v in range(n):
        p=ports(v,c,A)
        cp=c.copy()
        for i in star[v]: cp[i]=1/(1/c[i]+Q(1,deg[v]))
        pp=ports(v,cp,lap(cp))
        assert min(p)>=0 and min(pp)>=0 and sum(p)==sum(pp)==1-pi[v]
        Delta+=sum(x*y for x,y in zip(p,pp))-(1-pi[v])**2/deg[v]
        X+=sum((p[k]-(1-pi[v])*share(v,i))**2 for k,i in enumerate(star[v]))
    if D>=10:
        assert X<=(F+S2)/2+6*n*z*z
        assert X<=F+L+n*z*z+Q(7,2)*z*(F-S2)+28*n*z**3
        assert Delta<=(F+S2)/2+8*n*z*z
        assert Delta<=n*z+122*n*z**3
    return star_rows,Tcount,Delta


def cases():
    for G in nx.graph_atlas_g():
        if len(G)>0 and min(dict(G.degree()).values())>=3 and nx.is_connected(G): yield G
    # Dense regular, irregular, and bridge examples (D>=10) and negative control.
    for d in [10,11,15]:
        yield nx.complete_graph(d+1)
        G=nx.complete_graph(d+3); G.remove_edges_from([(0,1),(0,2),(3,4),(5,6)])
        yield G
    G=nx.disjoint_union(nx.complete_graph(11),nx.complete_graph(11));G.add_edge(0,11);yield G
    G=nx.disjoint_union(nx.cycle_graph(4),nx.complete_graph(4));G.add_edges_from((i,i+4) for i in range(4));yield G
    yield nx.complete_bipartite_graph(10,12)
    for d in [5,10]:
        G=nx.disjoint_union(nx.complete_graph(d+1),nx.complete_graph(d+2));G.add_edge(0,d+1);yield G

if __name__=='__main__':
    n=rows=trees=positive=0
    for G in cases():
        r,t,d=check(G);n+=1;rows+=r;trees+=t;positive+=d>0
    print(f'PASS {n} graphs, {rows} exact star rows, {trees} rooted-tree inequalities, {positive} positive gaps')
