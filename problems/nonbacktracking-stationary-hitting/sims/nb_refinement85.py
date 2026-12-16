"""Independent exact-rational checks of the A85 two-star refinement.
Run: python nb_refinement85.py (networkx, sympy).
The analytic proof does not depend on these finite tests.
"""
from collections import Counter
import random
import networkx as nx
import sympy as S
R=S.Rational

def le_sqrt_bound(delta,X,Y):
    assert X>=0 and Y>=0
    return delta<=X+Y or (delta-X-Y)**2<=4*X*Y

def check(G):
    G=nx.convert_node_labels_to_integers(G)
    n=len(G); d=dict(G.degree()); D=min(d.values()); assert D>=3
    N={v:list(G[v]) for v in G}; E=list(G.edges()); m=len(E)
    x={v:R(1,d[v]) for v in G}; pi={v:R(d[v],2*m) for v in G}
    B={v:1-pi[v] for v in G}
    c={(v,u):1/(1-x[v]-x[u]) for v in G for u in G[v]}
    C={v:sum(c[v,u] for u in G[v]) for v in G}
    s={(v,u):c[v,u]/C[v] for v in G for u in G[v]}
    L=S.zeros(n)
    for v,u in E:
        a=c[v,u]; L[v,v]+=a;L[u,u]+=a;L[v,u]-=a;L[u,v]-=a
    # Ground one fixed vertex; potential differences are gauge invariant.
    Li=L[:n-1,:n-1].inv(); A=S.zeros(n); A[:n-1,:n-1]=Li
    w={(v,u):c[v,u]*(A[v,v]+A[u,u]-2*A[v,u]) for v,u in E}
    w.update({(u,v):a for (v,u),a in list(w.items())})
    eta={(v,u):w[v,u]-(s[v,u]+s[u,v]-2*s[v,u]*s[u,v])/(1-s[v,u]*s[u,v]) for v,u in w}
    assert sum(w[v,u] for v,u in E)==n-1 and min(eta.values())>=0
    F=sum(eta[v,u] for v,u in E)
    V=sum((s[v,u]-x[v])**2 for v,u in s)
    Z=sum((s[v,u]-s[u,v])**2 for v,u in E)
    F0=sum(R(1,d[v]+1) for v in G)-1
    T=sum((s[v,u]-x[v])**2/((1+s[v,u])*(1+x[v])**2) for v,u in s)
    P=sum((s[v,u]-s[u,v])**2/((1+s[v,u])*(1+s[u,v])*(1-s[v,u]*s[u,v])) for v,u in E)
    z=R(1,D); beta=z*(1-z)/(1-z-z*z); beta0=beta/z
    kappa=(D-1)*R(1,D-2); Vcap=n*z*(kappa-1)**2/(4*kappa)
    assert F==F0+T-P and 0<=T<=V<=Vcap
    assert F<=min(n*z-1,F0+Vcap)
    assert P>=(1-z)**2*Z
    Ed=sum((x[v]-x[u])**2 for v,u in E)
    assert V<=2*Ed/(D-2)**2
    if D>=5: assert V<=2*Z/(D-4)**2
    lam=(1-z)**2*(D-4)**2/2-1
    if D>=6: assert F<=F0-lam*V
    # A36 first-neighbor charging, reproduced via independent Dirichlet solve.
    q={}; U=0; Delta=0; Y=0; X=0
    for v in G:
        O=[u for u in G if u!=v and u not in G[v]]
        H=L.extract(O,O).inv()*S.Matrix([pi[u] for u in O]) if O else []
        for u in N[v]: q[v,u]=pi[u]+sum(c[u,j]*H[k] for k,j in enumerate(O) if j in G[u])
        assert sum(q[v,u] for u in N[v])==B[v] and min(q[v,u] for u in N[v])>=0
        p={u:0 for u in N[v]}
        for u in N[v]:
            b=s[u,v]*(1-s[v,u])/(1-s[v,u]*s[u,v])
            assert b<=beta0*x[u]
            K={j:c[v,j]*(A[j,u]-A[j,v]-A[v,u]+A[v,v]) for j in N[v]}
            assert min(K.values())>=0 and sum(K.values())==1
            r={j:K[j]-(1-b)*s[v,j]-b*int(j==u) for j in N[v]}
            assert sum(r.values())==0 and r[u]==eta[v,u]
            local=sum(rj*rj/c[v,j] for j,rj in r.items())*c[v,u]
            assert local<=eta[v,u]-s[u,v]/(1-s[u,v])*eta[v,u]**2
            k=max(c[v,j] for j in N[v])/c[v,u]
            assert k*b*b<=beta*beta
            theta=(1+2*beta) if D>=6 else (1+2*beta0*(1-z))**2/(8*beta0*(1-2*z))
            assert k*(1+2*b)<=theta
            vnorm=sum((K[j]-s[v,j])**2 for j in N[v])
            assert vnorm<=theta*eta[v,u]+beta*beta
            U+=B[v]*q[v,u]*vnorm
            for j in N[v]: p[j]+=q[v,u]*K[j]
        # Direct base and modified grounded solves for actual discrepancy.
        Q=[j for j in G if j!=v]; inv=L.extract(Q,Q).inv()
        pv=inv*S.Matrix([pi[j] for j in Q]); J=dict(zip(Q,pv))
        assert all(p[j]==c[v,j]*J[j] for j in N[v])
        Lp=L.copy()
        cp={}
        for j in N[v]:
            cp[j]=1/(1/c[v,j]+x[v]); a=cp[j]-c[v,j]
            Lp[j,j]+=a; Lp[v,v]+=a; Lp[j,v]-=a; Lp[v,j]-=a
        pp=dict(zip(Q,Lp.extract(Q,Q).inv()*S.Matrix([pi[j] for j in Q])))
        gamma=sum(p[j]*cp[j]*pp[j] for j in N[v])-B[v]**2/d[v]
        assert 0<=gamma<=sum((p[j]-B[v]/d[v])**2 for j in N[v])
        Delta+=gamma
        X+=sum((p[j]-B[v]*s[v,j])**2 for j in N[v])
        Y+=B[v]**2*sum((s[v,j]-x[v])**2 for j in N[v])
    assert all(q[v,u]+q[u,v]<=1 for v,u in E)
    B2=sum(t*t for t in B.values())
    X0=theta*F+beta**2*B2
    assert X<=U<=X0 and Y<=V and le_sqrt_bound(Delta,X0,Y)
    if D>=6:
        c0=theta*lam; X00=theta*F0+beta**2*B2
        assert c0>0 and X<=X00-c0*V and Delta<=(1+1/c0)*X00
    if len(set(d.values()))==1:
        b=R(1,D+1); B0=1-R(1,n)
        regular=B0*(1+2*b)*F-F**2/(n*(D-1))+n*B0**2*b*b*(1-R(1,D))
        assert Delta<=regular
    return D,F-F0,2*m

