#!/usr/bin/env python3
"""Exact truncated q-adic diagnostic for the Class 129 Bailey identity.
No external libraries. The analytic proof does not depend on this check.
Usage: python3 verify_bailey.py [N=28].
"""
from collections import Counter
from fractions import Fraction as Q
import sys

N = int(sys.argv[1]) if len(sys.argv)>1 else 28
M = N+5

def k(v): return [Q(v)]+[Q(0)]*M
one=k(1); zero=k(0)
def add(a,b): return [x+y for x,y in zip(a,b)]
def neg(a): return [-x for x in a]
def sub(a,b): return add(a,neg(b))
def mul(a,b):
    z=k(0)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:M+1-i]):
                if y: z[i+j]+=x*y
    return z

def shift(a,j):
    if j>=0: return ([Q(0)]*j+a)[:M+1]
    assert all(x==0 for x in a[:-j]); return a[-j:]+[Q(0)]*(-j)

def div(a,b):
    assert b[0]
    z=k(0)
    for i in range(M+1):
        z[i]=(a[i]-sum(b[j]*z[i-j] for j in range(1,i+1) if b[j] and z[i-j]))/b[0]
    return z

def prod(*args):
    r=one
    for a in args:r=mul(r,a)
    return r

def sq(a):return mul(a,a)
def om(a):return sub(one,a)
q=shift(one,1); K=add(one,q); t=div(q,sq(K)); T=one
for _ in range(M): T=add(one,mul(t,prod(T,T,T)))
a=div(shift(sub(sq(T),K),1),sub(mul(q,sq(T)),K)); alpha=shift(a,-2)
assert alpha[0]==-1
S=sub(sub(add(one,shift(k(3),1)),shift(one,2)),a) # b+c
# (1-z/b)(1-z/c), from bc=q/a
recip=lambda z: add(sub(one,prod(z,shift(a,-1),S)),prod(sq(z),shift(a,-1)))
# (1-z*b)(1-z*c), for z divisible by q; bc=q/a
large=lambda z: add(sub(one,mul(z,S)),div(shift(sq(z),-1),alpha))

def C(z,za):return div(prod(om(za),recip(z)),prod(om(shift(z,-1)),sq(om(z))))

def U(z,za):
    v=one; total=zero
    for j in range(N+1):
        total=add(total,shift(v,j))
        zj=shift(z,j); zj1=shift(z,j+1)
        v=mul(v,div(prod(om(zj),om(zj),om(zj)),prod(om(shift(za,j+1)),recip(zj1))))
    return total

Ua=U(a,one)
# U(q) uses q*z/a = q^2/a = 1/alpha, no Laurent argument needed.
v=one; Uq=zero
for j in range(N+1):
    Uq=add(Uq,shift(v,j)); zj=shift(q,j)
    v=mul(v,div(prod(om(zj),om(zj),om(zj)),prod(om(shift(div(one,alpha),j)),recip(shift(zj,1)))))
Pqa=Pq2=one
for j in range(N+2):
    Pqa=mul(Pqa,C(shift(a,j+1),shift(one,j+1)))
    Pq2=mul(Pq2,C(shift(one,j+2),shift(div(one,alpha),j)))
da=neg(div(prod(sq(om(q)),shift(a,-1)),sq(om(a))))
GB=add(Uq,prod(da,div(Pqa,Pq2),Ua))
# Weighted A orbit, with the three symmetric paired Pochhammer factors.
r=one; numer=denom=zero
for j in range(N+1):
    z=shift(a,j); base=shift(mul(r,add(one,z)),j)
    numer=add(numer,div(base,sq(om(z))))
    denom=add(denom,div(base,prod(om(shift(z,-1)),om(shift(z,1)))))
    r=mul(r,div(prod(om(shift(sq(a),j)),large(z)),prod(om(shift(one,j+1)),recip(shift(z,1)))))
GA=div(numer,denom)
# Independently enumerate the two succession rules and substitute t(q).
def advance(c,mode):
    out=Counter()
    for (b,l),v in c.items():
        if mode=='A':
            children=[(b+1,l)]+[(i,0) for i in range(1,min(b+1,b+l)+1)]+[(i,b+l-i) for i in range(1,min(b+1,b+l-1)+1)]
        else:
            children=[(i,b+1-i) for i in range(1,b+2)]+[(b+1,j) for j in range(1,l+1)]
        for child in children:out[child]+=v
    return out
A=B=Counter({(0,0):1}); expA=expB=zero; power=one
for n in range(N+1):
    expA=add(expA,mul(k(sum(A.values())),power)); expB=add(expB,mul(k(sum(B.values())),power))
    if n==N:print('last t coefficient',n,sum(A.values()),sum(B.values()))
    A=advance(A,'A'); B=advance(B,'B'); power=mul(power,t)
assert GA[:N+1]==GB[:N+1]==expA[:N+1]==expB[:N+1]
print('PASS: both hypergeometric orbit expressions and two exact succession trees through q degree',N)
