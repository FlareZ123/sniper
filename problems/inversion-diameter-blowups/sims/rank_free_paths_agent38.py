#!/usr/bin/env python3
"""Constructive and independent checks of optional-rank Gram paths."""
from fixed_endpoint_paths_agent38 import (
    add,mv,mul,tr,dot,diag,rank,kernel,solve,extend,basis,inv,rndgl,
    from_basis,right_map,split,aframe,bframe,mats,randmat,rng)
from itertools import product

def high_right(G,M):
    t=len(G);u,w=basis(G),basis(M);g,v=len(u),len(w)
    assert t>=2
    if not g:return diag(t,t)
    r=max(0,v-(t-g))
    W0=w[:r]
    if g==r==1:W0=(next(x for x in w if x!=u[0]),)
    J=tuple(mv(u,x&((1<<g)-1)) for x in kernel(u+W0))
    e=len(J);U=J+extend(J,u);V=extend(J,W0)
    if e<g:Z=tuple(1<<(i-1) if 1<=i<=e else 0 for i in range(g))
    else:
        assert g>=2
        Z=(1<<(g-1),1|(1<<(g-1)))+tuple(1<<(i-1) for i in range(2,g))
    assert rank(Z)==e and rank(add(Z,diag(g,g)))==g
    ker=kernel(Z);domL=ker+extend(ker,diag(g,g))
    L=from_basis(domL,V+(0,)*(g-len(V)))
    HE=add(mul(U,Z),L)
    dom=tuple(solve(G,x) for x in U)+kernel(G)
    rem=extend(W0,w)
    H=from_basis(dom,HE+rem+(0,)*(t-g-len(rem)))
    S=right_map(M,H)
    assert rank(add(G,mul(M,S)))>=g
    return S

def raise_by(H,b):
    t=len(H);B=basis(H);K=kernel(H)
    r=min(b,t-len(B))
    dom=tuple(solve(H,x) for x in B)+K
    extra=extend(B,diag(t,t))[:r]
    P=from_basis(dom,(0,)*len(B)+extra+(0,)*(len(K)-r))
    assert rank(P)==r and rank(add(H,P))==len(B)+r
    return P

def verify(AA,BB,C,D,t,freeA=None,freeB=None):
    assert all(rank(x)==t for i,x in enumerate(AA) if i!=freeA)
    assert all(rank(x)==t for i,x in enumerate(BB) if i!=freeB)
    assert all(dot(AA[i],BB[i])==c for i,c in enumerate(C))
    assert all(dot(AA[i+1],BB[i])==d for i,d in enumerate(D))

def frame_general_B(Y,W,Q,t):
    return tuple(y|(w<<t)|(q<<(2*t)) for y,w,q in zip(Y,W,Q))
def frame_general_A(W,X,P,t):
    return tuple(w|(x<<t)|(p<<(2*t)) for w,x,p in zip(W,tr(X,t),P))

