#!/usr/bin/env python3
"""Literal binary gauge-symmetrization and adaptive odd-bouquet checks."""
from fixed_endpoint_paths_agent38 import (
    add,mv,mul,tr,dot,diag,rank,kernel,solve,extend,basis,inv,rndgl,
    from_basis,right_map,split,aframe,bframe,chart,verify,odd_path,
    mats,randmat,rng)
from itertools import product

def form_diag(A):
    return sum(((x>>i)&1)<<i for i,x in enumerate(A))
def symmetric(A):return A==tr(A,len(A))
def diag_fix(A):
    if not A:return ()
    n=len(A);d0=(A[0]&1)^1
    B=tuple((A[j]>>1)^((A[0]>>1) if A[j]&1 else 0) for j in range(1,n))
    D=(d0,)+tuple(x<<1 for x in diag_fix(B))
    assert rank(add(A,D))==n
    return D

def normal(A):
    n=len(A);B=basis(A)
    return B+extend(B,diag(n,n)),tuple(solve(A,x) for x in B)+kernel(A)

def double_gl(C):
    n=len(C);h=rank(C);assert n>=2
    if h<n:Z=tuple(1<<(i-1) if 1<=i<=h else 0 for i in range(n))
    else:Z=(1<<(n-1),1|(1<<(n-1)))+tuple(1<<(i-1) for i in range(2,n))
    assert rank(Z)==h and rank(add(Z,diag(n,n)))==n
    L,D=normal(C);Lz,Dz=normal(Z)
    X=mul(mul(L,inv(Lz)),mul(Dz,inv(D)))
    assert rank(X)==n and rank(add(C,X))==n
    return X

def left_comb(A,B):
    n=len(A);r=rank(B);assert n>=2 and not kernel(tuple(x|(y<<n) for x,y in zip(A,B)))
    if not r:return diag(n,n)
    K=kernel(B);L=extend(K,diag(n,n));U=mul(A,K);W=extend(U,diag(n,n))
    out=U+W
    C=tuple(solve(out,mv(A,x))>>len(U) for x in L)
    D=double_gl(C) if r>=2 else (1,)
    Q=add(C,D);Kq=kernel(Q);Dom=Kq+extend(Kq,diag(r,r))
    H=add(mul(W,Q),from_basis(Dom,U[:len(Kq)]+(0,)*(r-len(Kq))))
    assert rank(H)==r
    Bl=mul(B,L)
    R=from_basis(Bl+extend(Bl,diag(n,n)),H+extend(H,diag(n,n)))
    assert rank(R)==n and rank(add(A,mul(R,B)))==n
    return R

def sym_right(A):
    n=len(A);P=basis(A)
    G=mul(P,tr(P,n));S=right_map(A,G)
    assert symmetric(G) and (not rank(G) or form_diag(G))
    return S,G

def map_vector(c,z,t):
    return from_basis((c,)+extend((c,),diag(t,t)),(z,)+extend((z,),diag(t,t)))

