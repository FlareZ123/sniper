#!/usr/bin/env python3
"""Exact diagnostics for the quadratic-defect refinement (stdlib only).
Imports the first checkpoint's exact polynomial and determinant routines.
"""
from long_row_poly70 import *
from math import comb, factorial
from fractions import Fraction as F

def qbase(lam,mu,p,L,uv=None):
    k=sum(l-m for l,m in zip(lam,mu))-L
    if uv is None:uv=cofs(lam,mu,p)
    uu,vv=uv; Q=[0]; B=[0]
    for a,(u,_) in enumerate(uu):
        for b,(v,_) in enumerate(vv):
            s=lam[p-a]-mu[p+b]-L;m=a+b
            assert 0<=s and s+m<=k
            g=scale(pmul([[L+l,1] for l in range(s)]),
                    prod_int(L+l for l in range(s+m+1,k+1)))
            w=mul(g,mul(u,v))
            B=add(B,scale(w,factorial(m)))
            Q=add(Q,mul(w,pmul([[l,-1] for l in range(1,m+1)])))
    return pad(Q,k+1),pad(B,k+1)

def radix_constant(G,A):
    d=len(G)-1
    n=int(G[0]);assert G[0]==n and n>=0
    W=[];R=list(G)
    for i in range(d):
        n,r=divmod(n,A)
        if r:W.append((r,0,d-i,i))
    if n:W.append((n,0,0,d))
    for v,a,b,c in W:R=add(R,scale(word(a,b,c,A),-v))
    assert R[0]==0
    return W,R[1:]

def monoid2(Q,A):
    W,R=radix_constant(Q,A)
    assert R[0]>=0
    W2,R2=radix_constant(R,A)
    W.extend((v,a+1,b,c) for v,a,b,c in W2)
    W.extend((v,a+2,b,c) for v,a,b,c in carry(R2,A))
    out=[0];k=len(Q)-1
    for v,a,b,c in W:
        assert v>=0 and a+b+c==k
        out=add(out,scale(word(a,b,c,A),v))
    assert pad(out,k+1)==Q
    return len(W)

def check_side(lam,mu,next_outer,side,k,L):
    base=side[0][0];p=len(lam);n=0
    for a,(u,ns) in enumerate(side):
        if not a:continue
        s=lam[p-a]-next_outer
        assert s>=0
        # Additional row subdivisions: exact coefficient inequality.
        for r in range(s+1):
            e=a+r
            for j,c in enumerate(u):
                v=base[j+e] if j+e<len(base) else 0
                assert comb(s,r)*c<=k**(2*e)*v;n+=1
        H=pmul([[1,F(1,L+l)] for l in range(s)])
        Hu=mul(H,u)
        for e in range(1,a+1):
            for j,c in enumerate(Hu):
                v=base[j+e] if j+e<len(base) else 0
                assert c<=2*k**(a+e)*v;n+=1
    return n

def singleton_sides_linear(k):
    # For even k, p=q=k/2 singleton rows and s=0.
    # No large determinant or approximate arithmetic is used.
    assert k%2==0
    p=k//2;L=160*k*k;A=2*k*k
    q0=factorial(k)
    q1=-sum(F(q0,i) for i in range(1,k+1))
    D=q0
    for u in range(1,p+1):
        m=k-u
        D=F(D*(L+m+1),m+1)
        assert D.denominator==1
        q1+=2*D/u
    assert q1.denominator==1 and q1>=k*q0
    f1=F(A*q1-k*q0,A**k)
    return f1

def run(seed=704442):
    rng=random.Random(seed)
    n=0;words=0;ext=0;twoside=0
    for z in range(400):
        p=rng.randint(0,5);q=rng.randint(0,5)
        if p+q==0:p=1
        ls=[rng.randint(1,6) for _ in range(p+q)]
        k=sum(ls)
        if k<2:continue
        L=160*k*k;A=2*k*k
        big=ls[:p]+[L]+ls[p:]
        ov=[rng.randint(1,min(a,b)) for a,b in zip(big,big[1:])]
        la,mu=shape(big,ov);uv=cofs(la,mu,p)
        uu,vv=uv
        ext+=check_side(la[:p],mu[:p],la[p],uu,k,L)
        rv,rvm,nxt=reflected(la[p+1:],mu[p+1:],mu[p])
        ext+=check_side(rv,rvm,nxt,vv,k,L)
        Q,B=qbase(la,mu,p,L,uv)
        assert all(int(x)==x for x in Q)
        assert all(3*b<=4*x<=5*b for x,b in zip(Q,B))
        assert all((k-j)*Q[j]<=k*k*Q[j+1] for j in range(k))
        f=endpoints(Q,A);c=int(p>0)+int(q>0)
        assert f[0]>=0 and min(f[c:])>=3*k*A
        if c==2:
            assert Q[1]>=k*Q[0]
            words+=monoid2(Q,A);twoside+=1
        else:words+=monoid(Q,A)
        n+=1
    # Shows why requiring large f_1 is unnecessary and can fail at this L.
    k=2000;A=2*k*k
    f1=singleton_sides_linear(k)
    assert 0<f1<1<(2*k-1)*(A-1)
    print("PASS patterns",n,"two-stage patterns",twoside,
          "refined extension inequalities",ext,"integer words",words,
          "singleton k=2000: 0 < first endpoint < 1 (exact)")

if __name__=="__main__":run()
