#!/usr/bin/env python3
"""Exact diagnostic for endpoint-polymer restoration, not the analytic proof."""
from fractions import Fraction as F
from math import comb, factorial, isqrt
from itertools import product
from random import Random
from long_row_quadratic70 import qbase, cofs, shape, reflected, omega, pmul, mul, add, scale, pad, prod_int, endpoints
from near_chain_six23 import construct, comps
import argparse

ETA=F(9,16)

def transform(c,n,A):
    c=pad(c,n+1)
    return [sum((-1)**(j-i)*comb(n-i,j-i)*c[i]*A**i
                for i in range(j+1)) for j in range(n+1)]

def phi_bound(k):
    # A70's rational H_(ceil(2 sqrt(s))-3) lower bound for M.
    hs=[F(0)]
    for j in range(1,2*k+1): hs.append(hs[-1]+F(1,j))
    return max(F(s-1)/max(2,hs[isqrt(4*s-1)-2]) for s in range(2,k+1))

def size(la,mu):
    return sum(a-b for a,b in zip(la,mu))

def perim(la,mu):
    return max(la)-min(mu)+len(la)-1 if la else 0

def side_term(la,mu,ns,a,s,den,offset,L,A,k,d):
    u=size(la,mu)
    full=transform(omega(la,mu),u,A)
    assert len(den)==a
    K=prod_int(den); T=[0]; E=[0]; N=[0]
    for nu in ns:
        n=size(nu,mu); delta=u-n
        raw=list(omega(nu,mu))
        H=transform(raw,n,A)
        assert all(h>=ETA**j*A**j*c for j,(h,c) in enumerate(zip(H,raw)))
        assert min(H)>=0
        assert delta>=a+s and delta<=a*d
        R=pmul([[1,-1]]*(delta-a-s)
             +[[1,F(A,L+offset+i)-1] for i in range(s)]
             +[[1,-1-F(A,j)] for j in den])
        assert len(R)==delta+1 and R[0]==1
        maj=pmul([[1,1]]*(delta-a)+[[1,1+F(A,j)] for j in den])
        assert all(abs(r)<=m for r,m in zip(R,maj))
        T=add(T,H)
        E=add(E,mul(H,[0]+R[1:]))
        N=add(N,mul(H,[0]+list(map(abs,R[1:]))))
    if a:
        assert all(abs(e)<=n for e,n in zip(pad(E,u+1),pad(N,u+1)))
        bound=F((9*k*d)**a,K)
        assert all(n<=bound*h for n,h in zip(pad(N,u+1),full))
    else:
        assert not any(E) and not any(N) and T==full
    return T,E

def check(ls,p,ov):
    k=sum(ls)
    if k<2:return 0,0
    la0,mu0=shape(ls[:p]+[2*k+1]+ls[p:],ov)
    d=max(perim(la0[:p],mu0[:p]),perim(la0[p+1:],mu0[p+1:]))
    v=17*k*phi_bound(k)
    A=max(72*k*d,(v.numerator+v.denominator-1)//v.denominator)
    L=2*A
    la,mu=shape(ls[:p]+[L]+ls[p:],ov)
    up,um=la[:p],mu[:p]
    dn,dm,nxt=reflected(la[p+1:],mu[p+1:],mu[p])
    uu,vv=cofs(la,mu,p)
    Q,_=qbase(la,mu,p,L,(uu,vv))
    assert all(int(x)==x for x in Q)
    Q=list(map(int,Q))
    D00=prod_int(L+i for i in range(1,k+1))
    QT=[0]; B=[0]; local=0
    for a,(_,us) in enumerate(uu):
        sa=la[p-a]-la[p]
        for b,(_,vs) in enumerate(vv):
            sb=mu[p]-mu[p+b]; m=a+b; s=sa+sb
            D=F(D00*factorial(m)*L,prod_int(L+s+i for i in range(m+1)))
            if a>=b: da=range(1,a+1); db=range(a+1,m+1)
            else: db=range(1,b+1); da=range(b+1,m+1)
            T,E=side_term(up,um,us,a,sa,da,0,L,A,k,d)
            S,G=side_term(dn,dm,vs,b,sb,db,sa,L,A,k,d)
            QT=add(QT,scale(mul(add(T,E),add(S,G)),D))
            B=add(B,scale(mul(T,S),D))
            local+=2
    QT=pad(QT,k+1);B=pad(B,k+1)
    assert QT==transform(Q,k,A), "exact signed endpoint determinant identity"
    assert all(5*abs(q-b)<=2*b for q,b in zip(QT,B))
    assert min(QT)>=0
    f=endpoints(Q,A)
    assert Q[0]>=0 and Q[1]>=k*Q[0]
    assert min(f[2:])>=3*k-2
    return local,construct(Q,A)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--samples",type=int,default=80)
    args=parser.parse_args()
    rng=Random(2351216); n=local=words=0
    def run(ls,p,ov):
        nonlocal n,local,words
        x,y=check(ls,p,ov);n+=1;local+=x;words+=y
    for k in range(2,6):
        for ls in comps(k):
            for p in range(len(ls)+1):
                big=ls[:p]+[2*k+1]+ls[p:]
                for ov in product(*(range(1,min(a,b)+1) for a,b in zip(big,big[1:]))):
                    run(ls,p,list(ov))
    print("exhaustive small shapes:",n,flush=True)
    for _ in range(args.samples):
        p=rng.randint(0,4);q=rng.randint(0,4)
        if not p+q:p=1
        ls=[rng.randint(1,5) for _ in range(p+q)]
        k=sum(ls)
        if k<2:continue
        big=ls[:p]+[2*k+1]+ls[p:]
        ov=[rng.randint(1,min(a,b)) for a,b in zip(big,big[1:])]
        run(ls,p,ov)
    # Large compact skew sides with staggered starts/ends, both orientations.
    for w in (3,4,5):
        for h in (3,4,5):
            ls=[w]*h
            run(ls,0,[w-1]*h)
            run(ls,h,[w-1]*h)
            ls2=ls+ls
            run(ls2,h,[w-1]*(2*h))
    print("PASS",n,"shapes;",local,"local endpoint restorations;",words,"exact integer word types")
if __name__=="__main__":main()
