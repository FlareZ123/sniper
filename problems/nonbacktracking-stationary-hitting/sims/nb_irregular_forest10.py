"""Exact weighted forest/Schur diagnostics; no stochastic assumption in the proof."""
from fractions import Fraction as F
from itertools import combinations
import math
import networkx as nx
import sympy as sp


def data(G):
    n=len(G); d=dict(G.degree()); D=min(d.values())
    W=sp.zeros(n)
    for u,v in G.edges:
        W[u,v]=W[v,u]=1/(1-sp.Rational(1,d[u])-sp.Rational(1,d[v]))
    C=[sum(W[i,j] for j in range(n)) for i in range(n)]
    L=sp.diag(*C)-W
    K=sp.zeros(n); K[1:,1:]=L[1:,1:].inv()
    r=lambda u,v: K[u,u]+K[v,v]-2*K[u,v]
    Z=L[1:,1:].det()
    return d,D,W,C,L,K,r,Z


def tau(W,S):
    S=sorted(S)
    if len(S)==1:return sp.Integer(1)
    H=W.extract(S,S); B=sp.diag(*[sum(H[i,j] for j in range(len(S))) for i in range(len(S))])-H
    return B[1:,1:].det()


def check(G):
    G=nx.convert_node_labels_to_integers(G); n=len(G)
    d,D,W,C,L,K,r,Z=data(G); sigma=sp.Rational(1,D-2); cmax=sp.Rational(D,D-2)
    A=sum(1/x for x in C); B=sum(W[u,v]/(C[u]*C[v]) for u,v in G.edges)
    assert 2*B<=A<=sp.Rational(n,D)
    X=U=E=E2=0
    for u,v in G.edges:
        c=W[u,v]; s=c/C[u]; t=c/C[v]; ell=(s+t-2*s*t)/(1-s*t); w=c*r(u,v)
        assert 0<ell<=w<=1 and ell<=s+t<=2*sigma
        X+=w*w/c; U+=s*t; E+=w-ell; E2+=ell**2
    assert U<=cmax*B and E2<=cmax*A+2*U
    if D>3:
        assert E<=2*U/(1-sigma**2)
        assert X<=cmax*A+2*U+(1+2*sigma)*2*U/(1-sigma**2)
    for u,v in combinations(range(n),2):
        assert r(u,v)>=(1-sigma)*(1/C[u]+1/C[v])
    Z2=0; schur_checks=0
    for t in range(1,n):
        for SS in combinations(range(n),t):
            S=list(SS); T=sorted(set(range(n))-set(S))
            if 0 not in S:continue # each unordered split once
            zS=tau(W,S); zT=tau(W,T); Z2+=zS*zT
    # Verify weighted rooted and mixture identities exactly.
    J0=sum(W[u,v]*((K[v,v]-K[u,v])**2+(K[u,u]-K[v,u])**2) for u,v in G.edges)
    assert 3*J0==X+2*Z2/Z
    pi=sp.Matrix([sp.Rational(d[u],sum(d.values())) for u in range(n)])
    a=K*pi; meanR=sum(pi[u]*pi[v]*r(u,v) for u in range(n) for v in range(n))
    J=sum(W[u,v]*((a[u]-a[v]+K[v,v]-K[u,v])**2+(a[v]-a[u]+K[u,u]-K[v,u])**2) for u,v in G.edges)
    assert J==J0-meanR
    # Schur complement and exact trace lower estimates for admissible small sides.
    for t in range(1,min(3,(n-1)//2)+1):
        if t*sigma>=1:continue
        lam=(1-sigma)*(1-t*sigma)
        for SS in combinations(range(n),t):
            S=list(SS); T=sorted(set(range(n))-set(S)); zS=tau(W,S); zT=tau(W,T)
            if not zS or not zT:continue
            LS=L.extract(S,S); inv=LS.inv(); Q=L.extract(T,T)-L.extract(T,S)*inv*L.extract(S,T)
            assert LS.det()*Q[1:,1:].det()==Z
            assert LS.det()>=math.prod(C[s] for s in S)*(1-(t-1)*sigma)**t
            assert all(inv[i,i]>=1/C[s] for i,s in enumerate(S)) and all(x>=0 for x in inv)
            trace=0
            for i,j in combinations(range(len(T)),2):
                b=-Q[i,j]-W[T[i],T[j]]
                assert b>=sum(W[T[i],s]*W[T[j],s]/C[s] for s in S)
                trace+=b*r(T[i],T[j])
            ms=sum(W[s,u]/C[u] for s in S for u in range(n))
            assert trace>=lam*(ms-t*(t-1)*sigma)
            schur_checks+=1
    return schur_checks


def packing(G,T,M,L):
    n=len(G); D=min(dict(G.degree()).values()); assert D>16*L
    selected=[]
    for u,v in list(T.edges):
        T.remove_edge(u,v); S=nx.node_connected_component(T,u); k=nx.cut_size(G,S)
        if k<=L*D and min(len(S),n-len(S))>M:selected.append((u,v))
        T.add_edge(u,v)
    assert len(selected)<=(1+4*L)*(F(2*n,M+1)+F(4*n,D))
    return len(selected)


if __name__=='__main__':
    count=schur=0
    for G in nx.graph_atlas_g():
        if len(G)<4 or not nx.is_connected(G) or min(dict(G.degree()).values())<3:continue
        schur+=check(G); count+=1
    print('weighted atlas:',count,'exact Schur checks:',schur,flush=True)
    # Sparse quotient chains with dense nodes; varied spanning trees and thresholds.
    import random
    random.seed(10); cases=0; maxcuts=0
    for D in (18,35,70):
        for h in (3,7):
            G=nx.disjoint_union_all([nx.complete_graph(D+1) for _ in range(h)])
            for i in range(h-1):G.add_edge(i*(D+1),(i+1)*(D+1))
            for trial in range(3):
                for u,v in G.edges:G[u][v]['random']=random.random()
                T=nx.minimum_spanning_tree(G,weight='random')
                for L in range(1,D//16+1):
                    for M in (2,5,D//2):
                        maxcuts=max(maxcuts,packing(G,T,M,L));cases+=1
    print('packing cases:',cases,'max selected:',maxcuts,'PASS',flush=True)
