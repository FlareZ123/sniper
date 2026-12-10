#!/usr/bin/env python3
"""Exact rational replay of the weighted vertex/arc Green relation.

Usage: python nb_arc_resolvent2.py [--skip-atlas] [--random]
Dependencies: networkx, sympy; NumPy only for optional random diagnostics.
All exact matrix calculations use M^(-1/2)-similar rational coordinates.
The random diagnostic is illustrative, not the proof of the probability limit.
"""
import argparse
from fractions import Fraction
import networkx as nx
import sympy as sp

Q = sp.Rational


def graph_data(graph):
    g = nx.convert_node_labels_to_integers(graph)
    n = len(g)
    adj = [sorted(g[v]) for v in range(n)]
    d = [len(row) for row in adj]
    N = sum(d)
    assert min(d) >= 3 and nx.is_connected(g)
    A = sp.zeros(n)
    L = sp.zeros(n)
    c = {}
    for u, v in g.edges:
        A[u, v] = A[v, u] = 1
        c[u, v] = c[v, u] = 1 / (1 - Q(1, d[u]) - Q(1, d[v]))
        L[u, u] += c[u, v]
        L[v, v] += c[u, v]
        L[u, v] -= c[u, v]
        L[v, u] -= c[u, v]
    M = sp.diag(*d)
    Mi = sp.diag(*[Q(1, a) for a in d])
    pi = sp.Matrix([Q(a, N) for a in d])
    P0 = sp.ones(n, 1) * pi.T
    Pi = sp.eye(n) - P0
    Z = sp.zeros(n)
    if nx.is_bipartite(g):
        col = nx.bipartite.color(g)
        signs = sp.Matrix([1 - 2*col[v] for v in range(n)])
        Z = signs * (M*signs).T / N
    Khat = Mi*L
    G = (Khat+P0).inv(method='DM') - P0
    assert Khat*G == Pi and G*Khat == Pi and G*P0 == P0*G == sp.zeros(n)
    return g, adj, d, N, A, L, c, M, Mi, pi, P0, Pi, Z, G


def center(vals):
    mean = sum(vals)/len(vals)
    return [x-mean for x in vals]


def star(X, adj, d, c):
    return [z for v, nbrs in enumerate(adj) for z in center([
        c[v,u]*(X[v,v]-X[u,v])/d[v] for u in nbrs])]


def sq(x):
    return sum(a*a for a in x)


def frob2(X, d):
    return sum(Q(d[u], d[v])*X[u,v]**2 for u in range(len(d)) for v in range(len(d)))


def posdef(X):
    # Sylvester criterion by exact no-pivot Schur elimination.
    X = X.copy()
    assert X == X.T
    for k in range(X.rows):
        if X[k,k] <= 0:
            return False
        for i in range(k+1, X.rows):
            for j in range(i, X.rows):
                X[i,j] -= X[i,k]*X[k,j]/X[k,k]
                X[j,i] = X[i,j]
    return True


def girth(g):
    # Independent BFS from every root.
    ans = len(g)+1
    for v in g:
        dist, pred = {v:0}, {v:None}
        queue = [v]
        for u in queue:
            for w in g[u]:
                if w not in dist:
                    dist[w] = dist[u]+1
                    pred[w] = u
                    queue.append(w)
                elif pred[u] != w and pred[w] != u:
                    ans = min(ans, dist[u]+dist[w]+1)
    return ans


def cycle_star(adj, d, c, g):
    # Enumerate simple paths of length g-1 between adjacent endpoints.
    # Their union with the closing edge is exactly one g-cycle.
    def walk(v, u, left, seen):
        if left == 0:
            return Q(int(v == u))
        if v == u:
            return Q(0)
        val = Q(0)
        for w in adj[v]:
            if w not in seen:
                z = walk(w, u, left-1, seen | {w})
                val += z if w == u else z/(d[w]-1)
        return val
    out = []
    for v, nbrs in enumerate(adj):
        vals = [-c[v,u]*walk(v,u,g-1,{v})/(d[v]*d[u]) for u in nbrs]
        out.extend(center(vals))
    return out


