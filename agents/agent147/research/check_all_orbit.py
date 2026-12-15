#!/usr/bin/env python3
"""Exact rational regression of the all-orbit envelope, not its proof."""
from fractions import Fraction as F
from random import Random
from math import gcd,ceil

def frac(x): return x-x//1
def prefix(h,phi):
    return next(j for j in range(1,ceil(1/h)+1) if frac(j*phi)<=j*h)
def dists(m,p):
    d=[m]*m;rows=[]
    for N in range(m):
        d=[min(x,(ell-N*p)%m) for ell,x in enumerate(d)];rows.append(d)
    assert rows[-1]==[0]*m
    return rows
def cuts(K,phi):
    c=sorted({F(0),F(1),*(frac(j*phi) for j in range(K+1))})
    return list(zip(c,c[1:]))
def exact(q,m,p,z,h,phi,ds):
    a=h/q;K=ceil(F(m-1,q))+prefix(h,phi)-1
    mu=F(1,2)+(q-1)*a/2;D=F(0)
    for l,r in cuts(K,phi):
        s=(l+r)/2
        shifts=[ceil(j*phi-s) for j in range(K+1)]
        intercepts=[j*(h-phi)+shifts[j] for j in range(K+1)]
        for n in range(q):
            for ell in range(m):
                b=min(intercepts[j]+ds[min(n+j*q,m-1)][(ell-j*z-shifts[j])%m] for j in range(K+1))
                mu+=(r-l)*b/(q*m);D=max(D,n*a+r+b)
    return mu,D
def envelope(q,m,p,h,phi,ds,D):
    a=h/q;N=prefix(h,phi);M=F(1,2);H=F(0);C=F(0);U=F(0)
    for l,r in cuts(N,phi):
        s=(l+r)/2
        A=[j*(h-phi)+ceil(j*phi-s) for j in range(N+1)]
        f=min(A[:N]);b=min(A[1:]);c=b-f
        assert c>=0
        M+=(r-l)*f;H=max(H,r+f)
        for j in range(m-1):
            y=D-j*a-f
            for d in ds[j]:
                B=min(d,c);U+=(r-l)*B
                C+=(max(y-l,0)**2-max(y-r,0)**2-max(y-l-B,0)**2+max(y-r-B,0)**2)/2
    base=M+(q-1)*a/2
    return base+C/(q*m),base+U/(q*m),M,H
def run():
    rng=Random(1476140);n=0;strict=0
    for _ in range(240):
        q=rng.randrange(1,9);m=rng.randrange(q+2,6*q+3)
        p=rng.choice([p for p in range(1,m) if gcd(p,m)==1]);z=rng.randrange(m)
        phi=F(rng.randrange(0,12),12);h=F(rng.randrange(1,12*m+1),12)
        if _%3==0:h=F(rng.randrange(1,12),12)
        ds=dists(m,p);mu,D=exact(q,m,p,z,h,phi,ds)
        C,U,M,H=envelope(q,m,p,h,phi,ds,D)
        assert mu<=C<=U,(q,m,p,z,h,phi,mu,D,C,U)
        if phi>h: assert U==M+(q+m-2)*h/(2*q)
        if q>=3 and m<=2*q+1 and phi>h: assert mu<=F(2,3)*D-F(1,6*q*q)*D
        if q>=5 and m<=2*q+1 and h>=m-1: assert mu<=F(2,3)*D-F(1,6*q*q)*D
        n+=1;strict+=C<U
    for q in range(10,65):
        R=F(2,3)-F(1,6*q*q)
        for m in range(q+2,2*q+2):
            r=m-q-1;L=F(q+m-2,2*q)
            for k in range(1,m//2+1):
                if gcd(k,m)!=1: continue
                X=F(k*(m-k),m);n2=min(q-1,m-k-2)
                if r<q:
                    assert F(1,2)+L<R*(2+F(n2,q))
                else:
                    s0=F(max(q//4,q//2-k),q)
                    Cq=F(1,6)+F(1,2*q)-F(1,6*q*q)
                    assert Cq<min(R*q*s0,X*s0*(1-s0))
    print('PASS all-orbit exact metric/mean cases',n,'strict clip improvements',strict,'and scalar corners q=10..64')
if __name__=='__main__': run()
