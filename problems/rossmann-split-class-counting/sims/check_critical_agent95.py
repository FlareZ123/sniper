#!/usr/bin/env python3
"""Exact rational regression of the vacancy-reveal variance derivative and comparison.
The analytic proof, not this finite test, establishes polynomial mixing.
"""
from fractions import Fraction as F
from itertools import product

def subsets(n):
    return range(1 << n)

def variance(p, f):
    mean=sum(w*v for w,v in zip(p,f))
    return sum(w*v*v for w,v in zip(p,f))-mean*mean

def block_dirichlet(p, f, n):
    # sum, not average, of coordinate heat-bath Dirichlet forms
    return sum(p[x]*p[x|1<<i]/(p[x]+p[x|1<<i])*(f[x]-f[x|1<<i])**2
        for i in range(n) for x in subsets(n)
        if not (x>>i&1) and p[x] and p[x|1<<i])

def check(n, neigh, lam, alpha, a):
    weights=[lam**(n-x.bit_count())*(1+alpha)**sum((x&b)==b for b in neigh) for x in subsets(n)]
    Z=sum(weights); nu=[F(w,Z) for w in weights]
    f=[F((x*x+3*x)%11,7) for x in subsets(n)]
    v=variance(nu,f)
    V=F(0); dV_da=F(0); loss=F(0); EpostD=F(0)
    for s in subsets(n):
        W=[]; Wp=[]
        for x in subsets(n):
            if s&x!=s:
                W.append(F(0)); Wp.append(F(0)); continue
            k=s.bit_count(); l=(x^s).bit_count()
            w=nu[x]*(1-a)**k*a**l
            W.append(w); Wp.append(w*(F(l,a)-F(k,1-a)))
        p=sum(W); dp=sum(Wp)
        if not p: continue
        post=[w/p for w in W]
        residual=[((lam/a)**(n-x.bit_count())*(1+alpha)**sum((x&b)==b for b in neigh))
                  if s&x==s else F(0) for x in subsets(n)]
        assert post==[w/sum(residual) for w in residual]
        m=sum(w*y for w,y in zip(W,f)); dm=sum(w*y for w,y in zip(Wp,f))
        V+=p*variance(post,f)
        dV_da-=2*m*dm/p-m*m*dp/(p*p)
        EpostD+=p*block_dirichlet(post,f,n)
        for i in range(n):
            if s>>i&1: continue
            pi=sum(post[x] for x in subsets(n) if x>>i&1)
            if pi:
                cov=sum(post[x]*f[x] for x in subsets(n) if x>>i&1)-pi*m/p
                loss+=p*cov*cov/pi
    assert a*dV_da==loss, (n,neigh,lam,alpha,a,a*dV_da,loss)
    assert 0<=V<=v and 0<=loss<=n*V
    assert EpostD<=block_dirichlet(nu,f,n)

if __name__=='__main__':
    count=0
    for n in range(1,4):
        for m in range(4):
            for neigh in product(range(1<<n), repeat=m):
                for lam,alpha,a in ((F(4),F(4),F(1,2)),(F(2,3),F(3,2),F(1,7))):
                    check(n,neigh,lam,alpha,a); count+=1
    print('Exact variance derivative / posterior / heat-bath comparisons PASS:', count)