def free_B(C,D,G,s,j,odd):
    k=len(D);t=len(G);zero=(0,)*t
    assert t>=2 and 0<=j<k
    if odd:
        M=C[0] if j else zero
        N=C[-1]
        A=add(zero,*[x for i,x in enumerate(C[1:-1],1) if i!=j],
              *[x for i,x in enumerate(D) if i!=j])
        S=high_right(G,M)
        T=add(G,mul(M,S));B=add(mul(A,S),N)
        R=tr(high_right(tr(T,t),tr(B,t)),t)
        c=[C[0]]+[mul(R,x) for x in C[1:]]
        d=[mul(R,x) for x in D]
        c=[mul(x,S) if i!=j and i<k else x for i,x in enumerate(c)]
        d=[mul(x,S) if i!=j else x for i,x in enumerate(d)]
    else:
        F=add(zero,*[x for i,x in enumerate(C) if i!=j],
              *[x for i,x in enumerate(D) if i!=j])
        S=high_right(G,F);R=diag(t,t)
        c=[mul(x,S) if i!=j else x for i,x in enumerate(C)]
        d=[mul(x,S) if i!=j else x for i,x in enumerate(D)]
    H0=add(G,*[x for i,x in enumerate(c) if i!=j],
              *[x for i,x in enumerate(d) if i!=j])
    H1=raise_by(H0,(k-1)*s);J=add(H0,H1)
    factors=iter(split(H1,k-1,s));F={}
    for i in range(k):
        if i!=j:F[i]=next(factors)
    if odd:
        extra=extend(basis(J),diag(t,t))
        assert len(extra)<=s
        Z=tr(extra+(0,)*(s-len(extra)),t)
        Sln=tuple(solve(J+tr(Z,s),x) for x in add(c[j],d[j]))
        W=tuple(x&((1<<t)-1) for x in Sln)
        Q=tuple(x>>t for x in Sln)
    else:
        assert rank(J)==t
        Z=add(zero,*[z for z,q in F.values()])
        W=mul(inv(J),add(c[j],d[j]));Q=zero
    X=P=zero;AA=[];BB=[]
    for i in range(k):
        AA.append(aframe(X,P,t))
        if i==j:
            Y=add(c[i],mul(X,W),dot(P,Q))
            BB.append(frame_general_B(Y,W,Q,t))
            X=add(X,J);P=add(P,Z)
        else:
            z,q=F[i]
            BB.append(bframe(add(c[i],X,dot(P,q)),q,t))
            X=add(X,c[i],d[i],dot(z,q));P=add(P,z)
    AA.append(aframe(X,P,t))
    if odd:
        assert X==add(G,c[k])
        BB.append(bframe(G,zero,t))
        AA=[AA[0]]+[mul(x,inv(tr(R,t))) for x in AA[1:]]
    else:assert X==G and P==zero
    BB=[mul(x,inv(S)) if i!=j and (not odd or i<k) else x
        for i,x in enumerate(BB)]
    verify(AA,BB,C,D,t,freeB=j)
    assert AA[0]==diag(t,t)
    if odd:assert BB[-1]==bframe(G,zero,t)
    else:assert AA[-1]==aframe(G,zero,t)
    return AA,BB

def free_A_even(C,D,G,s,j):
    k=len(D);t=len(G);zero=(0,)*t
    assert t>=2 and 1<=j<k
    F=add(zero,*[x for i,x in enumerate(C) if i!=j],
              *[x for i,x in enumerate(D) if i!=j-1])
    S=high_right(G,F);c=[mul(x,S) for x in C];d=[mul(x,S) for x in D]
    H0=add(G,mul(F,S));H1=raise_by(H0,(k-2)*s);J=add(H0,H1)
    assert rank(J)>=t-s
    ker=kernel(J);dom=ker+extend(ker,diag(t,t))
    QR=from_basis(dom,diag(len(ker),len(ker))+(0,)*(t-len(ker)))
    QL=zero
    AA=[None]*(k+1);BB=[None]*k
    factors=iter(split(H1,k-2,s));F={}
    for i in range(k):
        if i not in (j-1,j):F[i]=next(factors)
    X=P=zero;AA[0]=aframe(X,P,t)
    for i in range(j-1):
        z,w=F[i];q=add(w,QL)
        BB[i]=bframe(add(c[i],X,dot(P,q)),q,t)
        X=add(X,c[i],d[i],dot(z,q));P=add(P,z)
        AA[i+1]=aframe(X,P,t)
    YL=add(c[j-1],X,dot(P,QL));BB[j-1]=bframe(YL,QL,t)
    X=G;P=zero;AA[k]=aframe(X,P,t)
    for i in range(k-1,j,-1):
        z,w=F[i];q=add(w,QR)
        BB[i]=bframe(add(d[i],X,dot(P,q)),q,t)
        X=add(X,c[i],d[i],dot(z,q));P=add(P,z)
        AA[i]=aframe(X,P,t)
    YR=add(d[j],X,dot(P,QR));BB[j]=bframe(YR,QR,t)
    assert add(YL,YR)==J
    stack=tuple(x|(q<<t) for x,q in zip(J,add(QL,QR)))
    coefficients=tuple(solve(tr(stack,t+s),x) for x in tr(add(d[j-1],c[j]),t))
    W=tuple(x&((1<<t)-1) for x in coefficients)
    P=tuple(x>>t for x in coefficients)
    X=add(d[j-1],mul(tr(W,t),YL),dot(P,QL))
    AA[j]=frame_general_A(W,X,P,t)
    BB=[mul(x,inv(S)) for x in BB]
    verify(AA,BB,C,D,t,freeA=j)
    assert AA[0]==diag(t,t) and AA[-1]==aframe(G,zero,t)
    return AA,BB

