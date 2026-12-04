#!/usr/bin/env python3
"""Exact diagnostics for dominant-real-alphabet Jack positivity.
All identities/bounds are proved in the accompanying manuscript.
Uses only the Python standard library (Gaussian rationals as pairs).
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import prod


def partitions(n,d,cap=None):
    if d==0:
        if n==0: yield ()
        return
    cap=n if cap is None else min(n,cap)
    for a in range(cap,-1,-1):
        for tail in partitions(n-a,d-1,a):
            yield (a,)+tail


def poch(a,n):
    return prod((a+j for j in range(n)), start=F(1))


def hook_eval(lam,theta):
    d=len(lam)
    z=F(1)
    for i,ni in enumerate(lam):
        for j in range(ni):
            leg=sum(lam[k]>j for k in range(i+1,d))
            z*=F(j+(d-i)*theta)/F(ni-j-1+(leg+1)*theta)
    return z


@lru_cache(None)
def ones(lam,theta):
    d=len(lam)
    return prod((poch((j-i+1)*theta,lam[i]-lam[j])/poch((j-i)*theta,lam[i]-lam[j])
                 for i in range(d) for j in range(i+1,d)), start=F(1))


def strips(lam):
    return product(*(range(lam[i+1] if i+1<len(lam) else 0,lam[i]+1) for i in range(len(lam))))


@lru_cache(None)
def psi(lam,mu,theta):
    alpha=1/theta
    added_cols={j for a,b in zip(lam,mu) for j in range(b,a)}
    z=F(1)
    for i,(a,b) in enumerate(zip(lam,mu)):
        if a==b: continue
        for j in range(b):
            if j in added_cols: continue
            leg=sum(mu[k]>j for k in range(i+1,len(mu)))
            assert leg==sum(lam[k]>j for k in range(i+1,len(lam)))
            u=alpha*(b-j-1)+leg
            v=alpha*(a-j-1)+leg
            z*=((u+1)/(u+alpha))/((v+1)/(v+alpha))
    return z


def add(a,b): return (a[0]+b[0],a[1]+b[1])
def mul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def scale(a,c): return (a[0]*c,a[1]*c)


def power(a,k):
    z=(F(1),F(0))
    for _ in range(k): z=mul(z,a)
    return z


@lru_cache(None)
def jack(lam,extras,theta):
    """P_lam(1^d, extras), lam padded to fixed d."""
    if not extras: return (ones(lam,theta),F(0))
    z=(F(0),F(0))
    for mu in strips(lam):
        k=sum(lam)-sum(mu)
        z=add(z,scale(mul(jack(mu,extras[:-1],theta),power(extras[-1],k)),psi(lam,mu,theta)))
    return z


def self_test():
    hcount=boxcount=stripcount=evalcount=0
    for theta in (F(1,2),F(1),F(2),F(3,2)):
        B=max(F(1),theta)
        for d in range(1,6):
            for n in range(13):
                for lam in partitions(n,d):
                    value=ones(lam,theta)
                    assert value==hook_eval(lam,theta)
                    hcount+=1
                    for i in range(d):
                        if lam[i]>(lam[i+1] if i+1<d else 0):
                            mu=lam[:i]+(lam[i]-1,)+lam[i+1:]
                            assert ones(mu,theta)<= (i+1)*value
                            boxcount+=1
                    for mu in strips(lam):
                        k=sum(lam)-sum(mu)
                        assert 0<psi(lam,mu,theta)<=B**k
                        stripcount+=1
            r=F(1,1000)
            extras=((F(0),r),(F(0),-r),(r/2,r/2),(r/2,-r/2))
            # Uniform bound uses r >= every actual complex modulus.
            G=prod(((1-i*B*r)**(-len(extras)) for i in range(1,d+1)),start=F(1))
            assert G<2
            for n in range(9):
                for lam in partitions(n,d):
                    val=jack(lam,extras,theta)
                    base=ones(lam,theta)
                    assert val[1]==0
                    assert abs(val[0]-base)<=(G-1)*base
                    assert val[0]>0
                    evalcount+=1
    print('PASS hook evaluations',hcount,'single-box bounds',boxcount,'horizontal strips',stripcount,'complex evaluations',evalcount)
    # One and the same rational law: slow multiplicity 2, one conjugate
    # pair of multiplicity 2 each, a=1,b=2,c=1/1000.
    for theta in (F(1,2),F(1),F(2)):
        d=int(2/theta);m=int(4/theta);B=max(F(1),theta);r=F(1,1000)
        G=prod(((1-i*B*r)**(-m) for i in range(1,d+1)),start=F(1))
        assert G<2
        print('EXACT all-pole nonreal family theta=',theta,'cutoff=',d,'bound G<2')
    # Common pole m=3, theta=2, P=2, d=2, one zero z>a:
    # Delta(T)^-2 [1+h tr(T^-1)+h^2 Delta(T)^-1].
    # Riesz moment of tr X at shape 2 is 2 tr(T^-1); boundary/full split.
    a,z=F(1),F(2);h=z-a;K=a**3/z
    for u,v in ((F(0),F(0)),(F(1),F(3)),(F(2,7),F(5,3))):
        t1,t2=a+u,a+v
        lhs=K*K*((u+z)*(v+z))/(t1**3*t2**3)
        rhs=K*K*((1+h*(1/t1+1/t2))/(t1*t2)**2+h*h/(t1*t2)**3)
        assert lhs==rhs
    print('PASS odd quaternionic boundary/full inverse identity')

if __name__=='__main__':self_test()
