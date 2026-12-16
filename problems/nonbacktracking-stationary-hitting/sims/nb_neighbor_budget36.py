#!/usr/bin/env python3
"""Exact rational checks for first-neighbor absorption and leverage-excess budget.

Requires networkx and sympy. These finite checks are not a premise of the
analytic theorem. Tested with networkx 3.6.1 and sympy 1.14.0.
"""
from fractions import Fraction
from itertools import combinations
import networkx as nx
import sympy as sp

Q = sp.Rational


def sq(x):
    return sum(t*t for t in x)


def check(G):
    G = nx.convert_node_labels_to_integers(G)
    n = len(G)
    d = dict(G.degree())
    D = min(d.values())
    assert D >= 3 and nx.is_connected(G)
    N = sum(d.values())
    pi = sp.Matrix([Q(d[v], N) for v in range(n)])
    E = [(min(u,v), max(u,v)) for u,v in G.edges()]
    c = {e: 1/(1-Q(1,d[e[0]])-Q(1,d[e[1]])) for e in E}
    def ce(u,v):
        return c[tuple(sorted((u,v)))]
    C = {v: sum(ce(v,u) for u in G[v]) for v in G}
    A = sp.zeros(n)
    for (u,v), cv in c.items():
        A[u,u] += cv; A[v,v] += cv
        A[u,v] -= cv; A[v,u] -= cv
    J = sp.ones(n)/n
    H = (A+J).inv()-J
    assert A*H == sp.eye(n)-J
    Hp = H*pi
    w = {(u,v):ce(u,v)*(H[u,u]+H[v,v]-2*H[u,v]) for u,v in E}
    a = Q(1,D-1)
    kappa = Q(D-1,D-2)
    shares = {(v,u):ce(v,u)/C[v] for v in G for u in G[v]}
    assert max(shares.values()) <= a
    assert all(max(ce(v,u) for u in G[v]) <= kappa*min(ce(v,u) for u in G[v]) for v in G)
    delta = {}
    F = Q(0)
    for u,v in E:
        s,t = shares[v,u],shares[u,v]
        l = (s+t-2*s*t)/(1-s*t)
        delta[u,v] = w[u,v]-l
        assert delta[u,v] >= 0
        F += delta[u,v]
        assert s+t-l == s*t*(2-s-t)/(1-s*t)
        assert s+t-l <= 2*s*t <= a*(s+t)
    assert sum(w.values()) == n-1
    assert F <= a*n-1
    p = {}; q = {}
    variance = Q(0); variance_share = Q(0); share_mismatch = Q(0)
    gamma_sum = Q(0)
    nlocal = 0
    for v in G:
        adj = list(G[v]); dv=d[v]; B=1-pi[v]
        svec = sp.Matrix([shares[v,f] for f in adj])
        pv = sp.Matrix([ce(v,f)*(Hp[f]-Hp[v]-H[f,v]+H[v,v]) for f in adj])
        assert all(z>=0 for z in pv) and sum(pv)==B
        # First-hit distribution on N(v), excluding initial target v.
        S = [x for x in G if x!=v and x not in adj]
        potential = A.extract(S,S).inv()*pi.extract(S,[0]) if S else sp.zeros(0,1)
        qv = sp.Matrix([pi[f]+sum(ce(x,f)*potential[i] for i,x in enumerate(S) if G.has_edge(x,f)) for f in adj])
        assert sum(qv)==B and all(z>=0 for z in qv)
        for i,u in enumerate(adj):
            p[v,u]=pv[i];q[v,u]=qv[i]
        # Unit source at u, target v. Column of the star transfer matrix.
        T = sp.zeros(dv)
        local_rhs = Q(0)
        for i,u in enumerate(adj):
            e=tuple(sorted((v,u))); s,t=shares[v,u],shares[u,v]
            de=delta[e]; b=t*(1-s)/(1-s*t)
            assert 0<=b<=t
            port = sp.Matrix([ce(v,f)*(H[f,u]-H[v,u]-H[f,v]+H[v,v]) for f in adj])
            assert sum(port)==1 and all(z>=0 for z in port)
            T[:,i]=port
            ei=sp.zeros(dv,1);ei[i]=1
            base=(1-b)*svec+b*ei
            resid=port-base
            assert sum(resid)==0 and resid[i]==de
            # Entire projected edge-column residual (weighted version,
            # so no irrational square roots enter exact computation).
            alpha=(C[u]-ce(u,v))/(C[u]*C[v]-ce(u,v)**2)
            beta=-(C[v]-ce(u,v))/(C[u]*C[v]-ce(u,v)**2)
            whole=Q(0)
            for x,y in E:
                cxy=ce(x,y)
                j=cxy*(H[y,v]-H[x,v]-H[y,u]+H[x,u])
                j0=cxy*(alpha*(int(y==v)-int(x==v))+beta*(int(y==u)-int(x==u)))
                whole+=ce(u,v)*(j-j0)**2/cxy
            assert whole==de
            normres=ce(v,u)*sum(resid[k]**2/ce(v,f) for k,f in enumerate(adj))
            assert normres<=de
            centered=port-svec
            lhs=ce(v,u)*sum(centered[k]**2/ce(v,f) for k,f in enumerate(adj))
            assert lhs==normres+2*b*de+b*b*(1-s)
            assert lhs <= (1+2*b)*de+b*b*(1-s)
            # Euclidean bound after conductance comparison.
            assert sq(centered) <= kappa*((1+2*a)*de+a*a)
            local_rhs += qv[i]*((1+2*a)*de+a*a)
            nlocal += 1
        assert T*qv==pv
        pshare=sq(pv-B*svec)
        assert pshare<=kappa*B*local_rhs
        variance_share += pshare
        unif=sp.ones(dv,1)*(B/dv)
        variance += sq(pv-unif)
        mismatch=sq(B*svec-unif)
        assert mismatch<=B*B*(kappa-1)**2/dv
        share_mismatch += mismatch
        # Actual target perturbation, solved independently.
        P=A.copy()
        for u in adj:
            r=1/ce(u,v)
            cp=1/(r+Q(1,dv)); change=cp-ce(u,v)
            P[u,u]+=change;P[v,v]+=change
            P[u,v]-=change;P[v,u]-=change
        hplus=(P+J).inv()*(pi-sp.eye(n)[:,v])
        pplus=sp.Matrix([1/(1/ce(v,u)+Q(1,dv))*(hplus[u]-hplus[v]) for u in adj])
        gamma=(pv-unif).dot(pplus-unif)
        assert 0<=gamma<=sq(pv-unif)
        gamma_sum+=gamma
    for u,v in E:
        assert q[v,u]+q[u,v]<=1
        assert p[v,u]+p[u,v]==w[u,v]
    X=kappa*((1+2*a)*F+a*a*sum((1-pi[v])**2 for v in G))
    Y=share_mismatch
    assert variance_share<=X
    assert gamma_sum<=variance
    def sqrt_bound(z,x,y):
        return z<=x+y or (z-x-y)**2<=4*x*y
    assert sqrt_bound(variance,X,Y)
    X2=kappa*((1+2*a)*(a*n-1)+a*a*n)
    Y2=(kappa-1)**2*n/D
    assert X<=X2 and Y<=Y2
    assert sqrt_bound(gamma_sum,X2,Y2)
    if len(set(d.values()))==1:
        B=1-Q(1,n); dd=D
        reg=B*(1+Q(2,dd+1))*(Q(n,dd+1)-1)+n*B*B*(1-Q(1,dd))/((dd+1)**2)
        assert gamma_sum<=reg
    return nlocal, gamma_sum>0


