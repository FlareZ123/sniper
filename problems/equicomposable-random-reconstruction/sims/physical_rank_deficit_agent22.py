#!/usr/bin/env python3
"""Literal finite checks of support, period and deficit bounds."""
from itertools import product
import random
import sympy as sp
from disjoint_dilation_agent22 import base,dilate,dimension,disjoint_rows,rank


def periodic(g):
    n=len(g)
    return next(m for m in range(1,n+1) if n%m==0 and all(g[i]==g[i%m] for i in range(n)))


def deg_reduced(g):
    # degree of S/gcd(S,G), exactly over Q
    z=sp.Symbol('z');n=len(g)
    S=sp.Poly.from_list([1]*n,z,domain=sp.QQ)
    G=sp.Poly.from_list(g[::-1],z,domain=sp.QQ)
    return n-1-sp.gcd(S,G).degree()


def check(g):
    n=len(g);d=(n-1)//2;a=g.index(1)
    s=sum(g[1:d+1]);z=d-s
    t_in=sum(g[i]==1 and g[i-1]==0 for i in range(1,d+1))
    t_out=sum(g[i]==0 and g[i-1]==1 for i in range(1,d+1))
    good=sum(g[i]==0 and g[i+a]==1 and g[i-1]==0 for i in range(1,d-a+1))
    eta=sum(g[i]==g[(i+a)%n] for i in range(n))
    p=periodic(g);R=deg_reduced(g)
    K=dimension(g,True,True,1009,disjoint_rows)
    e=d-2*K;dz=z-K;ds=s-K
    assert ds>=1 and dz>=0
    assert K<=good and K<=a*t_in and t_out<=dz
    assert (a-1)//2<=dz and a<=2*e
    assert eta<=2*e+2*a+(n-2*d) and eta>=n//p*a
    if n%2==0:
        assert R<=2*a+4*e+4 and R<=8*e+4
        if n&(n-1)==0:
            assert p<=2*R
            assert n*(d-e)<=2*e*(16*e+8)*(6*e+2)
            assert e**3*3072>=n*n
    assert d<=4*e*e+e
    D=dimension(g,False,False,1009)
    E=n-2*D;Z=n-sum(g)
    assert Z-D>=a and E>=R-2*a and R<=3*E
    assert eta<=E and E*(3*E+1)>=n
    return n,K,e,D,E,R



def pencil_rank(F,y,p=1009):
    m=len(F);f=[0]+F
    g=[f[i+1]-f[i] for i in range(m)]
    A=[]
    for i in range(m):
        A.append([((1-y)*F[i] if i==j else 0)-g[(i-j)%m]*(y if j>i else 1)
                  for j in range(m)])
    return rank(A,p)


def arbitrary_dyadic_checks():
    rng=random.Random(2220261205);count=0;pencils=0
    for n in (4,8,16,32,64):
        for m in (2**j for j in range(2,n.bit_length()) if n%(2**j)==0):
            for _ in range(8):
                F=[0]*m
                for i in range(1,m//2):F[i]=F[m-1-i]=rng.randrange(-3,4)
                if not any(F):continue
                a=next(i for i,v in enumerate(F) if v);s=sum(v!=0 for v in F)
                assert max(pencil_rank(F,y) for y in range(2,7))>=max(s+a,m-s)
                pencils+=1
                G=F*(n//m);d=n//2-1;period=periodic(G);q=n//period
                a=next(i for i,v in enumerate(G) if v);R=deg_reduced(G)
                for extra in (None,disjoint_rows):
                    K=dimension(G,True,True,1009,extra);e=d-2*K
                    assert e>=a and e*e*4096>=n
                    if q>1:assert 2*e>=q*a+2
                    if e*16<=d:assert R<=2*a+18*e
                    if extra is not None:
                        assert e**3*262144>=n*n
                        t=sum(G[i]!=0 and G[i-1]==0 for i in range(1,d+1))
                        assert K<=a*t<=a*e
                    count+=1
    print('PASS',count,'arbitrary integer dyadic ranks;',pencils,'generic-pencil sample checks')


def main():
    count=0;worst={}
    for n in range(3,17):
        d=(n-1)//2
        for bits in product((0,1),repeat=d):
            if not any(bits):continue
            g=[0]*n
            for i,b in enumerate(bits,1):g[i]=g[n-1-i]=b
            _,K,e,D,E,R=check(g)
            worst[n]=min(worst.get(n,10**9),e);count+=1
    rng=random.Random(20261205)
    for n in (20,24,32,48,64):
        d=(n-1)//2
        for _ in range(8):
            g=[0]*n
            for i in range(1,d+1):g[i]=g[n-1-i]=rng.randrange(2)
            if not any(g):continue
            check(g);count+=1
    for ell in range(4,61):
        ex=ell-2
        u,v,w=ex//3,(ex+1)//3,(ex+2)//3
        k,q,T=2**u,2**v,2**w;n=4*k*q*T;d=n//2-1
        D=(2*k-1)*q-k+1;b=(q-1)//2
        K=(T//2-1)*D+b;e=d-2*K
        assert n==2**ell and e**3<=216*n*n
        if ell<=7:
            g,*_=base(k,q);G=dilate(g,T)
            assert dimension(G,True,True,1009,disjoint_rows)==K
    print('PASS',count,'literal binary profiles; 57 dyadic constructions; min tested deficits',worst)


if __name__=='__main__':
    main();arbitrary_dyadic_checks()