def exact_case(graph, arc_inverse=True, gap=True, t=None):
    g, adj, d, N, A, L, c, M, Mi, pi, P0, Pi, Z, G = graph_data(graph)
    n = len(g)
    D = min(d)
    arcs = [(v,u) for v in range(n) for u in adj[v]]
    ix = {a:i for i,a in enumerate(arcs)}
    rev = [ix[u,v] for v,u in arcs]
    start = [list(range(sum(d[:v]),sum(d[:v+1]))) for v in range(n)]
    T = sp.zeros(n,N)
    H = sp.zeros(n,N)
    for i,(v,u) in enumerate(arcs):
        T[v,i]=1
        H[u,i]=1
    X = Pi
    # Reconstruct the arc inverse columnwise from a separately solved
    # weighted vertex Green matrix.  Verify every directed-arc equation,
    # zero column sum, and tail projection.  This uses no numerical solve.
    f = G*X
    f = f-sp.ones(n,1)*(sp.ones(1,n)*X)/N
    Y = sp.Matrix(N,n,lambda i,j: c[arcs[i]]*((1-Q(1,d[arcs[i][0]]))*f[arcs[i][1],j]-Q(1,d[arcs[i][1]])*f[arcs[i][0],j]))
    assert sp.ones(1,N)*Y == sp.zeros(1,n)
    SY = T*Y
    for i,(v,u) in enumerate(arcs):
        assert (d[u]-1)*Y[i,:]+Y[rev[i],:]-SY[u,:] == (d[u]-1)*X[u,:]
    assert G == Pi*(sp.eye(n)-Mi)*Pi+Mi*SY
    if arc_inverse:
        P = sp.zeros(N)
        for i,(v,u) in enumerate(arcs):
            for j in start[u]:
                if j != rev[i]:
                    P[i,j] = Q(1,d[u]-1)
        J = sp.ones(N)/N
        R = (sp.eye(N)-P+J).inv(method='DM')-J
        assert R*H.T*Pi == Y
        assert G == Pi*(sp.eye(n)-Mi)*Pi+Mi*T*R*H.T
    x = star(G,adj,d,c)
    V = sq(x)
    Delta = None
    if gap:
        # Independent direct grounded Laplacian energy differences.
        Delta = Q(0)
        for v in range(n):
            Lp=L.copy()
            for u in adj[v]:
                cp=1/(1/c[v,u]+Q(1,d[v]))
                dc=cp-c[v,u]
                Lp[v,v]+=dc; Lp[u,u]+=dc
                Lp[v,u]-=dc; Lp[u,v]-=dc
            rows=[u for u in range(n) if u!=v]
            b=sp.Matrix([-pi[u] for u in rows])
            Ep=(b.T*Lp.extract(rows,rows).inv(method='DM')*b)[0]
            # base energy b^T f, with positive source at v
            E=(G[v,v]-sum(pi[u]*G[u,v] for u in range(n)))/d[v]
            assert E == G[v,v]/d[v]
            Delta+=d[v]*(Ep-E)-(1-pi[v])**2/d[v]
        assert Q(D-2,D-1)*V <= Delta <= V
    gth=girth(g)
    W=sp.eye(n)-Mi
    Zpresent=Z!=sp.zeros(n)
    if t is not None:
        S=Mi*A-P0+Z
        assert t*t>=Q(1,D-1) and 2*t<1
        assert posdef(M*(t*sp.eye(n)-S)) and posdef(M*(t*sp.eye(n)+S))
        kap=Q(D,D-2)
        tau2=kap**2/D**2+kap**4/(4*D**3)
    # Recursive exact directed path counts without a dense arc product.
    Pwalk=H.T
    maxL=max(gth-1,5 if t is not None else gth-1)
    for j in range(1,maxL+1):
        Wj=Mi*T*Pwalk
        B=Wj-P0-(-1)**j*Z
        W+=Wj
        assert Wj*sp.ones(n,1)==sp.ones(n,1)
        assert M*Wj==(M*Wj).T
        if j<=gth-2:
            assert sq(star(W,adj,d,c))==0
        if j==gth-1:
            assert star(W,adj,d,c)==cycle_star(adj,d,c,gth)
        if t is not None:
            assert frob2(B,d)<=n*(2**(j-1)*t**j)**2
            appr=Pi*W*Pi+(-1)**(j-1)*Z/2
            err=sq([a-b for a,b in zip(x,star(appr,adj,d,c))])
            E2=tau2*n*(2*t)**(2*j+2)/(4*(1-2*t)**2)
            assert err<=E2
            assert star(appr,adj,d,c)==[a+b+(-1)**(j-1)*z for a,b,z in zip(star(W,adj,d,c),star(Mi*P0,adj,d,c),star(Z/2,adj,d,c))]
        if j<maxL:
            totals=T*Pwalk
            Pwalk=sp.Matrix(N,n,lambda i,k:(totals[arcs[i][1],k]-Pwalk[rev[i],k])/(d[arcs[i][1]]-1))
    return n,N,gth,V,Delta