def symmetrize(M,C,N):
    t=len(M);zero=(0,)*t;I=diag(t,t);W=basis(C+N);q=len(W)
    if t==1:return I,I,add(M,C,N)
    if q<=1:
        S,A=sym_right(M);B=add(mul(C,S),N)
        def finish(A,B):
            if not any(B):return I,A
            c=basis(B)[0];z=sum(solve((c,),x)<<i for i,x in enumerate(B))
            R=map_vector(c,z,t)
            return R,add(A,mul(R,B))
        R,G=finish(A,B)
        if rank(G)==t and not form_diag(G):
            assert q==1 and rank(M)==t
            c=W[0]
            u=sum(solve((c,),x)<<i for i,x in enumerate(C))
            v=sum(solve((c,),x)<<i for i,x in enumerate(N))
            a=mv(tr(inv(M),t),u)
            choices=[(1,2),(2,1),(3,1),(2,3)]
            A=next(x+(tuple(1<<i for i in range(2,t)))
                   for x in choices
                   if form_diag(x+tuple(1<<i for i in range(2,t)))!=mv(x+tuple(1<<i for i in range(2,t)),a)^v)
            S=mul(inv(M),A);B=add(mul(C,S),N)
            R,G=finish(A,B)
    else:
        d=t-q;K=kernel(N)[:d];Kp=kernel(C)[:d]
        P=K+extend(K,diag(t,t));Pp=Kp+extend(Kp,diag(t,t))
        if d:
            S0,_=sym_right(dot(K,mul(M,Kp)))
            im0=mul(Kp,S0)
        else:im0=()
        Cq=tuple(solve(W,mv(C,x)) for x in Pp[d:])
        Nq=tuple(solve(W,mv(N,x)) for x in P[d:])
        Sq=tr(left_comb(tr(Nq,q),tr(Cq,q)),q)
        im=im0+mul(Pp[d:],Sq)
        S=from_basis(P,im)
        A=mul(M,S);B=add(mul(C,S),N)
        assert rank(B)==q and all(not mv(B,x) for x in K)
        Ap=dot(P,mul(A,P));A22=tuple(x>>d for x in Ap[d:])
        D=diag_fix(A22)
        Gp=Ap[:d]+tuple(sum(((Ap[i]>>(d+j))&1)<<i for i in range(d))|(D[j]<<d) for j in range(q))
        assert symmetric(Gp)
        if rank(Gp)==t and not form_diag(Gp):
            assert d>0 and not any(x&((1<<d)-1) for x in Ap[:d])
            w=Ap[0]>>d;assert w
            im=im0+tuple(x^(im0[0] if w>>j&1 else 0) for j,x in enumerate(im[d:]))
            S=from_basis(P,im)
            ww=w<<d
            Gp=add(Gp,tuple(ww if ww>>i&1 else 0 for i in range(t)))
            A=mul(M,S);assert B==add(mul(C,S),N)
        Pi=inv(P);G=dot(Pi,mul(Gp,Pi))
        R=tr(right_map(tr(B,t),tr(add(G,A),t)),t)
    assert rank(R)==rank(S)==t
    assert G==add(mul(M,S),mul(mul(R,C),S),mul(R,N))
    assert symmetric(G) and (rank(G)<t or form_diag(G)),(M,C,N,G)
    return R,S,G

def form_basis(G):
    t=len(G);K=kernel(G);U=extend(K,diag(t,t));out=[]
    def b(x,y):return (x&mv(G,y)).bit_count()%2
    nonalt=bool(form_diag(G))
    while U:
        v=next((x for x in U if b(x,x)),None)
        if v is not None:
            out.append(v);U=basis(tuple(x^(v if b(x,v) else 0) for x in U))
        else:
            u=U[0];v=next(x for x in U if b(u,x))
            if nonalt:
                e=out.pop();out.extend((e^u,e^v,e^u^v))
            else:out.extend((u,v))
            U=basis(tuple(x^(u if b(x,v) else 0)^(v if b(x,u) else 0) for x in U))
    P=tuple(out)+K;F=dot(P,mul(G,P));g=len(out)
    assert rank(P)==t
    if nonalt:assert F==diag(t,g)
    else:assert F==tuple((1<<(i^1)) if i<g else 0 for i in range(t))
    return P,F,g,nonalt

def choose_gram(F,l,u,r):
    t=len(F);P,B,g,nonalt=form_basis(F)
    if l<=g<=u:return F
    cols=list(B)
    if g<l:
        for i in range(g,l):cols[i]=1<<i
    else:
        count=g-u
        if not nonalt:count+=(count%2)
        assert count<=r
        for i in range(g-count,g):cols[i]=0
    Pi=inv(P);G=dot(Pi,mul(tuple(cols),Pi))
    assert symmetric(G) and l<=rank(G)<=u and rank(add(G,F))<=r
    return G

