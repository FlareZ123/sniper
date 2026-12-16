#!/usr/bin/env python3
"""Exact rational certificate for a 12-facet Schneider counterexample.
The data below are rational; the exact even support vector is defined by a
Banach fixed point. No optimization or external package is used in verification.
"""
from fractions import Fraction as F
from itertools import combinations
from decimal import Decimal,localcontext

M=6
ND=2000
N0=[(2000, 0, 0), (0, 2000, 0), (0, 0, 2000), (-518, -499, -1999), (324, 1901, -416), (681, 418, 1789)]
A0=[0, 0, 0, 2035, 2283, -1372]
AD=2000
S0=['1.00002075277067507317466447107', '0.998641059296705357130439539794', '1.00040743627929054615715035037', '0.999393656381729357323930450242', '0.999701992890950315876726244386', '0.99282318780521511313451941561']
R=F(3,2000); r=F(1,10**10); tmax=F(1,1000)
N=[tuple(F(z,ND) for z in v) for v in N0];N += [tuple(-z for z in v) for v in N]
a=tuple(F(z,AD) for z in A0);s0=tuple(map(F,S0));h0=s0+s0

def dot(x,y):return sum(u*v for u,v in zip(x,y))
def cross(x,y):return tuple(x[(i+1)%3]*y[(i+2)%3]-x[(i+2)%3]*y[(i+1)%3] for i in range(3))
def scale(c,x):return tuple(c*z for z in x)
def add(x,y):return tuple(u+v for u,v in zip(x,y))
def even(x):return tuple(x)+tuple(x)
def odd(x):return tuple(x)+tuple(-z for z in x)

def check_fan():
    V={};dep=exc=0;slack=exclude=None
    assert min(h0)>R
    for T in combinations(range(2*M),3):
        n=[N[i] for i in T];C=(cross(n[1],n[2]),cross(n[2],n[0]),cross(n[0],n[1]));d=dot(n[0],C[0])
        if not d:dep+=1;continue
        C=tuple(scale(1/d,c) for c in C)
        z=[]
        for i in range(2*M):
            if i in T:continue
            b=[dot(N[i],c) for c in C];u=sum(bj*h0[j] for bj,j in zip(b,T))-h0[i]
            e=R*(1+sum(map(abs,b)));z.append((u,e))
        if all(u+e<0 for u,e in z):
            V[T]=C;m=min(-u-e for u,e in z);slack=m if slack is None else min(slack,m)
        else:
            m=max(u-e for u,e in z);assert m>0,(T,m)
            exc+=1;exclude=m if exclude is None else min(exclude,m)
    assert dep+exc+len(V)==(2*M)*(2*M-1)*(2*M-2)//6
    assert len(V)==4*M-4
    assert slack>F(1,2000) and exclude>F(1,2000)
    assert (dep,len(V),exc)==(60,20,140)
    return V,dep,exc,slack,exclude

V,dep,exc,slack,exclude=check_fan()
def vertex(T,h):return tuple(sum(V[T][j][k]*h[T[j]] for j in range(3)) for k in range(3))
def cycle(i):
    ts=sorted(T for T in V if i in T)
    assert len(ts)>=3
    adj={T:{U for U in ts if U!=T and len(set(T)&set(U))==2} for T in ts}
    assert all(len(x)==2 for x in adj.values())
    seq=[ts[0]];prev=None
    while True:
        z=min(adj[seq[-1]]-{prev})
        if z==seq[0]:break
        assert z not in seq
        prev=seq[-1];seq.append(z)
    assert set(seq)==set(ts)
    q=sum(dot(N[i],cross(vertex(T,h0),vertex(U,h0))) for T,U in zip(seq,seq[1:]+seq[:1]))
    assert q
    return seq if q>0 else list(reversed(seq))
cycles=[cycle(i) for i in range(2*M)]
assert all(len(c)==5 for c in cycles)

def area_vector(h):
    x={T:vertex(T,h) for T in V}
    return tuple(sum(dot(N[i],cross(x[T],x[U])) for T,U in zip(c,c[1:]+c[:1]))/2 for i,c in enumerate(cycles))
E=[tuple(F(i==j) for j in range(M)) for i in range(M)]
B=[area_vector(even(e))[:M] for e in E]
Qe=[[[F(0) for _ in range(M)] for _ in range(M)] for _ in range(M)]
for j in range(M):
    for i in range(M):Qe[i][j][j]=B[j][i]
for j,k in combinations(range(M),2):
    z=area_vector(even(add(E[j],E[k])))[:M]
    for i in range(M):Qe[i][j][k]=Qe[i][k][j]=(z[i]-B[j][i]-B[k][i])/2
qodd=area_vector(odd(a))[:M]
assert all(z<0 for z in qodd)

def certify():
    qe=area_vector(even(s0))[:M];res=add(qe,qodd)
    J=[[2*dot(row,s0) for row in q] for q in Qe]
    A=[row[:]+list(E[i]) for i,row in enumerate(J)]
    for k in range(M):
        p=max(range(k,M),key=lambda i:abs(A[i][k]));assert A[p][k]
        A[k],A[p]=A[p],A[k]; v=A[k][k]; A[k]=[z/v for z in A[k]]
        for i in range(M):
            if i!=k:
                v=A[i][k];A[i]=[x-v*y for x,y in zip(A[i],A[k])]
    assert [tuple(row[:M]) for row in A]==E
    L=[row[M:] for row in A]
    eta=max(abs(dot(row,res)) for row in L)
    C=max(sum(abs(sum(L[i][l]*Qe[l][j][k] for l in range(M))) for j in range(M) for k in range(M)) for i in range(M))
    assert eta<F(1,10**20) and C<100
    assert eta+C*r*r<r and 2*C*r<1
    assert r+tmax*max(map(abs,a))<R
    assert min(s0)>r
    print('PASS: M=',M,'facets=',2*M,'vertices=',len(V),'dependent=',dep,'excluded=',exc)
    print('facet degrees:',[len(c) for c in cycles[:M]])
    with localcontext() as ctx:
        ctx.prec=14
        def dec(q):return Decimal(q.numerator)/Decimal(q.denominator)
        print('slack=',dec(slack),'exclusion=',dec(exclude),'eta=',dec(eta),'C=',dec(C))
    print('r=',r,'tmax=',tmax,'brightness ratio=',1-tmax*tmax,'asymmetry ratio=',1/(1-tmax*tmax))
    return L,eta,C
if __name__=='__main__':certify()