def exact_suite(skip_atlas=False):
    if not skip_atlas:
        count=ports=0
        for g in nx.graph_atlas_g():
            if len(g)>=4 and min(dict(g.degree()).values())>=3 and nx.is_connected(g):
                n,N,*_=exact_case(g)
                count+=1;ports+=N
        print('exact atlas: %d graphs, %d directed ports PASS'%(count,ports),flush=True)
    # Include an irregular dense nonbipartite case and a genuinely
    # irregular bipartite case; both certify a rational t<1/2.
    g=nx.complete_graph(16)
    g.remove_edges_from([(0,1),(0,2),(3,4)])
    b=nx.complete_bipartite_graph(12,13)
    b.remove_edges_from([(0,12),(0,13),(1,14)])
    for name,G,t in [('dense-irregular',g,Q(2,5)),('bipartite-irregular',b,Q(9,20))]:
        n,N,gth,V,delta=exact_case(G,arc_inverse=False,gap=True,t=t)
        print('%s: n=%d arcs=%d girth=%d t=%s five exact tail bounds PASS'%(name,n,N,gth,t),flush=True)


def random_diagnostic():
    import numpy as np
    rng=np.random.default_rng(20261210)
    for n in (48,96,192,384):
        vals=[]; preds=[]
        for _ in range(8):
            A=np.triu((rng.random((n,n))<0.5).astype(float),1); A+=A.T
            d=A.sum(1); N=d.sum(); h=np.sqrt(d); P0=np.outer(h,h)/N
            R=1-1/d[:,None]-1/d[None,:]
            c=A/R
            K=(np.diag(c.sum(1))-c)/np.sqrt(d[:,None]*d[None,:])
            X=np.linalg.inv(K+P0)-P0
            F=X/np.sqrt(d[:,None]*d[None,:])
            p=c*(np.diag(F)[:,None]-F)
            p-=A*p.sum(1)[:,None]/d[:,None]
            B=c*(A@np.diag(1/(d-1))@A)/(d[:,None]*d[None,:])
            B-=A*B.sum(1)[:,None]/d[:,None]
            vals.append(n**3*np.sum(p*p));preds.append(n**3*np.sum(B*B))
        print('random p=1/2 n=%d  mean n^3 V=%.6f  mean n^3 triangle=%.6f'%(n,np.mean(vals),np.mean(preds)),flush=True)


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--skip-atlas',action='store_true');ap.add_argument('--random',action='store_true')
    args=ap.parse_args();exact_suite(args.skip_atlas)
    if args.random:random_diagnostic()
