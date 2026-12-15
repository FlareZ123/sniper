#!/usr/bin/env python3
"""Exact replay of one-exterior-run adjacent positive row theorem."""
from math import comb, factorial
from random import Random
from EndpointLengths129 import add, mul, sc, le, transform, direct, rise


def weights(d,i,L):
    return [factorial(i+L)//factorial(i+k)*comb(d+i+k,k) for k in range(L+1)]


def newton(a):
    out=[0]; E=[1]
    for k,v in enumerate(a):
        out=add(out,sc(E,v))
        E=mul(E,[k,1])
    return out


def sandwich(u,a,B,eps_den,eps_num=1):
    assert len(u)==len(a)
    W=[1]; E=[1]; P=[u[0]]
    H=P
    assert eps_den*u[0]>=eps_num*a[0] and u[0]<=a[0]
    for j in range(1,len(a)):
        assert eps_den*u[j]>=eps_num*a[j] and u[j]<=a[j]
        assert a[j-1]<=j*a[j]
        E=mul(E,[j-1,1]); P=add(P,sc(E,u[j]))
        expected=transform(P,B)
        H=add(mul(H,[B,-1]),sc(mul(W,[0,1]),B*u[j]))
        W=mul(W,[B*j,B-j])
        assert H==expected
        assert min(H)>=0
        assert le(sc(H,B-j),sc(W,B*a[j]))
    return H


def test(A,C,L):
    n=A+C+L+2; q=L+1; B=4*q*(q+1)
    K=comb(n,C+1); h=comb(A+C,A)
    a=weights(A,0,L); b=weights(A+C,1,L)
    assert all(K*aa*(L+2)>=h*bb*(L+3) for aa,bb in zip(a,b))
    for d,i in ((A,0),(A+C,1)):
        P=[1]; V=[1]
        for j in range(L):
            P=add(sc(P,i+j+1),sc(mul([0,1],V),comb(d+i+j+1,d+i)))
            V=mul(V,[j+1,1])
            assert P==newton(weights(d,i,j+1))
    P=newton(a); M=newton(b)
    for l in (1,h):
        D=add(sc(P,K),sc(M,-l))
        F=add(sc(M,l),mul([0,1],D))
        assert min(F)>0
        Fb=transform(F,B)
        assert min(Fb)>=0
        Mb=sandwich(b,b,B,1)
        scaledE=[B*K*aa-(B+1)*l*bb for aa,bb in zip(a,b)]
        Eb=sandwich(scaledE,sc(a,B*K),B,2*(L+3))
        assert Fb==add(sc(Mb,B*l),mul([0,1],Eb))
    S=sc(mul([0,1],P),K); T=mul([1,-1],M)
    for x in (0,1,3):
        expect=add(sc(S,rise(x,A)*rise(x,C)),sc(T,rise(x,A+C)))
        assert expect==direct([0]*L+[A,C],x)
        assert expect==direct([C,A]+[0]*L,x)


def main():
    rng=Random(129)
    cases=[(a,c,L) for a in range(1,9) for c in range(1,9) for L in range(0,9)]
    cases += [(1,100,20),(200,1,20),(50,50,24),(300,70,12)]
    cases += [(rng.randint(1,40),rng.randint(1,40),rng.randint(4,22)) for _ in range(24)]
    for a,c,L in cases: test(a,c,L)
    print(f'PASS: {len(cases)} adjacent profiles, {sum(L+1 for _,_,L in cases)} degrees; independent partition DP both orientations, exact Newton recurrence, endpoint comparison and finite-conductor sandwich')

if __name__=='__main__': main()
