#!/usr/bin/env python3
"""Exact rational diagnostic for the arbitrary-cycle phase-free feedback lemma."""
from fractions import Fraction as F
from math import ceil, gcd
from random import Random

def gaps(m,v,j):
    p=sorted(set((v*i)%m for i in range(j)))
    return [b-a for a,b in zip(p,p[1:]+[p[0]+m])]

def mass(q,L):
    c=min(q,L)
    return c*L-c*(c-1)//2

def clipped(x):return min(F(1),max(F(0),x))

def integrate_layer(q,k,d,lo,hi,T,S,last):
    e=F(1,q);a=d-k+e
    cuts={lo,hi}
    for x in (a,a-1,a+e,a-T/S if S else a,a+e-2*T/S if S else a,a-e):
        if lo<x<hi:cuts.add(x)
    def val(x):
        v=min(T,S*clipped(a-x))
        return min(v,S/2*max(F(0),a-x+e)) if last else v
    p=sorted(cuts)
    return sum((b-a)*(val(a)+val(b))/2 for a,b in zip(p,p[1:]))

def envelope(q,m,v,h,d):
    K=ceil(F(m-1,q));out=1/(2*h)+F(q-1,2*q)
    for j in range(1,ceil(h)+1):
        lo=F(j-1)/h;hi=min(F(1),F(j)/h)
        gs=gaps(m,v,j)
        out+=(hi-lo)*F(sum(mass(q,g-1) for g in gs),q*m)
        for k in range(1,K):
            ls=[max(0,g-k*q-1) for g in gs]
            T=F(sum(mass(q,L) for L in ls),q*m);S=F(sum(ls),m)
            if T:out+=integrate_layer(q,k,d,lo,hi,T,S,k==K-1)
    return out

def metric(q,m,v,z,h,phi):
    p=pow(v,-1,m);K=ceil(F(m-1,q));a=h/q
    ds=[list(range(m))]
    for N in range(1,m):ds.append([min(x,(l-N*p)%m) for l,x in enumerate(ds[-1])])
    cuts=sorted({F(0),F(1),*((k*phi)%1 for k in range(1,K+1))})
    mu=D=F(0)
    for l,r in zip(cuts,cuts[1:]):
        s=(l+r)/2;Cs=[ceil(k*phi-s) for k in range(K+1)]
        Is=[k*(h-phi)+Cs[k] for k in range(K+1)]
        for n in range(q):
            for ell in range(m):
                W=min(Is[k]+(ds[n+k*q][(ell-k*z-Cs[k])%m] if n+k*q<m-1 else 0) for k in range(K+1))
                mu+=(r-l)*(n*a+s+W)/(q*m)
                D=max(D,n*a+r+W)
    return mu,D

def run(cases=400):
    rng=Random(142)
    for i in range(cases):
        q=rng.randrange(2,15);m=rng.randrange(q+2,4*q+2)
        v=rng.randrange(1,m)
        while gcd(v,m)>1:v=rng.randrange(1,m)
        z=rng.randrange(m);phi=F(rng.randrange(16),16)
        h=F(rng.randrange(max(1,ceil(phi*16)),16*m+1),16)
        mu,D=metric(q,m,v,z,h,phi);d=D/h
        U=envelope(q,m,v,h,d)
        assert mu/h<=U,(q,m,v,z,h,phi,mu,D,U)
        l=F(rng.randrange(0,40),8);r=l+F(rng.randrange(1,20),16)
        x,y=envelope(q,m,v,h,l),envelope(q,m,v,h,r)
        L=max(F(0),F(m-q-1,m))
        assert 0<=y-x<=L*(r-l),(q,m,h,l,r,x,y,L)
    R=F(2,3)-F(1,60000);X=F(5239,20000)
    assert F(1,150)-F(1,300)-F(1,15000)>0
    assert R*F(6,25)>F(1,20)
    assert X*F(6,25)*F(19,25)>F(9,200)
    assert X*F(21,80)*F(59,80)>F(1,20)
    assert R-F(1,2)>F(21,160)
    print('PASS arbitrary-cycle feedback:',cases,'exact complete metrics and Lipschitz comparisons; five rational low-cost margins')
if __name__=='__main__':run()
