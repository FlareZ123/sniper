#!/usr/bin/env python3
"""Exact diagnostics for mixed third-column shifts and shifted hook kernels.

The proof is analytic; these finite checks are not completeness premises.
Run from sims/ beside rank2_core3_agent36.py (standard library only).
"""
from rank2_core3_agent36 import *


def perms(p,q,r):
    # (sign, B row, E row, H row) in A,E,F,B,C,D order
    return [(1,p,q,r),(-1,q,p,r),(-1,p,r,q),(1,r,p,q),(1,q,r,p),(-1,r,q,p)]


def weights(p,q,r,d,kind='cubic'):
    return [i*(j+1)*(k+d) if kind=='cubic' else i+j+1 for _,i,j,k in perms(p,q,r)]


def signed(arr, w):return sum(s*a*b for s,a,b in zip((1,-1,-1,1,1,-1),arr,w))


def mass(arr,v):return sum(s*arr[i]*(v[0]-v[i]) for s,i in zip((1,1,-1,-1,1),(1,2,3,4,5)))


def tail(arr,v,w):return sum(s*arr[i]*(v[0]-v[i])*(w[i]-w[5]) for s,i in zip((1,1,-1,-1),(1,2,3,4)))


def mixedpoly(p,q,r,profile):
    polys=[]
    for sign,i,j,k in perms(p,q,r):
        c=sign
        for m,d in profile:c*=mark((i,j+1,k+d),m)
        polys.append(scale(e(i,j+1,k+2),c))
    return add(*polys)


def KM(p,m):
    f=K(p)
    for j in range(m):f=plus(A(f),sc(f,j))
    return f


def JM(p,q,m):return plus(times(B(q+m),KM(p,m)),sc(times(B(p+m),KM(q,m)),-1))


def risingJ(p,q,m):
    f=J(p,q)
    for j in range(1,m+1):f=plus(A(f),sc(f,j))
    return f


def run():
    comparisons=masses=tails=0
    for p in range(3,8):
        for q in range(2,p):
            for r in range(1,q):
                N=p+q+r+3
                if N>20:continue
                pp=[e(i,j+1,k+2) for _,i,j,k in perms(p,q,r)]
                a,b,c=p-q,q-r,p-r
                ws=[weights(p,q,r,d) for d in (2,3,5,11)]+[weights(p,q,r,2,'W')]
                for d in (2,3,5,11):
                    for d2 in (2,3,5,11):
                        assert tail([1]*6,weights(p,q,r,d),weights(p,q,r,d2))==a*b*c*(2*d*d2-d-d2)
                for mu in parts(N):
                    arr=[mono(g,mu) for g in pp];A0,E0,F0,B0,C0,D0=arr
                    assert min(E0,F0)>=max(B0,C0)>=D0 and min(B0,C0)>=D0
                    assert signed(arr,[1]*6)>=0
                    assert a*(r+2)*(E0-C0)>=c*(q+2)*(B0-D0)
                    assert b*(q+2)*(F0-B0)>=c*(p+2)*(C0-D0)
                    assert (r+2)*E0>=(q+2)*B0 and (q+2)*B0>=(p+2)*D0
                    comparisons+=1
                    for v in ws:
                        assert mass(arr,v)>=0,(p,q,r,mu,v,arr)
                        masses+=1
                        for w in ws:
                            assert tail(arr,v,w)>=0,(p,q,r,mu,v,w,arr)
                            tails+=1
    print('Exact allocation arrays:',comparisons,flush=True)
    print('Mixed increment masses:',masses,flush=True)
    print('Mixed tails:',tails,flush=True)
    rng=random.Random(360512)
    profiles=0
    for _ in range(12000):
        p=rng.randrange(3,10);q=rng.randrange(2,p);r=rng.randrange(1,q);N=p+q+r+3
        if N>24:continue
        mu=rng.choice(parts(N));prof=tuple((rng.randrange(1,4),rng.randrange(2,30)) for _ in range(rng.randrange(1,10)))
        assert mono(mixedpoly(p,q,r,prof),mu)>=0,(p,q,r,mu,prof)
        profiles+=1
    print('Unordered mixed-shift profiles:',profiles,flush=True)
    checks=0
    for p in range(2,7):
        for q in range(1,p):
            for j in range(5):
                for f,extra in [(JM(p,q,j),j),(risingJ(p,q,j),0)]:
                    for n in range(7):
                        N=p+q+extra+n
                        if N>16:continue
                        g=f(n)
                        for mu in parts(N):
                            assert mono(g,mu)>=0,(p,q,j,n,mu)
                            checks+=1
    print('Shifted hook base coefficients:',checks,flush=True)
    print('PASS',flush=True)


if __name__=='__main__':run()
