#!/usr/bin/env python3
"""Exact rational surrogate diagnostics for the p-power filtration proof.
The surrogate attenuation ell(s)=s(1-s) is the small-scale limiting kernel.
The analytic theorem for log cosh is proved in the accompanying note.
"""
from itertools import product
from fractions import Fraction as F


def points(p, exps):
    return list(product(*(range(p**a) for a in exps)))


def order_exp(p, exps, v):
    j=0
    for a,x in zip(exps,v):
        if x:
            while x%p==0:x//=p;a-=1
            j=max(j,a)
    return j


def check(p,exps):
    e=max(exps);m=p**e;T=p**len(exps);g=points(p,exps)
    primitive=[v for v in g if any(x%p for x in v)]
    assert len(primitive)==len(g)*(T-1)//T
    rows=[[] for _ in range(e+1)]
    for t in g:
        j=order_exp(p,exps,t)
        if j:rows[j].append(t)
    U=[sum(F(k*(p**j-k),p**(2*j)) for k in range(p**j))/p**j for j in range(e+1)]
    rate=[0]+[(T*U[j]-U[j-1])/(T-1) for j in range(1,e+1)]
    assert all(rate[j]>rate[j-1] for j in range(1,e+1))
    checks=0
    def payoff(t,v):
        k=sum(x*y*p**(e-a) for a,x,y in zip(exps,t,v))%m
        return k*(m-k)
    for j in range(1,e+1):
        for t in rows[j]:
            v=F(sum(payoff(t,x) for x in primitive),len(primitive)*m*m)
            assert v==rate[j],(p,exps,j,t,v,rate[j]);checks+=1
    # For exact order p^j characters of G_j, each row mean is constant
    # on every primitive generator lift fiber G_j -> G_(j-1).
    for j in range(2,e+1):
        a=tuple(min(k,j) for k in exps);v=points(p,a);mod=p**j
        ts=[t for t in v if order_exp(p,a,t)==j]
        vals={}
        for x in v:
            if not any(k%p for k in x):continue
            lower=tuple(k%p**min(b,j-1) for k,b in zip(x,exps))
            pay=sum((z:=sum(k*l*p**(j-b) for b,k,l in zip(a,t,x))%mod)*(mod-z) for t in ts)
            assert vals.setdefault(lower,pay)==pay
            checks+=1
    return checks


if __name__=='__main__':
    n=0
    for p,exps in [(2,(1,1,1)),(2,(3,1,1)),(2,(3,2,1)),(2,(4,2,1)),
                   (2,(3,3,2)),(3,(2,1,1)),(3,(3,1,1)),(3,(2,2,1)),(3,(2,2,2)),
                   (5,(2,1,1))]:
        n+=check(p,exps)
    print(n,'exact phase-rate/fiber identities PASS')
