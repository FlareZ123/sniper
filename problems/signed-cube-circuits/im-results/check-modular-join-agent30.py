#!/usr/bin/env python3
"""Exact rational construction and modular rank check for the modular-join theorem."""
from fractions import Fraction as Q
from itertools import combinations, product
from random import Random


def put(v,i,j,x):
    if i>j:i,j,x=j,i,-x
    if x:v[i,j]=x
    else:v.pop((i,j),None)


def get(v,i,j):
    if i==j:return Q(0)
    return v.get((i,j),Q(0)) if i<j else -v.get((j,i),Q(0))


def total(w,C):return sum(w[i] for i in C)

def div(v,w,i,V):return sum(w[j]*get(v,i,j) for j in V)


def local(C,a,kind,w,alpha):
    """One-survivor local normalized cochain, with a port for cliques."""
    L=total(w,C)/w[a];q={i:Q(1) if i!=a else 1-L for i in C};v={}
    if len(C)==1:return v
    if kind=='path':
        assert C[0]==a
        for k in range(1,len(C)):
            # Descendant flux toward the root.
            put(v,C[k],C[k-1],total(w,C[k:])/(w[C[k]]*w[C[k-1]]))
        return v
    W=total(w,C);N=[i for i in C if i!=a]
    if len(C)==2:put(v,N[0],a,(q[N[0]]-q[a])/W);return v
    p=len(N)//2;A=N[:p];B=N[p:2*p];y={}
    for i,x in enumerate(A):
        for h,z in enumerate(B):
            if i+h>=p-1:put(y,x,z,Q(1))
    D={i:div(y,w,i,C) for i in C}
    s=max(A,key=lambda i:(q[i]-q[a])/D[i]);t=(W*alpha+q[s]-q[a])/D[s]
    for i,j in combinations(C,2):put(v,i,j,(q[i]-q[j])/W+t*(get(y,i,j)-(D[i]-D[j])/W))
    assert get(v,a,s)==alpha
    assert len(v)==len(C)*(len(C)-1)//2
    return v


def make_edges(C,kind):
    return set(combinations(C,2)) if kind=='clique' else set(zip(C,C[1:]))


def construct(P,b,A,B,I,w):
    # P and each B_h consist of (sorted vertex list, representative, kind).
    # A holds k-1 independent source groups. I is optional independent isolate group.
    L=lambda C,a:total(w,C)/w[a]
    P=sorted(P,key=lambda x:L(*x[:2]));C0,a0,_=P[0];L0=L(C0,a0)
    B=[sorted(G,key=lambda x:L(*x[:2])) for G in B]
    B.sort(key=lambda G:(-L(*G[0][:2]),all(len(C)==1 for C,_,_ in G)))
    if len(P)>1:assert all(len(C)==1 for C,_,_ in B[-1])
    A=[[a0]]+A;k=len(A);assert len(B)==k
    LB=[L(*G[0][:2]) for G in B];UB=[sum(total(w,C) for C,_,_ in G) for G in B]
    lam=L0*LB[-1]/UB[-1];y={};F=set();R=[]
    for G in B:
        R.append([i for C,_,_ in G for i in C])
        for C,a,kind in G:F.update(make_edges(C,kind))
    R=A[1:]+R+([I] if I else [])
    Pverts=[i for C,_,_ in P for i in C];Rverts=[i for G in R for i in G]
    for C,a,kind in P:F.update(make_edges(C,kind))
    for X,Y in combinations(R,2):F.update(tuple(sorted(e)) for e in product(X,Y))
    F.update(tuple(sorted(e)) for e in product(Pverts+[b],Rverts))
    for i,S in enumerate(A):
        for h,G in enumerate(B):
            if i+h>=k-1:
                for x in S:
                    for C,a,kind in G:put(y,x,a,lam*L(C,a)/LB[h])
    extra=Q(0)
    for j,(C,a,kind) in enumerate(P):
        alpha=lam if j==0 else L(C,a)/UB[-1]
        if j:
            for T,t,_ in B[-1]:put(y,a,t,alpha)
            extra+=w[a]*alpha
        y.update(local(C,a,kind,w,alpha))
    for h,G in enumerate(B):
        mass=sum(total(w,S) for i,S in enumerate(A) if i+h>=k-1)
        D=-lam*mass/LB[h]-(extra if h==k-1 else 0)
        for C,a,kind in G:
            alpha=-lam*L(C,a)/LB[h]/D
            for (i,j),z in local(C,a,kind,w,alpha).items():put(y,i,j,D*z)
    V=Pverts+Rverts;D={i:div(y,w,i,V) for i in V};W=total(w,V+[b])
    assert all(D[i]==1 for i in Pverts)
    assert all(len({D[i] for i in G})==1 for G in R)
    assert len({D[G[0]] for G in R}|{Q(1)})==len(R)+1
    v={}
    for i,j in combinations(V,2):put(v,i,j,W/w[b]*(get(y,i,j)-(D[i]-D[j])/W))
    for i in Rverts:put(v,i,b,(1-D[i])/w[b])
    assert set(v)==F,(set(v)-F,F-set(v))
    assert all(div(v,w,i,V+[b])==1 for i in V)
    assert div(v,w,b,V+[b])<0
    return V+[b],F,v


