#!/usr/bin/env python3
"""Rank-budget construction, full-rank joint Gram embedding, literal petals."""
from fixed_endpoint_paths_agent38 import (
    add,mv,mul,tr,dot,diag,rank,kernel,extend,basis,inv,from_basis,
    split,chart,verify,mats,randmat,rng,rndgl)
from bouquet_symmetrization_agent38 import (
    symmetric,form_diag,form_basis,symmetrize,ambient_chart)
from rank_free_paths_agent38 import free_B,verify as verify_free
from itertools import product

def joint(A,M,B):
    t=len(A)
    return tuple(x|(y<<t) for x,y in zip(A,tr(M,t)))+tuple(x|(y<<t) for x,y in zip(M,B))

def stats(J):
    t=len(J)//2
    return t-rank(J[:t]),t-rank(J[t:]),len(J)-rank(J)

def inter(A,B):
    a=len(A)
    return tuple(mv(A,x&((1<<a)-1)) for x in kernel(A+B))

def pull(G,T):return dot(T,mul(G,T))

def kill_nonsing(G,H):
    if not H:return G
    t=len(G);I=diag(t,t)
    T=add(I,mul(H,mul(inv(dot(H,mul(G,H))),dot(H,G))))
    G1=pull(G,T)
    assert rank(add(G,G1))==len(H) and not any(mul(G1,H))
    return G1

def perturb(A,M,B,p,q,s):
    t=len(A);origA,origB=A,B;I=diag(t,t)
    assert p+q+s>=t and s>=1
    assert symmetric(A) and symmetric(B)
    assert rank(A)<t or form_diag(A)
    assert rank(B)<t or form_diag(B)
    J=joint(A,M,B);a,b,R=stats(J)
    if a<b:
        B,A=perturb(B,tr(M,t),A,q,p,s)
        return A,B
    E0=2*a-R
    for _ in range(p):
        if 2*a-R<=s:break
        x=kernel(J[:t])[0];f=x&-x
        A=add(A,tuple(f if f>>i&1 else 0 for i in range(t)))
        J=joint(A,M,B);a1,b1,R1=stats(J)
        assert (a1,b1,R1)==(a-1,b,R-1)
        a,b,R=a1,b1,R1
    if 2*a-R>s:
        delta=2*a-R-s
        W=kernel(M);P=basis(tuple(x>>t for x in kernel(J)))
        Pw=inter(P,W)
        GW=dot(W,mul(B,W));Q,_,h,nonalt=form_basis(GW)
        H=mul(W,Q[:h]);D=mul(W,Q[h:])
        assert rank(Pw+D)==len(D)
        if delta<=h:
            z=delta+(int(not nonalt and delta%2))
            assert z<=h and z<=q
            B=kill_nonsing(B,H[:z])
        else:
            B=kill_nonsing(B,H)
            l=delta-h;X=extend(Pw,D)[:l]
            assert len(X)==l and h+2*l<=q
            keep=basis(P+H);assert rank(X+keep)==len(X)+len(keep)
            dom=X+keep+extend(X+keep,I)
            T=from_basis(dom,(0,)*l+dom[l:])
            assert mul(M,T)==M
            B=pull(B,T)
        J=joint(A,M,B)
        a1,b1,R1=stats(J)
        assert a1==a and b1<=a and R1>=R+delta
    assert rank(add(A,origA))<=p and rank(add(B,origB))<=q
    a,b,R=stats(joint(A,M,B))
    assert 2*max(a,b)-R<=s,(t,p,q,s,a,b,R)
    return A,B

def embed_pair(A,M,B,s):
    t=len(A);J=joint(A,M,B);a,b,R=stats(J)
    K1=kernel(J[:t]);K2=tuple(x<<t for x in kernel(J[t:]))
    rad=kernel(J);h=max(a,b);r=2*t-R
    K=tuple(x^y for x,y in zip(K1,K2))+extend(K1+K2,rad)
    assert len(K)==R-h
    surv=extend(K,rad)
    P,F,rr,nonalt=form_basis(J);assert r==rr
    P=P[:r]+surv+K
    d0=r+2*h;cols=[]
    if nonalt:
        cols=list(diag(r,r))
        L=tuple(3<<(r+2*i) for i in range(h))
    else:
        if h:
            L=((1<<d0)-1,)+tuple(3<<(2*i) for i in range(h-1))
        else:
            d0=r+1;L=()
        per=kernel(tr(L if h else ((1<<d0)-1,),d0))
        C=extend(L,per)
        assert len(C)==r
        Q,_,rr,nonalt0=form_basis(dot(C,C))
        assert rr==r and not nonalt0
        cols=list(mul(C,Q))
    cols=tuple(cols)+L+(0,)*len(K)
    UV=mul(cols,inv(P));U,V=UV[:t],UV[t:]
    assert max(UV,default=0)<(1<<(2*t+s))
    assert rank(U)==rank(V)==t
    assert dot(U,U)==A and dot(U,V)==M and dot(V,V)==B
    return U,V