def embed_gram(G,s):
    t=len(G);P,F,g,nonalt=form_basis(G);cols=[];i=0
    if nonalt:
        for _ in range(g):cols.append(1<<i);i+=1
    else:
        for _ in range(g//2):cols.extend((3<<i,6<<i));i+=3
    for _ in range(t-g):cols.append(3<<i);i+=2
    assert i<=2*t
    U=mul(tuple(cols),inv(P))
    assert rank(U)==t and dot(U,U)==G
    return U

def common_complement(A,B,d):
    a=len(A);assert len(B)==a
    J=tuple(mv(A,x&((1<<a)-1)) for x in kernel(A+B))
    A1=extend(J,A);B1=extend(J,B)
    W=add(A1,B1)+extend(basis(A+B),diag(d,d))
    assert rank(A+W)==rank(B+W)==d
    return W

def ambient_chart(U,s):
    t=len(U);d=2*t+s
    K=kernel(dot(U,diag(d,d)))
    L=U+extend(U,diag(d,d))[:s]
    W=common_complement(L,K,d)
    W=mul(W,inv(dot(U,W)))
    T=U+W+extend(U+W,K)
    assert rank(T)==d and dot(T,U)==bframe(dot(U,U),(0,)*t,t)
    return T

def adaptive_pet(C,D,l,u,s):
    k=len(D);t=len(C[0]);zero=(0,)*t
    R,S,F=symmetrize(C[0],add(zero,*(C[1:-1]+D)),C[-1])
    G=choose_gram(F,l,u,k*s)
    c=[mul(C[0],S)]+[mul(mul(R,x),S) for x in C[1:-1]]+[mul(R,C[-1])]
    d=[mul(mul(R,x),S) for x in D]
    AA,BB=chart(c,d,split(add(G,F),k,s),t,True,G,zero)
    AA=[AA[0]]+[mul(x,inv(tr(R,t))) for x in AA[1:]]
    BB=[mul(x,inv(S)) for x in BB[:-1]]+[BB[-1]]
    verify(AA,BB,C,D,t)
    U=embed_gram(G,s);T=ambient_chart(U,s)
    AA=[mul(T,x) for x in AA];BB=[mul(tr(inv(T),2*t+s),x) for x in BB]
    verify(AA,BB,C,D,t)
    assert AA[0]==BB[-1]==U
    return U

def exhaustive():
    count=0
    for t in (1,2):
        for m,c,n in product(mats(t),repeat=3):
            symmetrize(m,c,n);count+=1
    return count

def seeded():
    count=0;repairs=0
    for _ in range(1300):
        t=rng.randrange(2,17);q=rng.randrange(t+1)
        W=rndgl(t)[:q]
        C=mul(W,tuple(rng.randrange(1<<q) for _ in range(t)))
        N=mul(W,tuple(rng.randrange(1<<q) for _ in range(t)))
        symmetrize(randmat(t),C,N);count+=1
    return count

def bouquet():
    count=0
    for _ in range(500):
        t=rng.randrange(1,21);k1=rng.randrange(1,7);k2=rng.randrange(k1,13)
        kh=rng.randrange(1,13)
        s=max((t+k1+k2-1)//(k1+k2),(t+k1+kh-1)//(k1+kh))
        r=k1*s;u=min(t,k2*s);l=max(0,t-k2*s,t-kh*s)
        C=[randmat(t) for _ in range(k1+1)];D=[randmat(t) for _ in range(k1)]
        if 2*r<t:U=adaptive_pet(C,D,l,u,s)
        else:
            g=max(l,t-r,0)
            G=diag(t,g);AA,BB=odd_path(C,D,G,s);U=embed_gram(G,s)
        g=rank(dot(U,U))
        assert l<=g<=u and t-g<=kh*s
        G=dot(U,U);C2=[randmat(t) for _ in range(k2+1)];D2=[randmat(t) for _ in range(k2)]
        AA,BB=odd_path(C2,D2,G,s)
        T=ambient_chart(U,s)
        AA=[mul(T,x) for x in AA];BB=[mul(tr(inv(T),2*t+s),x) for x in BB]
        verify(AA,BB,C2,D2,t);assert AA[0]==BB[-1]==U
        count+=1
    # Isolated fully ranked petal, zero slack, all dimensions.
    for t in range(1,17):
        for k in (1,2,4):
            adaptive_pet([randmat(t) for _ in range(k+1)],
                         [randmat(t) for _ in range(k)],0,t,0)
            count+=1
    return count

if __name__=="__main__":
    print("exhaustive small triple symmetrizations",exhaustive(),flush=True)
    print("seeded symmetrizations with varying image-sum rank",seeded(),flush=True)
    print("adaptive bouquet cases",bouquet(),flush=True)
    print("SHARP BOUQUET SYMMETRIZATION PASS",flush=True)
