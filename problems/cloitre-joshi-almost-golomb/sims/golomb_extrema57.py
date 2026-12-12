#!/usr/bin/env python3
"""Exact rational Lmax by finite-state discounted Bellman certificates.
Requires golomb_automata57.py, networkx, and sympy.
"""
from golomb_automata57 import machine,minimize
from fractions import Fraction as Q
from collections import Counter
from itertools import accumulate
from math import lcm
from time import monotonic
import networkx as nx
from sympy.polys.matrices import DomainMatrix
from sympy import ZZ


def solve_int(A,B):
    n=len(B)
    if n==1:return [B[0]/A[0][0]]
    den=lcm(*(b.denominator for b in B))
    M=DomainMatrix.from_list(A,ZZ).to_sparse()
    v=DomainMatrix.from_list([[int(b*den)] for b in B],ZZ).to_sparse()
    X,d=M.solve_den(v)
    return [Q(int(x[0]),int(d)*den) for x in X.to_list()]


def densities(T,d):
    n=len(T);r=len(T[0]);rho=[None]*n
    G=nx.DiGraph();G.add_nodes_from(range(n));G.add_edges_from((s,t) for s,row in enumerate(T) for t in row)
    comps=list(nx.strongly_connected_components(G));D=nx.condensation(G,comps)
    for k in reversed(list(nx.topological_sort(D))):
        S=sorted(comps[k]);ids={s:i for i,s in enumerate(S)};m=len(S)
        if D.out_degree(k)==0:
            # Stationary distribution via exact weighted indegrees, or general rational solve.
            indeg=Counter(j for s in S for j in T[s])
            if all(indeg[s]==r for s in S):val=Q(sum(d[s] for s in S),m)
            else:
                A=[[r*int(i==j) for j in range(m)] for i in range(m)]
                for j,s in enumerate(S):
                    for t in T[s]:A[ids[t]][j]-=1
                A[-1]=[1]*m;pi=solve_int(A,[Q(0)]*(m-1)+[Q(1)])
                assert sum(pi)==1 and min(pi)>0
                val=sum(pi[i]*d[s] for i,s in enumerate(S))
            for s in S:rho[s]=val
        else:
            A=[[r*int(i==j) for j in range(m)] for i in range(m)];B=[Q(0)]*m
            for i,s in enumerate(S):
                for t in T[s]:
                    if t in ids:A[i][ids[t]]-=1
                    else:
                        assert rho[t] is not None
                        B[i]+=rho[t]
            for s,x in zip(S,solve_int(A,B)):rho[s]=x
    assert all(0<=rho[s]<=1 and r*rho[s]==sum(rho[t] for t in T[s]) for s in range(n))
    return rho


def policy_value(T,policy,rewards):
    """Solve v_s=(reward_s+v_next)/r exactly via functional graph."""
    r=len(T[0]);n=len(T);v=[None]*n
    for s in range(n):
        if v[s] is not None:continue
        path=[];loc={};t=s
        while v[t] is None and t not in loc:
            loc[t]=len(path);path.append(t);t=T[t][policy[t]]
        if v[t] is None:
            k=loc[t];cyc=path[k:];num=sum(rewards[u]*r**(len(cyc)-1-i) for i,u in enumerate(cyc));v[t]=num/(r**len(cyc)-1)
        for u in reversed(path):
            if v[u] is None:v[u]=(rewards[u]+v[T[u][policy[u]]])/r
    assert all(r*v[s]==rewards[s]+v[T[s][policy[s]]] for s in range(n))
    return v


def bellman(T,A,lam,policy=None):
    r=len(T[0]);n=len(T)
    R=[[A[s][i]-lam*i for i in range(r)] for s in range(n)]
    if policy is None:policy=[0]*n
    steps=0
    while True:
        steps+=1
        v=policy_value(T,policy,[R[s][i] for s,i in enumerate(policy)])
        new=policy[:];change=False
        for s,row in enumerate(T):
            best=max(range(r),key=lambda i:R[s][i]+v[row[i]])
            if R[s][best]+v[row[best]]>r*v[s]:new[s]=best;change=True
        if not change:
            assert all(max(R[s][i]+v[t] for i,t in enumerate(row))==r*v[s] for s,row in enumerate(T))
            return v,policy,steps
        policy=new


def extrema(T,d):
    rho=densities(T,d);r=len(T[0]);n=len(T)
    A=[list(accumulate((rho[t] for t in row),initial=Q(0)))[:-1] for row in T]
    lam=rho[0];policy=None;trace=[]
    while True:
        v,policy,steps=bellman(T,A,lam,policy)
        i=max(range(1,r),key=lambda i:A[0][i]-lam*i+v[T[0][i]])
        gap=A[0][i]-lam*i+v[T[0][i]]
        assert gap>=0
        trace.append((lam,steps,gap))
        if gap==0:
            X=policy_value(T,policy,[Q(i) for i in policy]);Y=policy_value(T,policy,[A[s][i] for s,i in enumerate(policy)])
            x=(i+X[T[0][i]])/r;y=(A[0][i]+Y[T[0][i]])/r
            assert y/x==lam and Q(1,r)<=x<=1
            return lam,x,rho,trace,policy,v
        X=policy_value(T,policy,[Q(i) for i in policy]);Y=policy_value(T,policy,[A[s][i] for s,i in enumerate(policy)])
        new=(A[0][i]+Y[T[0][i]])/(i+X[T[0][i]])
        assert new>lam
        lam=new

if __name__=='__main__':
    import sys
    for r in map(int,sys.argv[1:] or range(3,13)):
        st=monotonic();c,t,d,e=machine(r,verify=2000);T,D=minimize(t,d);val,x,rho,trace,p,v=extrema(T,D)
        print(r,'d-min',len(T),'Lmax',val,float(val),'arg',x,'iterations',len(trace),'bellman',sum(x[1] for x in trace),'sec',round(monotonic()-st,3),flush=True)