def cases():
    for G in nx.graph_atlas_g():
        if G and nx.is_connected(G) and min(dict(G.degree()).values())>=3:
            yield 'atlas',G
    # D=3,4 degree split, equal weighted degrees: degree-sum cap fails.
    G=nx.disjoint_union(nx.cycle_graph(4),nx.complete_graph(4));G.add_edges_from((i,i+4) for i in range(4))
    yield 'negative-control',G
    # Regular, almost regular, highly irregular, and bridge-port examples.
    for D in (3,4,5,6,7,8,10,12):
        yield 'complete',nx.complete_graph(D+1)
        G=nx.complete_graph(D+2);G.remove_edge(0,1);yield 'almost',G
        G=nx.disjoint_union(nx.complete_graph(D+1),nx.complete_graph(D+1));G.add_edge(0,D+1);yield 'bridge',G
        yield 'bipartite',nx.complete_bipartite_graph(D,D+3)
    for seed in range(10):
        rng=random.Random(seed)
        G=nx.random_regular_graph(6,14,seed=seed)
        missing=list(nx.non_edges(G));rng.shuffle(missing);G.add_edges_from(missing[:2+seed])
        if nx.is_connected(G): yield 'random',G

if __name__=='__main__':
    counts=Counter();deg=Counter();oriented=0
    for tag,G in cases():
        D,diff,arcs=check(G);counts[tag]+=1;deg[D]+=1;oriented+=arcs
        if tag=='negative-control':
            assert diff>0
            print('D=3 negative control F-F0 =',diff,flush=True)
    print('PASS:',dict(counts),'; degree distribution:',dict(sorted(deg.items())), '; oriented columns:',oriented,flush=True)
