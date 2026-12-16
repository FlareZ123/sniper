#!/usr/bin/env python3
"""Exact rational diagnostics for the dense graphon resolvent theorem.
Requires sympy and networkx; no floating point or random simulation.
The continuum limit and norm estimates are analytic, not exhaustively checked.
"""
import itertools
import networkx as nx
import sympy as s
R=s.Rational

def resolvent(W, mu):
    n=W.rows; one=s.ones(n,1)
    d=W*mu; mass=(mu.T*d)[0]
    pi=s.diag(*mu)*d/mass
    P=s.diag(*(1/z for z in d))*W*s.diag(*mu)
    J=one*pi.T; T=P-J; I=s.eye(n)
    G=(I-T).inv()-J
    K=T*T*(I-T).inv()
    assert G==I+P-2*J+K
    assert K*one==s.zeros(n,1)
    F=K*s.diag(*(1/(mu[i]*d[i]) for i in range(n)))
    assert F==F.T
    assert F*s.diag(*mu)*d==s.zeros(n,1)
    return d,mass,pi,P,K,F

def energy(W, mu):
    d,mass,pi,P,K,F=resolvent(W,mu)
    E=0
    for i in range(W.rows):
        mean=sum(mu[j]*W[i,j]*F[i,j] for j in range(W.rows))/d[i]
        E+=sum(mu[i]*mu[j]*W[i,j]*(F[i,j]-mean)**2 for j in range(W.rows))
    return E

def block_checks():
    cases=0
    for a,b in itertools.product([R(1,5),R(1,2),R(3,4),R(1)],repeat=2):
        d=(a+b)/2;t=(a-b)/(a+b)
        W=s.Matrix([[a,b],[b,a]])
        assert energy(W,s.Matrix([R(1,2)]*2))==t**4*(1+t)/(d*(1-t))
        cases+=1
    for a in [[R(1,2),R(2,3)],[R(1,5),R(4,5),R(1)]]:
        mu=s.ones(len(a),1)/len(a);v=s.Matrix(a)
        assert energy(v*v.T,mu)==0;cases+=1
    for a,b in itertools.product([R(1,3),R(2,3),R(1)],[R(1,4),R(1,2),R(3,4)]):
        v=s.Matrix([a,b]);w=s.Matrix([R(1,2),R(3,4),R(1)])
        B=v*w.T;W=s.zeros(5);W[:2,2:]=B;W[2:,:2]=B.T
        assert energy(W,s.Matrix([R(1,10),R(2,10),R(1,10),R(2,10),R(4,10)]))==0
        cases+=1
    for p,t in itertools.product([R(1,4),R(1,2)],[R(-3,4),R(-1,4),R(0),R(1,3),R(2,3)]):
        B=s.Matrix([[p*(1+t),p*(1-t)],[p*(1-t),p*(1+t)]])
        W=s.zeros(4);W[:2,2:]=B;W[2:,:2]=B.T; d=p/2
        assert energy(W,s.ones(4,1)/4)==4*t**6/(d*(1-t*t))
        cases+=1
    W=s.zeros(5)
    for i in range(5):W[i,(i+1)%5]=W[(i+1)%5,i]=1
    assert energy(W,s.ones(5,1)/5)==0;cases+=1
    return cases

def finite_checks():
    graphs=ports=0
    for g in nx.graph_atlas_g():
        n=len(g)
        if n<4 or not nx.is_connected(g) or min(dict(g.degree()).values())<3:continue
        A=s.Matrix(nx.to_numpy_array(g,dtype=int).tolist()); one=s.ones(n,1)
        d=A*one; pi=d/sum(d)
        C=s.zeros(n)
        for u,v in g.edges(): C[u,v]=C[v,u]=1/(1-1/d[u]-1/d[v])
        h=C*one; rho=h/sum(h); L=s.diag(*h)-C; J=one*one.T/n
        V=(L+J).inv()*(s.eye(n)-pi*one.T)
        z=(L+J).inv()*(rho-pi)
        # Resolvent takes degrees scaled by the equal atom mass 1/n.
        _,_,_,_,Kc,Fc=resolvent(C,one/n)
        _,_,_,_,K,F=resolvent(A,one/n)
        X=s.zeros(n);Y=s.zeros(n)
        for v in range(n):
            nbr=list(g.neighbors(v))
            for u in nbr:
                c=C[v,u]
                exact=c*(V[v,v]-V[u,v])
                alt=c/h[v]-c*c/(h[v]*h[u])+c*(Kc[v,v]/h[v]-Kc[v,u]/h[u])+c*(z[v]-z[u])
                assert exact==alt
                X[v,u]=exact
                Y[v,u]=-K[v,u]/d[u]
                ports+=1
            for Q in (X,Y):
                mean=sum(Q[v,u] for u in nbr)/d[v]
                for u in nbr:Q[v,u]-=mean
        assert energy(A,one/n)==n*n*sum(q*q for q in Y)
        # The cancellation and current normalization, including exact flux.
        for v in range(n):
            assert sum(C[v,u]*(V[v,v]-V[u,v]) for u in g.neighbors(v))==1-pi[v]
        graphs+=1
    return graphs,ports

if __name__=='__main__':
    print('Exact graphon block families:',block_checks())
    g,p=finite_checks();print('Exact finite electrical resolvent cases:',g,'graphs,',p,'ordered ports; PASS')
