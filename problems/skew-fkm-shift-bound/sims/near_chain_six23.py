#!/usr/bin/env python3
"""Exact diagnostic for A23's 6k^2 / 4k^2 theorem; proof is separate."""
from fractions import Fraction as F
from itertools import product
from math import comb
from random import Random
import argparse
from long_row_quadratic70 import qbase, cofs, shape, reflected, pmul, mul, add, scale, pad, endpoints
from digit_word_conductor25 import digit_carry

def scalar():
    z=F(1,6); g=F(6,5)
    assert F(2,5)+F(36,625)<F(1,2)
    assert g*(2*z+F(9,2)*z*z+F(80,9)*z**3+15*F(2,9)**4)<F(2,3)
    assert g*(3*z*z+8*z**3+15*F(2,9)**4)<F(1,2)
    assert g*(z+9*z*z+10*z**3+45*z**4)<F(2,3)
    assert g*(6*z*z+10*z**3+45*z**4)<F(1,2)
    assert g*(F(1,5)+F(5,18))<F(2,3)
    assert g*(F(1,30)+F(5,18))<F(1,2)
    assert F(4,3)*(F(1,4)+F(1,16)+F(20,9)/64+F(3,32))<F(3,5)
    assert F(4,3)*(F(1,16)+F(2,64)+F(3,32))==F(1,4)
    for k in (2,3):
        z=F((k-1)**2,6*k*k)
        assert 2*z/((1-z)*(1-2*z)**2)<F(1,2)
    assert F(59,108)<F(11,20)
    assert F(3,2)*3*F(3,5)==F(27,10)
    assert F(5,4)*F(5,2)*F(11,20)==F(55,32)

def side(lam,mu,next_outer,S,L):
    u=sum(a-b for a,b in zip(lam,mu))
    if not u:return 0
    base=S[0][0]; gamma=F(L,L-u*u); n=0
    for a,(P,_) in enumerate(S):
        if not a:continue
        s=lam[len(lam)-a]-next_outer
        H=pmul([[1,F(1,L+j)] for j in range(s)])
        HP=mul(H,P)
        for e in range(1,a+1):
            for j,c in enumerate(HP):
                r=base[j+e] if j+e<len(base) else 0
                assert c<=gamma*u**(a+e)*r
                n+=1
    return n

def polyword(shifts):
    p=[1]
    for r in shifts:
        q=[0]*(len(p)+1)
        for i,c in enumerate(p):
            q[i]+=r*c; q[i+1]+=c
        p=q
    return p

def construct(Q,A):
    k=len(Q)-1; D=k-1; n=Q[0]
    W=[]; R=list(Q)
    for i in range(k):
        n,r=divmod(n,A)
        if r:W.append((1,[A]*i+[r]+[1]*(k-i-1)))
    if n:W.append((n,[A]*k))
    for m,w in W:R=add(R,scale(polyword(w),-m))
    assert R[0]==0
    R=pad(R,k+1)[1:]
    g=endpoints(R,A)
    assert g[0]>=0 and min(g[1:])>=2*D
    c=[sum(R[j]*comb(D-j,b)*(-1)**(D-j-b) for j in range(D-b+1))
       for b in range(D+1)]
    h,words,_=digit_carry(c,A)
    assert min(h)>=0
    W.extend((n,[0]*(D-j+1)+[A]*j) for j,n in enumerate(h) if n)
    W.extend((1,[0]*(D-b-j+1)+[1]*(b-1)+[r]+[A]*j) for b,j,r in words)
    out=[0]*(k+1)
    for n,w in W:
        assert n>=0 and len(w)==k and all(0<=r<=A for r in w)
        P=polyword(w)
        out=[a+n*b for a,b in zip(out,P)]
    assert out==Q, 'full independent ordinary-coefficient recomposition'
    return len(W)

def check(ls,p,ov):
    k=sum(ls); both=0<p<len(ls)
    L=(6 if both else 4)*k*k; A=L//2
    la,mu=shape(ls[:p]+[L]+ls[p:],ov)
    uv=cofs(la,mu,p); uu,vv=uv
    ct=side(la[:p],mu[:p],la[p],uu,L)
    rv,rvm,nxt=reflected(la[p+1:],mu[p+1:],mu[p])
    ct+=side(rv,rvm,nxt,vv,L)
    Q,B=qbase(la,mu,p,L,uv)
    assert all(int(x)==x for x in Q)
    Q=list(map(int,Q))
    if both:
        assert all(b<=3*q and 2*q<=3*b for q,b in zip(Q,B))
        assert all(5*(k-j)*B[j]<=3*k*k*B[j+1] for j in range(k))
        assert all(10*(k-j)*Q[j]<=27*k*k*Q[j+1] for j in range(k))
    else:
        assert all(2*b<=5*q and 4*q<=5*b for q,b in zip(Q,B))
        assert all(20*(k-j)*B[j]<=11*k*k*B[j+1] for j in range(k))
        assert all(32*(k-j)*Q[j]<=55*k*k*Q[j+1] for j in range(k))
    f=endpoints(Q,A)
    assert Q[0]>=0 and Q[1]>=k*Q[0]
    assert f[0]>=0 and min(f[2:])>=3*k-2
    return ct,construct(Q,A),int(both)

def comps(n):
    if n==0:
        yield []
    else:
        for i in range(1,n+1):
            for t in comps(n-i):
                yield [i]+t

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--samples",type=int,default=300)
    parser.add_argument("--exhaustive",type=int,default=6)
    args=parser.parse_args()
    scalar()
    rng=Random(231215)
    n=ct=words=both=0
    def run(ls,p,ov):
        nonlocal n,ct,words,both
        x,y,z=check(ls,p,ov)
        n+=1;ct+=x;words+=y;both+=z
    for k in range(2,args.exhaustive+1):
        for ls in comps(k):
            for p in range(len(ls)+1):
                big=ls[:p]+[6*k*k]+ls[p:]
                for ov in product(*(range(1,min(a,b)+1) for a,b in zip(big,big[1:]))):
                    run(ls,p,list(ov))
    print("exhaustive small shapes:",n,flush=True)
    for _ in range(args.samples):
        p=rng.randint(0,5);q=rng.randint(0,5)
        if not p+q:p=1
        ls=[rng.randint(1,6) for _ in range(p+q)];k=sum(ls)
        if k<2:continue
        big=ls[:p]+[6*k*k]+ls[p:]
        ov=[rng.randint(1,min(a,b)) for a,b in zip(big,big[1:])]
        run(ls,p,ov)
    for k in range(7,15):
        for p in range(k+1):run([1]*k,p,[1]*k)
    for k in (16,24,32,48):
        for ls in ([k], [k-1,1], [1,k-1], [k//2,k-k//2]):
            for p in range(len(ls)+1):
                big=ls[:p]+[6*k*k]+ls[p:]
                run(ls,p,[min(a,b) for a,b in zip(big,big[1:])])
    print("PASS",n,"patterns;",both,"two-sided;",ct,
          "local extension inequalities;",words,"exact integer word types")
if __name__=="__main__":main()
