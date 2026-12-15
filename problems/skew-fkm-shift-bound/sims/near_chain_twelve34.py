#!/usr/bin/env python3
"""Exact tests of A34's 12k^2 marked-row threshold, reusing A70's pinned
cofactor/quotient and carry routines. Analytic proof is separate.
"""
from long_row_quadratic70 import *
from fractions import Fraction as F
import argparse

def side(lam,mu,next_outer,S,k,L):
    base=S[0][0];count=0
    q=F(L,L-k*k)
    for a,(u,_) in enumerate(S):
        if not a:continue
        s=lam[len(lam)-a]-next_outer
        H=pmul([[1,F(1,L+j)] for j in range(s)])
        Hu=mul(H,u)
        for e in range(1,a+1):
            for j,c in enumerate(Hu):
                v=base[j+e] if j+e<len(base) else 0
                assert c<=q*k**(a+e)*v
                count+=1
    return count

def check(ls,p,ov):
    k=sum(ls);L=12*k*k
    if k<2:return 0,0,0
    la,mu=shape(ls[:p]+[L]+ls[p:],ov)
    uv=cofs(la,mu,p);uu,vv=uv
    ct=side(la[:p],mu[:p],la[p],uu,k,L)
    rv,rvm,nxt=reflected(la[p+1:],mu[p+1:],mu[p])
    ct+=side(rv,rvm,nxt,vv,k,L)
    Q,B=qbase(la,mu,p,L,uv)
    assert all(int(x)==x for x in Q)
    both=0<p<len(ls)
    if both:
        assert all(2*b<=5*q<=8*b for q,b in zip(Q,B))
        assert all((k-j)*Q[j]<=2*k*k*Q[j+1] for j in range(k))
        A=3*k*k
        f=endpoints(Q,A)
        assert f[0]>=0 and min(f[2:])>=3*k*A
        assert Q[1]>=k*Q[0]
        words=monoid2(Q,A)
    else:
        assert all(43*b<=55*q<=67*b for q,b in zip(Q,B))
        assert all(86*(k-j)*Q[j]<=67*k*k*Q[j+1] for j in range(k))
        A=k*k
        f=endpoints(Q,A)
        assert f[0]>=0 and min(f[1:])>=(2*k-1)*(A-1)
        words=monoid(Q,A)
    assert A<L
    return ct,words,int(both)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--samples",type=int,default=300)
    args=parser.parse_args()
    # Scalar parent bounds at x=1/6, q=12/11. sqrt(3)<7/4 handles
    # the central-binomial tail for the d>=3 parent.
    x=F(1,6);q=F(12,11)
    assert 2*q*x/(1-x)+q*q*x*x/(1-x)**2<F(3,5)
    assert q*q*(1/(1-x)**2-1)<F(3,5)
    assert q*q*(x+1/(1-x)**3-1-3*x)<F(3,5)
    assert q*q*(x/(1-x)+F(7,4)-F(3,2))<F(3,5)
    assert q*q*x/(1-x)**2<F(3,10)
    assert 2*q*(x/2)/(1-x/2)**2<F(3,10)
    rng=random.Random(341234);n=ct=words=both=0
    for z in range(args.samples):
        p=rng.randint(0,5);b=rng.randint(0,5)
        if p+b==0:p=1
        ls=[rng.randint(1,6) for _ in range(p+b)];k=sum(ls)
        if k<2:continue
        big=ls[:p]+[12*k*k]+ls[p:]
        ov=[rng.randint(1,min(a,b)) for a,b in zip(big,big[1:])]
        a,c,d=check(ls,p,ov);ct+=a;words+=c;both+=d;n+=1
    for k in range(2,13):
        for p in range(k+1):
            a,c,d=check([1]*k,p,[1]*k);ct+=a;words+=c;both+=d;n+=1
    print("PASS",n,"patterns;",both,"two-sided;",ct,
          "sharpened extension inequalities;",words,"integer words")
if __name__=="__main__":main()