def verify_rank(V,F,v,w,b):
    # Rows are all actual vanishing singleton and triangle equations; their
    # homogeneous parts must have full rank in edge variables (empty fixed).
    p=1000003;idx={e:k for k,e in enumerate(sorted(F))};basis={}
    def add(terms):
        row={}
        for i,j,c in terms:
            if i>j:i,j,c=j,i,-c
            if (i,j) not in idx:continue
            q=idx[i,j];c=Q(c);z=c.numerator*pow(c.denominator,-1,p)%p
            row[q]=(row.get(q,0)+z)%p
            if not row[q]:row.pop(q)
        while row:
            k=min(row);a=row[k]
            if k not in basis:
                inv=pow(a,-1,p);basis[k]={j:z*inv%p for j,z in row.items()};return
            for j,z in basis[k].items():
                x=(row.get(j,0)-a*z)%p
                if x:row[j]=x
                else:row.pop(j,None)
    for i in V:
        if i!=b:add((i,j,w[j]) for j in V if i!=j)
    for i,j,k in combinations(V,3):
        if get(v,i,j)+get(v,j,k)+get(v,k,i)==0:add([(i,j,1),(j,k,1),(k,i,1)])
        if len(basis)==len(F):break
    assert len(basis)==len(F),(len(basis),len(F))


def main():
    rng=Random(301204);count=0
    for case in range(180):
        nextid=0
        def vertices(n):
            nonlocal nextid
            C=list(range(nextid,nextid+n));nextid+=n;return C
        def component(n=None):
            n=rng.randrange(1,5) if n is None else n;C=vertices(n)
            return C,C[0],'path' if n>=4 and rng.randrange(2) else 'clique'
        multiple=case%3!=0
        P=[component() for _ in range(rng.randrange(1,4) if multiple else 1)]
        b=vertices(1)[0];k=rng.randrange(1,4);A=[vertices(rng.randrange(1,4)) for _ in range(k-1)];B=[]
        for h in range(k):
            if (multiple and h==k-1) or rng.randrange(3)==0:B.append([component(1) for _ in range(rng.randrange(1,4))])
            else:B.append([component() for _ in range(rng.randrange(2,4))])
        I=vertices(rng.randrange(1,4)) if rng.randrange(2) else []
        w={i:Q(rng.randrange(1,20)) for i in range(nextid)}
        V,F,v=construct(P,b,A,B,I,w);verify_rank(V,F,v,w,b);count+=1
    print('PASS',count,'exact rational modular-join constructions and full modular rank')
if __name__=='__main__':main()