def scalar_exhaustive():
    count=0
    for n in range(2,8):
        k=n//2
        for f in range(1<<(n-1)):
            free=[i for i in range(1,n) if f>>(i-1)&1]
            easy=bool(free and free[-1]-free[0]>=2)
            for u,v in product((1,2,3),repeat=2):
                g=(u&v).bit_count()%2;a=int(u==v)
                predicted=easy or bool(free and (g==1 if n%2 else a==0))
                universal=True
                for word in product((0,1),repeat=n):
                    Q={u}
                    for i,b in enumerate(word,1):
                        allowed=(v,) if i==n else (range(4) if i in free else (1,2,3))
                        Q={y for y in allowed if any((x&y).bit_count()%2==b for x in Q)}
                    universal &= v in Q
                    if not universal:break
                assert universal==predicted,(n,free,u,v)
                count+=1
    return count

def matrix2_exhaustive():
    count=0
    for G,M,N in product(mats(2),repeat=3):
        high_right(G,M);count+=1
    for m,c,n in product(mats(2),repeat=3):
        free_B([m,n],[c],diag(2,2),0,0,True);count+=1
    return count

def random_cases():
    count=0
    for i in range(600):
        t=rng.randrange(2,17);k=rng.randrange(1,9);g=rng.randrange(t+1)
        s=(t-g+k-1)//k+rng.randrange(2)
        G=mul(mul(rndgl(t),diag(t,g)),rndgl(t))
        free_B([randmat(t) for _ in range(k+1)],
               [randmat(t) for _ in range(k)],G,s,rng.randrange(k),True)
        count+=1
        if k==1:a=s=0
        else:
            a=rng.randrange(t+1);s=(a+k-2)//(k-1)+rng.randrange(2)
        G=diag(t,t-a);C=[randmat(t) for _ in range(k)];D=[randmat(t) for _ in range(k)]
        free_B(C,D,G,s,rng.randrange(k),False);count+=1
        if k>1:free_A_even(C,D,G,s,rng.randrange(1,k));count+=1
    return count

def witness_reachability():
    count=0
    for t,s in ((1,0),(2,0),(2,1)):
        d=2*t+s
        frames=[x for x in product(range(1,1<<d),repeat=t) if rank(x)==t]
        index={x:i for i,x in enumerate(frames)}
        start=index[diag(t,t)];zero=(0,)*t;I=diag(t,t)
        adj=[]
        for lab in (zero,I):
            adj.append([tuple(j for j,y in enumerate(frames) if dot(x,y)==lab)
                        for x in frames])
        for n in range(2,8):
            k=n//2
            for edge in range(n):
                Q={start}
                for i in range(n):Q={j for x in Q for j in adj[int(i==edge)][x]}
                for h in range(t+1):
                    v=bframe(diag(t,h),zero,t) if n%2 else aframe(diag(t,t-h),zero,t)
                    expected=(t-h<=k*s) if n%2 else (h<=(k-1)*s)
                    assert (index[v] in Q)==expected,(t,s,n,edge,h)
                    count+=1
    return count

if __name__=="__main__":
    print("scalar endpoint/free-pattern cases",scalar_exhaustive(),flush=True)
    print("2x2 exhaustive gauge and odd paths",matrix2_exhaustive(),flush=True)
    print("seeded constructive cases",random_cases(),flush=True)
    print("zero/I witness cases",witness_reachability(),flush=True)
    print("RANK-FREE PATH CERTIFICATES PASS",flush=True)