def full_pet(C,D,RSF,U,s):
    R,S,F=RSF;k=len(D);t=len(U);G=dot(U,U);zero=(0,)*t
    c=[mul(C[0],S)]+[mul(mul(R,x),S) for x in C[1:-1]]+[mul(R,C[-1])]
    d=[mul(mul(R,x),S) for x in D]
    AA,BB=chart(c,d,split(add(G,F),k,s),t,True,G,zero)
    AA=[AA[0]]+[mul(x,inv(tr(R,t))) for x in AA[1:]]
    BB=[mul(x,inv(S)) for x in BB[:-1]]+[BB[-1]]
    T=ambient_chart(U,s)
    AA=[mul(T,x) for x in AA];BB=[mul(tr(inv(T),2*t+s),x) for x in BB]
    verify(AA,BB,C,D,t);assert AA[0]==BB[-1]==U

def partial_pet(C,D,U,s):
    t=len(U);G=dot(U,U);j=rng.randrange(len(D))
    AA,BB=free_B(C,D,G,s,j,True);T=ambient_chart(U,s)
    AA=[mul(T,x) for x in AA];BB=[mul(tr(inv(T),2*t+s),x) for x in BB]
    verify_free(AA,BB,C,D,t,freeB=j);assert AA[0]==BB[-1]==U

def sym_rand(t):
    g=rng.randrange(t+1);P=rndgl(t)
    alt=bool(g%2==0 and g<t and rng.randrange(2))
    F=tuple(1<<(i^1) if i<g else 0 for i in range(t)) if alt else diag(t,g)
    return pull(F,P)

def exhaustive():
    count=0
    for t in (1,2):
        ss=[x for x in mats(t) if symmetric(x) and (rank(x)<t or form_diag(x))]
        for A,M,B in product(ss,mats(t),ss):
            for s in (1,2):
                for p in range(max(t-s,0)+1):
                    q=max(t-s-p,0)
                    GA,GB=perturb(A,M,B,p,q,s);embed_pair(GA,M,GB,s);count+=1
    return count

def seeded():
    count=0
    for i in range(1200):
        t=rng.randrange(1,21);s=rng.randrange(1,t+1)
        p=rng.randrange(t+1);q=max(t-p-s,0)
        A,B=sym_rand(t),sym_rand(t);M=randmat(t)
        if i%4==0:M=(0,)*t
        if i%8==0:A=(0,)*t;B=pull(diag(t,t),rndgl(t))
        GA,GB=perturb(A,M,B,p,q,s);embed_pair(GA,M,GB,s);count+=1
    return count

def barbells():
    count=0
    for i in range(480):
        t=rng.randrange(2,18);k1,k2=rng.randrange(1,8),rng.randrange(1,8)
        s=(t+k1+k2)//(k1+k2+1)
        C1=[randmat(t) for _ in range(k1+1)];D1=[randmat(t) for _ in range(k1)]
        C2=[randmat(t) for _ in range(k2+1)];D2=[randmat(t) for _ in range(k2)]
        R1=symmetrize(C1[0],add(*(C1[1:-1]+D1)),C1[-1])
        R2=symmetrize(C2[0],add(*(C2[1:-1]+D2)),C2[-1])
        partial=i%2==0;M=randmat(t)
        A,B=perturb(R1[2],M,diag(t,t) if partial else R2[2],k1*s,k2*s,s)
        U,V=embed_pair(A,M,B,s)
        full_pet(C1,D1,R1,U,s)
        if partial:partial_pet(C2,D2,V,s)
        else:full_pet(C2,D2,R2,V,s)
        count+=1
    return count

if __name__=="__main__":
    print("exhaustive joint forms and budgets",exhaustive(),flush=True)
    print("seeded joint forms and budgets",seeded(),flush=True)
    print("literal anchored full/partial odd barbells",barbells(),flush=True)
    print("SHARP ODD BRIDGE CERTIFICATES PASS",flush=True)