def main():
    atlas=[G for G in nx.graph_atlas_g() if len(G)>0 and nx.is_connected(G) and min(dict(G.degree()).values())>=3]
    examples=[nx.complete_graph(9),nx.complete_bipartite_graph(4,7),nx.petersen_graph(),nx.cubical_graph(),nx.circular_ladder_graph(6),nx.random_regular_graph(4,12,seed=36)]
    # Two high-degree cliques connected by one bridge, with irregular endpoints.
    G=nx.disjoint_union(nx.complete_graph(7),nx.complete_graph(7));G.add_edge(0,7);examples.append(G)
    # Two-port cuts, a very non-uniform degree distribution, and regular blocks.
    G=nx.disjoint_union(nx.complete_graph(5),nx.complete_graph(8));G.add_edges_from([(0,5),(1,6)]);examples.append(G)
    G=nx.complete_bipartite_graph(3,10);G.add_edges_from([(3,4),(5,6),(7,8)]);examples.append(G)
    checks=pos=0
    for G in atlas+examples:
        k,b=check(G);checks+=k;pos+=int(bool(b))
    print(f'PASS {len(atlas)} atlas graphs + {len(examples)} extra graphs; {checks} exact oriented local columns; {pos} positive actual gaps')
    print('networkx',nx.__version__,'sympy',sp.__version__)

if __name__=='__main__':
    main()
