#!/usr/bin/env python3
"""Exact coherent rank-seven witness with no nonzero stationary cubic.

Decimal proposes rational stereographic parameters only. All claims
(unit norm, strict coherence, rank) are checked with integers modulo 1009.
"""
from itertools import product, combinations
from math import prod
from decimal import Decimal as DD, localcontext

P=1009
D=10**60
params=[
(-5,3,2,-1,-1,4),(-5,2,-3,-4,0,5),(3,3,2,3,0,-4),
(4,-1,0,-1,-3,5),(3,2,-1,4,0,-1),(-1,-3,-4,1,4,-5),
(4,4,-2,1,-4,3),(2,-2,-5,5,-1,4),(2,3,3,-3,-1,0),
(0,-5,1,-4,3,2),(5,3,-1,5,-1,-2),(4,-1,-5,0,3,-3),
(0,-4,2,0,-2,-3),(1,2,5,-1,-4,4),(1,2,-4,-2,3,4),
(-1,3,4,-1,4,-2)]
signs=[(1,)+z for z in product((-1,1),repeat=5) if prod(z)==1]
assert len(signs)==len(params)==16
def unit_vec_num(ns):
    S=sum(x*x for x in ns)
    return tuple(2*D*x for x in ns)+(D*D-S,),D*D+S
Vs=[]
with localcontext() as ctx:
    ctx.prec=120
    for i,(u,par) in enumerate(zip(signs,params)):
        h=DD(8)**(-i)
        denom=(DD(6)+h*h).sqrt()+h
        ns=[]
        for a,b in zip(u,par):
            near=int(DD(a)*D/denom)
            num=near+((b*D-near)%P)
            ns.append(num)
        Vs.append(unit_vec_num(ns))
for n,d in Vs:
    assert d>0 and sum(x*x for x in n)==d*d
    assert d%P
for (n,d),(m,e) in combinations(Vs,2):
    assert 9*sum(x*y for x,y in zip(n,m))**2<(d*e)**2
vs=[[a*pow(d,-1,P)%P for a in n] for n,d in Vs]
assert all(v[-1] for v in vs)

def exps(d,n):
    if n==1:
        yield (d,)
        return
    for i in range(d+1):
        for e in exps(d-i,n-1):yield (i,)+e
def gradrow(v,k,ex):
    out=[]
    for e in ex:
        if e[k]==0:
            out.append(0)
            continue
        val=e[k]
        for j in range(len(v)):
            val=val*pow(v[j],e[j]-(j==k),P)%P
        out.append(val)
    return out
def tanmat(vs):
    ex=list(exps(3,7))
    A=[]
    for v in vs:
        last=gradrow(v,6,ex)
        for k in range(6):
            row=gradrow(v,k,ex)
            A.append([(v[6]*x-v[k]*y)%P for x,y in zip(row,last)])
    return A
def rank_mod(A):
    A=[list(map(lambda x:x%P,r)) for r in A]
    m=len(A);n=len(A[0]);rank=0
    for j in range(n):
        k=next((k for k in range(rank,m) if A[k][j]),None)
        if k is None:continue
        A[rank],A[k]=A[k],A[rank]
        a=A[rank];inv=pow(a[j],-1,P)
        a[j:]=[x*inv%P for x in a[j:]]
        for k in range(rank+1,m):
            b=A[k];v=b[j]
            if v:b[j:]=[(x-v*y)%P for x,y in zip(b[j:],a[j:])]
        rank+=1
        if rank==m:break
    return rank
A=tanmat(vs)
assert (len(A),len(A[0]))==(96,84)
assert rank_mod(vs)==7 and rank_mod(A)==84
print("PASS: exact rational unit norms, all 120 strict coherence inequalities, rank 7, stationary cubic tangential matrix rank 84 mod 1009")
